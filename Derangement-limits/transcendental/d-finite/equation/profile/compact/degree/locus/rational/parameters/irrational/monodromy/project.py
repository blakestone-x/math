"""Order masks by selectivity among smaller primes."""
from pathlib import Path
from hashlib import sha256
import sys

if not __debug__:raise RuntimeError("Enable assertions")
rows=[]
for line in Path(sys.argv[1]).read_text().splitlines():
    p,n,t,x,c,data,h=line.split()
    p=int(p)
    masks=(Path(sys.argv[2])/f'prime{p}').read_bytes()
    assert sha256(masks).hexdigest()==h
    a=masks.decode().splitlines()
    assert [str(s.count("1")) for s in a]==[t,x,c]
    assert all(len(s)==p and set(s)==set("01") for s in a)
    s=a[int(sys.argv[3])]
    rows.append((p>380,s.count("1")/p,p,s))
assert len({p for _,_,p,s in rows})==len(rows)
for _,_,p,s in sorted(rows):print(p,s)
