"""Seven active centers, seventeen spokes; pass a batch 1249 --residual file."""
from pathlib import Path
from hashlib import sha256
import sys
from collections import Counter,defaultdict
from itertools import combinations
def flank(C,E,G,M):
 for i,j in M:
  for u,v in ((i,j),(j,i)):
   a,b=C[u]
   if a==b:continue
   first=(v-u)%7<min((x+y-2*u)%7 for x,y in G if u in (x,y))
   assert first or (v-u)%7>max((x+y-2*u)%7 for x,y in G if u in (x,y))
   z=a if first else b
   for x,y in E:
    if z in (x,y) and x+y-z not in C[v]:return False
 return True
def parse(s):return tuple(tuple(map(int,p)) for p in s.split())
R=defaultdict(set)
data=''.join(line+'\n' for line in Path(sys.argv[1]).read_text().splitlines() if line.count(' | ')==4)
assert sha256(data.encode()).hexdigest()=='91498d73d00ba41317ad7db3616eaa8fb0d202e79d1fa44c189bb13b7f039969'
for line in data.splitlines():
 _,c,e,g,m=line.strip().split(' | ')
 R[parse(c[4:]),parse(e),parse(g)].add(parse(m))
def rows(r):
 for (C,E,G),lists in R.items():
  for M in combinations(sorted(set().union(*lists)),r):
   if all(P in lists for P in combinations(M,3)):
    yield C,E,G,M

def pq(i,j):return tuple(sorted((i,j)))
def inventory(C,E,G,M):
    out=[]
    for (a,f),(b,c) in combinations(M,2):
        for a1,f1 in ((a,f),(f,a)):
            # b,c remain fixed. a1,b are the centers of X.
            if pq(a1,c) not in G or pq(b,f1) not in G: continue
            for x in set(C[a1])&set(C[b]):
                for y in set(C[c])&set(C[f1]):
                    if pq(x,y) in E:
                        out.append((a1,b,c,f1,x,y))
    return out

def overlap(C,E,G,M):
    T=inventory(C,E,G,M)
    for I,J in combinations(T,2):
        union=set(I[:4])|set(J[:4])
        common=set(I[:4])&set(J[:4])
        if len(common)!=2 or tuple(sorted(common)) not in G:continue
        b,f=sorted(common)
        def extract(T):
            a1,b1,c1,f1,x,y=T
            if b in (c1,f1):
                a1,b1,c1,f1,x,y=c1,f1,a1,b1,y,x
            a,=set((a1,b1))-{b}
            c,=set((c1,f1))-{f}
            return a,c,x,y
        a,c,x,y=extract(I)
        p,q,z,w=extract(J)
        assert len({x,y,z,w})==4 and len(union)==6
        assert set(C[a])&set(C[b])=={x} and set(C[c])&set(C[f])=={y}
        assert set(C[p])&set(C[b])=={z} and set(C[q])&set(C[f])=={w}
        assert {e for e in G if set(e)<=union}=={pq(a,c),pq(b,f),pq(p,q)}
        assert {e for e in M if set(e)<=union}=={pq(a,f),pq(b,c),pq(p,f),pq(b,q)}
        assert {e for e in E if set(e)<={x,y,z,w}}=={pq(x,y),pq(z,w)}
        assert sum(len(set(C[i])&{x,y,z,w}) for i in union)==8
        # pivots B,F with A and P on opposite sides of BF.
        assert (b<a<f)!=(b<p<f)
        return a,b,c,f,p,q,x,y,z,w


assert sum(map(len,R.values()))==6480
for r in (4,5):
    total=0
    k=Counter()
    for args in rows(r):
        total+=1
        if not flank(*args):continue
        trap=overlap(*args)
        k[len(inventory(*args)),bool(trap)]+=1
        if '--ledger' in sys.argv:print(r,*args,'|',trap)
        if not trap and '--residual' in sys.argv:print(r,*args)
    print('e, lifted, after flanks, remaining:',r,total,sum(k.values()),sum(n for (_,bad),n in k.items() if not bad))
    print('trapezoids, shared diagonal:',sorted(k.items()))
    assert total=={4:4525,5:1700}[r]
    assert k==({(1,False):234,(2,False):63,(2,True):192} if r==4 else {(2,True):48})

