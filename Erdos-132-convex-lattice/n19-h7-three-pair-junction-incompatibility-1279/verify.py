"""Three marked hull pairs: pass batch 1249 --residual output."""
from collections import Counter
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import sys

def parse(s):
    return tuple(tuple(map(int,p)) for p in s.split())

def pair(u,v):
    return tuple(sorted((u,v)))

def flank(C,E,G,M):
    for i,j in M:
        for u,v in ((i,j),(j,i)):
            first,last=C[u]
            if first==last:continue
            dp=[(sum(p)-2*u)%7 for p in G if u in p]
            assert (v-u)%7<min(dp) or (v-u)%7>max(dp)
            z=first if (v-u)%7<min(dp) else last
            if any(z in e and sum(e)-z not in C[v] for e in E):return False
    return True

def inventory(C,E,G,M):
    centers=[{i for i,c in enumerate(C) if x in c} for x in range(12)]
    out={}
    for z,w in E:
        if len(centers[z])!=2 or len(centers[w])!=2:continue
        b,p=sorted(centers[z])
        for f in centers[w]:
            q,=centers[w]-{f}
            if len({b,p,q,f})!=4:continue
            if pair(b,f) not in G or pair(p,q) not in G:continue
            if pair(p,b) in G+M or pair(q,f) in G+M:continue
            if pair(b,q) in G or pair(p,f) in G:continue
            a,r=pair(b,f)
            assert (a<p<r)!=(a<q<r)
            m=int(pair(b,q) in M)+int(pair(p,f) in M)
            out[m]=p,b,q,f,z,w
    return out

data=''.join(x+'\n' for x in Path(sys.argv[1]).read_text().splitlines() if x.count(' | ')==4)
assert sha256(data.encode()).hexdigest()=='91498d73d00ba41317ad7db3616eaa8fb0d202e79d1fa44c189bb13b7f039969'
totals=Counter()
for line in data.splitlines():
    ix,h,e,g,m=line.split(' | ')
    C,E,G,M=map(parse,(h[4:],e,g,m))
    key=12-int(h[0]),len(set(sum(E,()))),len(E)
    inv={}
    if not flank(C,E,G,M):tag='flank'
    else:
        inv=inventory(C,E,G,M)
        if 2 in inv and 1 in inv:tag='half'
        elif 2 in inv and 0 in inv:tag='zero'
        elif 2 in inv:tag='full'
        else:tag='no full'
    totals[key,tag]+=1
    if '--residual' in sys.argv and tag in ('full','no full'):print(line)
    if '--ledger' in sys.argv:print(ix,key,tag,inv)
print('(smooth, active, R edges): input, flank rejected, half, zero, full left, no full left')
columns=('flank','half','zero','full','no full')
def report(key,L):print(key,sum(L),*L)
for key in sorted(set(k for k,t in totals)):
    report(key,[totals[key,t] for t in columns])
L=[sum(v for (key,tag),v in totals.items() if tag==t) for t in columns]
report('total',L)
assert L==[4916,1020,98,170,276]
