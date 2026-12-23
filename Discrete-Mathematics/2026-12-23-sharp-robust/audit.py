"""Check saved and freshly generated logs, Lean excerpts and finite test outputs."""
from pathlib import Path
import re
import subprocess
import sys

root = Path(__file__).resolve().parent
log = Path(sys.argv[1]) if len(sys.argv) > 1 else root / 'verification.txt'
lines = log.read_text().splitlines()
assert not any(re.search(r'\b(error|warning|sorryAx|admit)\b', s) for s in lines)
units = [Path(s.split(' ', 1)[1]) for s in lines if s.startswith('Checking ')]
assert len(units) == len({p.stem for p in units}) == 58
local = {root / p for p in units if p.parent == Path('lean')}
assert local == set((root / 'lean').glob('*.lean')) and len(local) == 16
for unit in units:
    source = (root / unit).read_text()
    assert not re.search(r'\b(sorry|admit|native_decide|axiom)\b', source), unit

allowed = {'propext', 'Classical.choice', 'Quot.sound'}
reports = {}
for line in lines:
    if 'depends on axioms' in line:
        name, axioms = re.fullmatch(r"'([^']+)' depends on axioms: \[([^\]]*)\]", line).groups()
        assert set(axioms.split(', ')) <= allowed, line
        reports[name] = axioms
assert len(reports) == 65
for name in ['sharp', 'tradeoff', 'upper', 'circulants', 'joint', 'uniform83']:
    assert 'Sharp.' + name in reports

for doc, unit in [('README.md', 'Optimum'), ('mixed.md', 'SharpTradeoff')]:
    excerpt, = re.findall(r'```lean\n(.*?)\n```', (root / doc).read_text(), re.S)
    assert excerpt + ' := by' in (root / 'lean' / (unit + '.lean')).read_text()
for name in ['pilot', 'outages']:
    fresh = subprocess.check_output([sys.executable, root / (name + '.py')])
    assert fresh == (root / (name + '.txt')).read_bytes(), name
print('58 modules, 65 standard axiom reports, both theorem excerpts and both finite tests checked.')
