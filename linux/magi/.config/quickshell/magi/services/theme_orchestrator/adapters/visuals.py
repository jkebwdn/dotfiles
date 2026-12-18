"""Optional CAVA colours consumed by the guarded launch hook."""
from .base import Adapter
from ..storage import Conflict


class Cava(Adapter):
    optional = True
    config_path = 'quickshell/magi/services/terminal_visuals.sh'
    boundary = 'Next launch through the MAGI shell hook; running processes are unchanged.'
    id, label, executable = 'cava', 'CAVA', 'cava'
    compatibility = 'CAVA 1.0.0; next-launch colour snapshot, no signals or audio reconfiguration'

    def detect(self, store):
        result = super().detect(store)
        if result['available'] and not result['configured']:
            result['reason'] = 'Canonical terminal visuals bootstrap missing'
        return result

    def plan(self, store, options):
        raise Conflict('Install the canonical terminal visuals bootstrap before enrollment')

    def render(self, palette, store):
        p = palette['roles']
        roles = ('teal', 'accent', 'green', 'warning', 'peach', 'red')
        lines = ['[color]', "background = 'default'", "foreground = '%s'" % p['accent'], 'gradient = 1', 'gradient_count = 6']
        lines += ["gradient_color_%d = '%s'" % (i+1, p[role]) for i, role in enumerate(roles)]
        return {'colors.ini': '\n'.join(lines)+'\n'}
