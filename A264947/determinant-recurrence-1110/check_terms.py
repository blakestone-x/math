"""Compare coefficient outputs and optionally the official 80-term b-file."""
from pathlib import Path
import sys
here=Path(__file__).resolve().parent
rows=here.joinpath('terms.txt').read_text().splitlines()
assert len(rows)==128
for i,row in enumerate(rows,1):
    n,v=map(int,row.split())
    assert n==i and v>0
for p in sys.argv[1:3]:
    assert Path(p).read_text().splitlines()==rows
if len(sys.argv)>3:
    prior=[' '.join(line.split()) for line in Path(sys.argv[3]).read_text().splitlines()
           if line.strip() and line.lstrip()[0].isdigit()]
    assert len(prior)==80 and rows[:80]==prior
print('PASS the requested term comparisons')
