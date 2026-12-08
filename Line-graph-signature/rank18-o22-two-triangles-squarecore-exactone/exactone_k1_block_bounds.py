import hashlib
from pathlib import Path
import sys

assert __debug__ and len(sys.argv)==2
m=Path(sys.argv[1]).read_bytes()
def sha(x):return hashlib.sha256(x).hexdigest()
assert sha(m)=="7c101ea94c8d11f9d5814bb8e9aa7c77669afb060c7d982c7ffe08e77b9b94e0"
rows=[]
t=[0,0,0];p=[0,0,0];idx=0
for l in m.splitlines(keepends=True):
    if not l.startswith(b"row "):continue
    r=tuple(map(int,l.split()[1:]))
    i,o,c,T,q,k,sq,pe=r
    assert i==idx and q==1 and 0<=k<=2 and 0<=pe<=sq==(12376,11011,9724)[k]
    idx+=1
    t[k]+=1;p[k]+=pe
    if k==1:rows.append((l,r))
assert idx==270896 and t==[8412,120877,141607] and p==[4865372,193317798,340969631]
assert len(rows)==120877
print("scope block first stop rows active post-square post-pentagon max-per-type row-sha256")
b=[]
for j in range(1024):
    a,e=j*len(rows)//1024,(j+1)*len(rows)//1024
    q=rows[a:e]
    v=(len(q),sum(r[7]!=0 for _,r in q),sum(r[6] for _,r in q),sum(r[7] for _,r in q),max(r[7] for _,r in q))
    b.append(v)
    print("k1-1024",j,a,e,*v,sha(b"".join(line for line,_ in q)))
assert tuple(map(max,zip(*b)))[:2]==(119,119)
assert max(r[3] for r in b)==524242 and max(r[4] for r in b)==11011
print("max",*map(max,zip(*b)))
