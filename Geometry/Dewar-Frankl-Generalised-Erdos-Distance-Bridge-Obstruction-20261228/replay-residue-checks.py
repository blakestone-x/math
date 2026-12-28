"""Run the finite checks for the December 27 residue and displacement notes."""
from pathlib import Path
from subprocess import run
import sys
import difflib

ROOT = Path(__file__).resolve().parent
STAR = ROOT / 'hinge-transfer' / 'star'
CASES = [(ROOT, 'one-power'), (ROOT, 'two-powers'), (ROOT, 'packing'), (ROOT, 'sections'), (ROOT, 'removal'),
         (ROOT, 'mixed-arms'),
         (ROOT, 'cross-arms'),
         (ROOT, 'density-sections'),
         (ROOT, 'block-pins'),
         (ROOT, 'angular'),
         (ROOT, 'half-active'), (ROOT, 'all-paired'), (ROOT, 'split-inert'), (ROOT, 'low-patterns'), (ROOT, 'full-rank'),
         (STAR, 'balanced-masks'), (STAR, 'rational-residues'), (STAR, 'reduction')]

if __name__ == '__main__':
    for folder, stem in CASES:
        name = 'check_' + stem.replace('-', '_') + '.py'
        saved = (folder / (stem + '-results.txt')).read_text(encoding='utf-8')
        result = run([sys.executable, '-B', name], cwd=folder, text=True,
                     capture_output=True)
        if result.returncode:
            sys.exit(result.stderr or f"{name} failed")
        if saved.splitlines() != result.stdout.splitlines():
            sys.exit(''.join(difflib.unified_diff(saved.splitlines(True),
                     result.stdout.splitlines(True), fromfile='recorded', tofile=name)))
        print(name, "matches", flush=True)
