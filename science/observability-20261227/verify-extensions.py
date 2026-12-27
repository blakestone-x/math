"""Run the second release's analytic examples and integer certificates."""
from pathlib import Path
import os
import subprocess
import sys

if not __debug__ or os.environ.get('PYTHONOPTIMIZE'):
    raise RuntimeError('Enable assertions before running the checks.')
root=Path(__file__).resolve().parents[1]
tests=[
    ('hidden-heat/shell','verify.py','verification.txt'),
    ('hidden-heat/shell','pulse.py','pulse.txt'),
    ('hidden-heat/geometric-bounds','check.py','checks.txt'),
    ('hidden-heat/thin-domains','verify.py','verification.txt'),
    ('periodic-chains/phase-recovery','check.py','check.txt'),
    ('periodic-chains/phase-recovery','lift.py','lift.txt'),
    ('periodic-chains/phase-recovery','fifth.py','fifth.txt'),
]
for folder,script,log in tests:
    base=root/folder
    r=subprocess.run([sys.executable,'-B',script],cwd=base,text=True,
                     stdout=subprocess.PIPE,check=True)
    if r.stdout.strip()!=(base/log).read_text().strip():
        print(r.stdout)
        raise AssertionError(f'Compare output with {folder}/{log}. Check for rounding differences.')
    print(f'{folder}/{script} matched {log}',flush=True)
print('All seven extension checks passed. The continuum proofs require analytic review.')
