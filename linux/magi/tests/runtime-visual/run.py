#!/usr/bin/env python3
"""Production runtime visual/interaction contracts; isolated adapters, no native quality claims."""
import ast
import json
import sys
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

root=Path(__file__).resolve().parents[2]
# Reuse existing literal test adapters, without executing their runner.
tree=ast.parse((root/'tests/settings/modules.py').read_text())
stubs=next(ast.literal_eval(n.value) for n in ast.walk(tree) if isinstance(n,ast.Assign)
           and any(isinstance(t,ast.Name) and t.id=='stubs' for t in n.targets))
with tempfile.TemporaryDirectory(prefix='magi-runtime-visual-') as temporary:
    stage=Path(temporary);config=stage/'config'
    shutil.copytree(root/'.config/quickshell/magi',config)
    (config/'test-artwork.ppm').write_bytes(b'P6\n120 40\n255\n' + bytes([0,255,255]) * 120 * 40)
    for name, w, h in [('square',64,64),('portrait',40,120)]:
        (config/f'{name}.ppm').write_bytes(f'P6\n{w} {h}\n255\n'.encode() + bytes([255,120,20]) * w * h)
    (config/'services/TrayService.qml').write_text('pragma Singleton\nimport QtQuick\nTrayModel {}\n')
    (config/'settings.json').write_text('{"schemaVersion":10}')
    if os.environ.get('MAGI_ROUNDNESS_EQUIVALENCE'):
        script="const fs=require('fs'),vm=require('vm'),c=vm.createContext({});vm.runInContext(fs.readFileSync(process.argv[1],'utf8'),c);console.log(JSON.stringify(vm.runInContext('defaults()',c)))"
        seed=json.loads(subprocess.check_output(['node','-e',script,str(config/'settings/SettingsSchema.js')],text=True))
        values=json.loads(os.environ['MAGI_ROUNDNESS_SEED'])
        seed['appearance']['roundness']=values['roundness']
        seed['appearance']['theme']=os.environ['MAGI_ROUNDNESS_THEME']
        seed['bar']['visual']['workspacePills']['roundness']=values['workspace']
        if values['header_present']: seed['launcher']['headerRadius']=values['header']
        else: seed['launcher'].pop('headerRadius',None)
        (config/'settings.json').write_text(json.dumps(seed))
        before_settings=(config/'settings.json').read_bytes()
    if len(sys.argv) > 1 and sys.argv[1] in ('bar-image.qml', 'controlcentre-image.qml'):
        shutil.copy(root/'tests/bar-image/alpha.gif', config/'alpha.gif')
        # Optional operator asset is imported through the production worker in
        # this disposable XDG home, never copied into source or live Settings.
        if os.environ.get('MAGI_BAR_IMAGE_SOURCE'):
            shutil.copy(os.environ['MAGI_BAR_IMAGE_SOURCE'], config/'operator.gif')
    stubs['Battery'] += '\nproperty string statusText: "Unavailable"'
    # Replace only Hyprland input in the copied workspace presenter.
    workspace = config/'plugins/bar/workspaces/Workspaces.qml'
    source = workspace.read_text().replace('import Quickshell.Hyprland', '')
    source = source.replace('id: root', 'id: root; objectName: "testWorkspaces"; property int testCurrent: 1', 1)
    source = source.replace('Component.onCompleted: Hyprland.refreshWorkspaces()', '')
    source = source.replace('Hyprland.workspaces.values', '[{id:1,name:"1"},{id:2,name:"2"},{id:3,name:"3"}]')
    source = source.replace('outputScreen ? Hyprland.monitorFor(outputScreen) : null', '({activeWorkspace:{id:root.testCurrent}})')
    workspace.write_text(source)
    for name,body in stubs.items():
        (config/f'services/{name}.qml').write_text('pragma Singleton\nimport QtQuick\nQtObject { id: root\n'+body+'\n}')
    if len(sys.argv) > 1 and sys.argv[1] in ('settings-product.qml','lock-themes.qml'):
        # Review geometry with deterministic library/status data, never compositor
        # discovery. Real wallpaper apply/failure coverage has its own harness.
        (config/'services/Wallpaper.qml').write_text('''pragma Singleton
import QtQuick
QtObject {
    readonly property var preferences: Settings.data.wallpaper
    readonly property bool enabled: preferences.enabled
    property bool busy: false
    property bool currentKnown: true
    property string error: ""
    property string message: ""
    property var warnings: []
    property string scope: ""
    property string mode: "cover"
    property string filter: "All"
    property string currentPath: "fixture"
    property var monitors: [{name:"TEST-1"}]
    property var state: ({favourites:[],recents:[]})
    property var results: [{path:"fixture",name:"Synthetic landscape",url:Qt.resolvedUrl("../test-artwork.ppm")}]
    function prepare() {}
    function refresh() {}
    function random() {}
    function choose(path) {}
    function favourite(path) {}
    function start(request) {}
}
''')
    # Offscreen Qt has no layer-shell backend. Adapt only the native wrapper;
    # production bar content, masks and shared animation owners remain intact.
    path=config/'components/bar/Bar.qml'
    source=path.read_text()
    assert 'exclusiveZone: fullSurface ? geometry.reservation : 0' in source
    source=source.replace('PanelWindow {','FloatingWindow {',1).replace('        syncPlacement()', '        MagiServices.SurfaceOrigin.mainScreen = bar.outputScreen\n        syncPlacement()')
    start=source.index('    exclusiveZone:')
    end=source.index('    implicitHeight:',start)
    source=source[:start]+"    property int exclusiveZone: fullSurface ? geometry.reservation : 0\n    implicitWidth: 1200\n"+source[end:]
    path.write_text(source)
    path=config/'components/hub/HubWindow.qml'
    source=path.read_text().replace('PanelWindow {','FloatingWindow {\n    implicitWidth: 1920; implicitHeight: 1080',1)
    # Offscreen protocol fixture; native keyboard delivery remains an operator gate.
    source = source.replace('HyprlandFocusGrab {', 'QtObject {\n        signal cleared()\n        property var windows\n        property bool active')
    path.write_text('\n'.join(line for line in source.splitlines() if not any(token in line for token in
        ['anchors { top: true;', 'exclusionMode:', 'WlrLayershell.'])))
    if len(sys.argv) > 1 and sys.argv[1] == 'colours.qml':
        # Read the oracle directly from the immutable committed tree, never from
        # current helper formulas. Relocate imports only to share identical inputs.
        def old(path):
            return subprocess.check_output(['git','show','7afd1c6:linux/magi/.config/quickshell/magi/' + path],cwd=root,text=True)
        reference=config/'reference';reference.mkdir()
        for name in ['Theme.qml','RenderTokens.qml','ThemeRegistry.qml']:
            (reference/name).write_text(old('theme/'+name))
        (reference/'palettes').mkdir()
        (reference/'palettes/registry.json').write_text(old('theme/palettes/registry.json'))
        (reference/'qmldir').write_text('singleton Theme 1.0 Theme.qml\nsingleton RenderTokens 1.0 RenderTokens.qml\nsingleton ThemeRegistry 1.0 ThemeRegistry.qml\n')
        tile=old('plugins/bar/controlcentre/ControlTile.qml')
        tile=tile.replace('"../../../components/controls"','"../components/controls"').replace('"../../../theme"','"."')
        (reference/'ControlTile.qml').write_text(tile)
        # Phase 10A replaces icon lookup. This oracle compares tile geometry and
        # semantic RGBA supplied to the shared renderer, not resolver identity.
        # tests/settings/icons.cjs independently covers the new manifest contract.
    if len(sys.argv) > 1 and sys.argv[1] == 'weather.qml':
        (config/'services/weather.py').rename(config/'services/weather_backend.py')
        shutil.copy(root/'tests/weather/fixture.py',config/'services/weather.py')
    (config/'test.qml').write_text((Path(__file__).parent / (sys.argv[1] if len(sys.argv) > 1 else 'runtime.qml')).read_text().replace('../../.config/quickshell/magi/',''))
    runtime=stage/'runtime';runtime.mkdir(mode=0o700)
    env=dict(os.environ,QT_QPA_PLATFORM='offscreen',QT_QUICK_BACKEND='software',XDG_RUNTIME_DIR=str(runtime),XDG_STATE_HOME=str(stage/'state'), HOME=str(stage), XDG_CONFIG_HOME=str(stage/'xdg-config'), XDG_DATA_HOME=str(stage/'data'), XDG_CACHE_HOME=str(stage/'cache'))
    env['MAGI_LOCK_THEME_WALLPAPER']=str(config/'test-artwork.ppm')
    if len(sys.argv) > 1 and sys.argv[1] == 'bar-image.qml':
        from PyQt6.QtGui import QImage, QColor
        static = QImage(24, 24, QImage.Format.Format_RGBA8888)
        static.fill(QColor(20, 40, 60, 128))
        static.save(str(config/'static-alpha.png'))
        # A different two-frame animation with the same dimensions and bounds.
        gif = (config/'alpha.gif').read_bytes()
        (config/'second.gif').write_bytes(gif.replace(b'\xff\x00\x00', b'\x00\xff\x00', 1))
        env['MAGI_BAR_IMAGE_TEST_CAPTURE'] = str(stage)
    if len(sys.argv) > 1 and sys.argv[1] == 'controlcentre-image.qml':
        from PyQt6.QtGui import QImage, QColor
        fixture = QImage(100, 200, QImage.Format.Format_RGBA8888)
        fixture.fill(QColor(0, 0, 0, 0))
        for y in range(10, 190):
            for x in range(10, 80): fixture.setPixelColor(x, y, QColor(240, 40, 20, 255))
        for y in list(range(40, 60)) + list(range(120, 140)):
            for x in range(80, 95): fixture.setPixelColor(x, y, QColor(20, 80, 240, 255))
        fixture.setPixelColor(10, 10, QColor(240, 40, 20, 128))
        fixture.save(str(config/'decoration.png'))
        env['MAGI_DECORATION_TEST_CAPTURE'] = str(stage)
    env.pop('WAYLAND_DISPLAY',None);env.pop('DISPLAY',None);env.pop('MAGI_LOCK_DESIGNER',None)
    try:
        result=subprocess.run(['quickshell','-p',str(config/'test.qml'),'--no-color'],env=env,capture_output=True,text=True,timeout=180 if len(sys.argv) > 1 and sys.argv[1] in ("appearance.qml", "typography.qml", "palettes.qml") else 60)
    except subprocess.TimeoutExpired as error:
        print((error.stdout or b"").decode(errors="replace"), flush=True)
        print((error.stderr or b"").decode(errors="replace"), flush=True)
        raise
    output=result.stdout+result.stderr
    if os.environ.get('MAGI_ROUNDNESS_EQUIVALENCE'):
        assert (config/'settings.json').read_bytes()==before_settings, 'Read-only capture wrote Settings'
    checked='\n'.join(line for line in output.splitlines() if 'Failed to start IPC server' not in line
                      and 'This plugin does not support setting window masks' not in line
                      and 'WARN: Unable to find hyprland socket. Cannot connect to hyprland.' not in line)
    if len(sys.argv) > 1 and sys.argv[1] == 'controlcentre-image.qml':
        # Only this deliberately missing fixture's Image errors are expected.
        # The QML test must also prove it hides and the panel remains interactive.
        checked = '\n'.join(line for line in checked.splitlines()
            if not ('Cannot open:' in line and 'e' * 64 + '.png' in line
                and ('QML Image:' in line or 'QML Loader (parent or ancestor of QQuickImage)' in line)))
    print(checked)
    if len(sys.argv) > 1 and sys.argv[1] == 'bar-image.qml' and result.returncode == 0:
        from PyQt6.QtGui import QImage
        alpha = QImage(str(stage/'alpha.png'))
        composed = QImage(str(stage/'composed.png'))
        later = QImage(str(stage/'later-frame.png'))
        static = QImage(str(stage/'static-alpha.png'))
        assert not any(im.isNull() for im in [alpha, composed, later, static])
        assert alpha.pixelColor(60, 20).alpha() == 0, 'transparent source padding survives scaling'
        assert alpha.pixelColor(80, 36).getRgb() == (255, 0, 0, 255), 'source red survives theme'
        assert composed.pixelColor(60, 20).getRgb() == (0, 255, 0, 255), 'background visible through alpha'
        assert composed.pixelColor(80, 36).getRgb() == (255, 0, 0, 255)
        assert later.pixelColor(58, 20).blue() == 255, 'later-frame content survives union crop'
        assert static.pixelColor(80, 32).alpha() == 128, 'partial PNG alpha survives QML'
    if len(sys.argv) > 1 and sys.argv[1] == 'controlcentre-image.qml' and result.returncode == 0:
        from PyQt6.QtGui import QImage
        a = QImage(str(stage/'decoration-alpha.png'))
        b = QImage(str(stage/'decoration-theme.png'))
        assert not a.isNull() and not b.isNull()
        assert a.pixelColor(195,110).alpha() == 0, 'source alpha outside panel'
        assert a.pixelColor(205,110).getRgb() == (0,255,0,255), 'real panel through source alpha'
        assert a.pixelColor(200,65).getRgb() == (20,80,240,255), 'hand above real panel border'
        assert a.pixelColor(130,80).getRgb() == (240,40,20,255), 'original body colour'
        assert a.pixelColor(123,30).alpha() == 128, 'partial source alpha survives'
        assert a == b, 'theme changes leave artwork unchanged'
        first = QImage(str(stage/'decoration-gif-first.png'))
        later = QImage(str(stage/'decoration-gif-later.png'))
        assert not first.isNull() and not later.isNull()
        assert first.pixelColor(20,70).alpha() == 0, 'GIF transparent padding survives'
        assert first.pixelColor(60,140).getRgb() == (255,0,0,255), 'GIF original red'
        assert later.pixelColor(20,70).getRgb() == (0,0,255,255), 'later GIF content fits union'

    assert result.returncode==0 and 'PASS' in output and ({'roundness-features.qml':'Feature roundness geometry PASS','roundness.qml':'Roundness impact PASS','controlcentre-image.qml':'Control Centre decoration runtime PASS','bar-image.qml':'Custom Image runtime PASS','lock-themes.qml':'Lock themes product and runtime PASS','daily-polish.qml':'Daily polish runtime PASS','settings-finish.qml':'Settings finish PASS','theme-gallery.qml':'Theme gallery PASS','settings-product.qml':'Settings product review PASS','quality.qml':'Phase16 quality PASS','palettes.qml':'Palette expansion preview PASS','profile.qml':'Profile responsive pinned navigation PASS','../phase12d/runtime.qml':'Phase12D runtime composition PASS','../phase12b/surfaces.qml':'Phase12B surfaces PASS','typography.qml':'Phase 2E.2 typography navigation toggles PASS','weather.qml':'Weather service PASS','feedback.qml':'Phase 2E.1 feedback PASS','polish.qml':'Phase 2E polish PASS','secondary.qml':'Secondary surfaces PASS','appearance.qml':'CC appearance and preview PASS','colours.qml':'7afd1c6 colour equivalence PASS','hub.qml':'Hub production preview PASS'}[sys.argv[1]] if len(sys.argv) > 1 else 'Artwork contour geometry PASS') in output and 'ERROR' not in checked and 'WARN' not in checked and 'FAIL!' not in checked and 'FAIL:' not in checked

    if len(sys.argv) > 1 and sys.argv[1] == 'palettes.qml' and env.get('MAGI_PALETTE_PREVIEWS'):
        captures = Path(env['MAGI_PALETTE_PREVIEWS'])
        themes = json.loads((config/'theme/palettes/registry.json').read_text())['themes'][18:]
        for theme in themes:
            payload = (captures/(theme['id']+'.png')).read_bytes()
            assert payload.startswith(b'\x89PNG\r\n\x1a\n') and len(payload) > 1000, theme['id']
        print('Verified eight production-component PNG captures:', captures)
