#!/usr/bin/env python3
"""Optional terminal colours, real publication lifecycle and guarded consumers."""
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import unittest
from unittest.mock import patch
sys.dont_write_bytecode = True
spec=importlib.util.spec_from_file_location('fixture',Path(__file__).with_name('run.py'))
f=importlib.util.module_from_spec(spec);spec.loader.exec_module(f)
from theme_orchestrator.adapters import ADAPTERS
from theme_activation.capabilities import CAPABILITIES
from theme_orchestrator.palette import REGISTRY, resolve
from theme_orchestrator.storage import Conflict
from terminal_visuals import validate_payload

NATIVE_CAVA = shutil.which("cava")

class Visuals(unittest.TestCase):
    def setUp(self):
        self.f=f.Lifecycle('test_native_parsers');self.f.setUp();self.addCleanup(self.f.doCleanups)
        self.store=self.f.store
        self.cava=self.store.config/'cava/config';self.cava.parent.mkdir()
        self.original="[general]\nframerate = 37\nsensitivity = 73\n[input]\nmethod = pipewire\nsource = auto\n[color]\nforeground = '#123456'\n[smoothing]\nnoise_reduction = 64\n"
        self.cava.write_text(self.original)
        hook=ADAPTERS['cava'].path(self.store)
        (hook.parent/'terminal_visuals.py').symlink_to(f.SOURCE/'services/terminal_visuals.py')

    def test_only_cava_hook_and_no_retired_target(self):
        self.assertNotIn('ascii-splash', ADAPTERS)
        self.assertNotIn('ascii-splash', CAPABILITIES)
        with self.assertRaises(ValueError):
            self.f.request('plan', target='ascii-splash')
        hook = ADAPTERS['cava'].path(self.store)
        result = subprocess.run(['bash', '--noprofile', '--norc', '-c',
            'source "$1" && declare -F cava && ! declare -F splash', 'bash', str(hook)],
            env={'PATH': '/usr/bin'}, check=True, capture_output=True, text=True)
        self.assertEqual(result.stdout.strip(), 'cava')

    def snapshot(self):
        return {str(p):p.read_bytes() for p in self.store.config.rglob('*') if p.is_file()}
    def test_roundtrip_disable_reenable_source_unchanged(self):
        before=self.snapshot()
        self.f.enable('cava')
        for theme in ('everforest-dark-hard','kanagawa-wave','dracula','gruvbox-dark','one-light',f.MOCHA):
            self.f.theme=theme
            rows=self.f.request('apply')['targets']
            row=next(r for r in rows if r['id']=='cava')
            self.assertFalse(row['error'],row)
            self.assertEqual(row['statusLabel'],'Applies next launch')
            self.assertEqual(json.loads((self.store.current('cava')/'palette.json').read_text())['id'],theme)
            self.assertEqual(before,self.snapshot())
        self.f.request('disable',target='cava')
        self.assertFalse(self.store.current('cava').exists())
        self.f.enable('cava')
        self.assertEqual(before,self.snapshot())

    def test_missing_optional_app_does_not_block_other_targets(self):
        self.f.enable('cava')
        self.f.enable('starship')
        with patch('theme_orchestrator.adapters.base.shutil.which',side_effect=lambda name: None if name=='cava' else '/usr/bin/test'):
            self.f.theme=f.FOREST
            rows=self.f.request('apply')['targets']
            self.assertFalse(any(r['error'] for r in rows),rows)
            row=next(r for r in rows if r['id']=='cava')
            self.assertFalse(row['available'])
            self.assertEqual(row['statusLabel'],'Not installed')
            self.assertEqual(json.loads((self.store.current('starship')/'palette.json').read_text())['id'],f.FOREST)
        rows=self.f.request('apply')['targets']
        self.assertEqual(next(r for r in rows if r['id']=='cava')['publishedPalette'],f.FOREST)

    def test_missing_bootstrap(self):
        adapter = ADAPTERS['cava']
        row = adapter.detect(self.store)
        self.assertTrue(row['available'] and row['configured'])
        self.assertEqual(row['reason'], '')
        adapter.path(self.store).unlink()
        row = adapter.detect(self.store)
        self.assertTrue(row['available'])
        self.assertFalse(row['configured'])
        self.assertIn('bootstrap', row['reason'])

    def test_all_palettes_and_malformed_payloads(self):
        themes=json.loads(REGISTRY.read_text())['themes']
        self.assertEqual(len(themes),26)
        adapter=ADAPTERS['cava']
        for theme in themes:
            palette=resolve(theme['id'])
            files=adapter.render(palette,self.store)
            adapter.validate(files)
            self.assertEqual(files,adapter.render(palette,self.store))
            colors=files['colors.ini']
            parsed=validate_payload(colors)
            self.assertEqual(parsed['background'],'default')
            self.assertEqual([parsed[f'gradient_color_{n}'] for n in range(1,7)],
                [palette['roles'][key] for key in ('teal','accent','green','warning','peach','red')])
        for text in ('[color]\ngradient=9', colors.replace("'default'","'#000000'"),
                     colors.replace('gradient_count = 6','gradient_count = 5'),colors+'extra=1'):
            with self.assertRaises(ValueError):
                adapter.validate({'colors.ini':text})

    def launch(self,args=()):
        # Capture argv and the anonymous config through the actual Bash hook.
        bindir=self.store.home/'bin'
        bindir.mkdir(exist_ok=True)
        binary=bindir/'cava'
        binary.write_text('#!'+sys.executable+'\nimport sys,json,pathlib\na=sys.argv[1:]\n'
            'print(json.dumps({"args":a,"config":pathlib.Path(a[1]).read_text() if a and a[0]=="-p" and a[1].startswith("/proc/") else None}))\n')
        binary.chmod(0o700)
        hook=ADAPTERS['cava'].path(self.store)
        env=dict(HOME=str(self.store.home),XDG_CONFIG_HOME=str(self.store.config),XDG_DATA_HOME=str(self.store.data.parents[1]),PATH=str(bindir)+':/usr/bin')
        result=subprocess.run(['bash','-c','source "$1" && shift && cava "$@"','bash',str(hook),*args],env=env,capture_output=True,text=True,check=True)
        return json.loads(result.stdout)

    def test_launch_fallback_overrides_behavior_and_no_files(self):
        before=self.snapshot()
        self.assertEqual(self.launch()['args'],[])
        self.f.enable('cava')
        merged=self.launch()['config']
        for line in ('framerate = 37','sensitivity = 73','method = pipewire','source = auto','noise_reduction = 64'):self.assertIn(line,merged)
        self.assertNotIn('#123456',merged);self.assertIn("background = 'default'",merged)
        for args in (['-v'],['-p','personal']):
            self.assertEqual(self.launch(args)['args'],args)
        self.assertEqual(before,self.snapshot())
        self.f.request('disable',target='cava')
        self.assertEqual(self.launch()['args'],[])
        self.cava.unlink()
        self.f.enable('cava')
        self.assertIn('[color]',self.launch()['config'])
        self.assertFalse(self.cava.exists())

    def test_corrupt_runtime_payload_falls_back_and_stays_local(self):
        self.f.enable('cava')
        payload=self.store.current('cava')/'colors.ini'
        payload.write_text('malformed fixture')
        self.assertEqual(self.launch()['args'],[])
        self.assertEqual(payload.read_text(),'malformed fixture')

    def test_foreign_bootstrap_rejected(self):
        path=ADAPTERS['cava'].path(self.store);path.write_text(path.read_text().replace('python3','false'))
        with self.assertRaises(Conflict):self.f.enable('cava')
    def test_installed_cava_parser_every_palette(self):
        # Captured before the isolated lifecycle fixture mocks app discovery.
        binary=NATIVE_CAVA
        if not binary:self.skipTest('CAVA unavailable: native parser coverage needs host')
        env=dict(os.environ,HOME=str(self.store.home),XDG_CONFIG_HOME=str(self.store.config))
        for theme in json.loads(REGISTRY.read_text())['themes']:
            colors=ADAPTERS['cava'].render(resolve(theme['id']),self.store)['colors.ini']
            path=self.store.home/'parse.ini';path.write_text("[input]\nmethod = fifo\nsource = /dev/zero\n[output]\nmethod = raw\nraw_target = /dev/null\n"+colors)
            p=subprocess.Popen([binary,'-p',str(path)],env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
            try:
                out,err=p.communicate(timeout=.15)
                self.fail((theme['id'],p.returncode,out,err))
            except subprocess.TimeoutExpired:
                p.terminate();out,err=p.communicate(timeout=3)
                self.assertNotIn(b'Error',err,(theme['id'],err))

if __name__=='__main__':unittest.main(verbosity=2)
