"""Recompute all finite checks. Run from any directory with Python 3.10+."""
from pathlib import Path
import subprocess, sys, time
if not __debug__:
    raise RuntimeError("Run with assertions enabled")
root = Path(__file__).resolve().parent
cases = sorted(p for d in ('quantum', 'deletions') for p in (root/d).glob('*.py'))
for p in cases:
    print('\n---',p.relative_to(root),'---',flush=True)
    subprocess.run([sys.executable,'-B',str(p)], cwd=p.parent, check=True)
print('\nCompleted',len(cases),'scripts.',flush=True)
