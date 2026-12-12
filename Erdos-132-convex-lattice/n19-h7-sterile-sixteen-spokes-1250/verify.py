"""Seven active, one sterile, exactly sixteen spokes. Imports batch 1237."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / 'n19-h7-two-pair-alignments-1237'))
from incidence import inner,fmt,crosses,diag
from itertools import combinations
from collections import Counter
def pq(i,j):return tuple(sorted((i,j)))
def outerS(e):
 V=range(7)
 P=list(combinations(V,2))
 out=[]
 for m in range(4,8):
  for G in combinations(P,m):
   if any(not 1<=sum(i in p for p in G)<=3 for i in V):continue
   if any(not set(p)&set(q) and not crosses(p,q) for p,q in combinations(G,2)):continue
   choices=[p for p in P if p not in G and all(set(p)&set(q) or crosses(p,q) or all(d in G for d in diag(p,q)) for q in G)]
   for M in combinations(choices,e):
    if any(not set(p)&set(q) and not crosses(p,q) and not any(d in G for d in diag(p,q)) for p,q in combinations(M,2)):continue
    for i in V:
     fan=[pq(i,(i+s)%7) for s in range(1,7)]
     both=[p for p in fan if p in G+M]
     high=[p for p in fan if p in G]
     F=set(both[1:-1])&set(M)|set(high[1:-1])
     if any(6 not in p or i==6 for p in F):break
    else:out.append((G,M))
 return out
from incidence import I

def allsets():
    # H_6 sterile.  H_0 covers B_0,B_1.  No further cyclic quotient.
    for E in I:
        N=[{j for j in range(8) if pq(i,j) in E} for i in range(8)]
        for a,b in combinations(range(1,8),2):
            gap=[k for k in range(8) if k not in (a,b)]
            C=[{i,(i+1)%8} for i in gap]+[set()]
            good=[N[i]&N[(i+1)%8] for i in gap]+[set()]
            req={pq(gap.index(i),gap.index(j)) for x,y in E for k in (0,-1)
                for i,j in [((x+k)%8,(y+k)%8)] if i in gap and j in gap}
            yield E,C,good,req,(a,b)
def fits(G,M,C,good,req):
 if not req<=set(G):return False
 if any(6 not in p and any(good[i] for i in p) for p in M):return False
 if any(6 not in (i,j) and (good[i]-C[j] or good[j]-C[i]) for i,j in G):return False
 return True

def status(E,C,G,M,t):
    N=[{j for j in range(7) if pq(i,j) in G} for i in range(7)]
    rows=[]
    for i in range(7):
        for a,b in combinations(sorted(N[i]),2):
            for x in C[a]&C[b]:
                # Test every R-neighbor; none is a contact of a,b.
                Y=[j for j in range(8) if pq(x,j) in E]
                assert Y
                for y in Y:
                    assert y not in C[a]|C[b]
                    rows.append((i,a,b,x,y))
    if not rows:return 'keep'
    assert all((a,b) not in G for i,a,b,x,y in rows)
    if any(y not in C[i] or len(N[i])==3 for i,a,b,x,y in rows):
        return 'averaging'
    # At most one ordinary minimum pair charged per hull index not
    # joined at D to the sterile vertex. Shared-partner candidates:
    shared=[i for i in range(6) if N[i]&N[6]
            and all(pq(i,j) in G+M for j in N[6])
            and all(pq(6,j) in G+M for j in N[i])]
    hull=7-len(N[6])+len(shared)
    assert hull<=(7 if t else 9)
    assert 10+2*t+hull<20
    return 'minimum'

assert not inner(6,3)
for e in (4,5):
    O=outerS(e)
    assert len(O)=={4:452,5:167}[e]
    stats=Counter()
    for E,C,good,req,missing in allsets():
        t=8-len(set.union(*C))
        assert t in (0,1)
        for G,M in O:
            if not fits(G,M,C,good,req):continue
            why=status(E,C,G,M,t)
            stats[t,why]+=1
            if '--ledger' in sys.argv:
                print(e,t,missing,fmt(E),'|',fmt(G),'|',fmt(M),'|',why)
    print('e, outer, aligned:',e,len(O),sum(stats.values()))
    for t in (0,1):
        print(' t, averaging, minimum, keep:',t,stats[t,'averaging'],stats[t,'minimum'],stats[t,'keep'])
    assert stats[1,'keep']==0 and stats[0,'keep']=={4:827,5:290}[e]

