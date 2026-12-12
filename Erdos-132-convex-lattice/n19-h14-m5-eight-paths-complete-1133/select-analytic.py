"""Retain analytic receipts from the same shard as a completed terminal replay."""
import sys,re
from pathlib import Path
root=Path(sys.argv[1]);seen={}
for p in sorted(root.glob('*.txt')):
    text=p.read_text()
    closed=set(re.findall(r'^PASS u(\d+) forward: .*zero final cutoffs$',text,re.M))
    for m in re.finditer(r'^ANALYTIC u(\d+): .*$',text,re.M):
        i=m[1]
        if i in closed:
            assert i not in seen
            seen[i]=m[0]
for i in sorted(seen,key=int):print(seen[i])
