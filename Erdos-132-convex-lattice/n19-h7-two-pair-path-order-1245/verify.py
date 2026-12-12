"""Exact replay of all aligned path comparisons, in batch 1237 order."""
from pathlib import Path
from collections import Counter
from itertools import combinations
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent / 'n19-h7-two-pair-alignments-1237'))
from incidence import R,fmt
def pq(i,j):return tuple(sorted((i,j)))
def comparisons(E,G,M):
    N=[[j for j in range(7) if pq(i,j) in G] for i in range(7)]
    V=[i for i in range(7) if len(N[i])==2]
    assert all((N[i][1]-N[i][0]) in [1,6] for i in V)
    # Every flank is strictly below d.  0 denotes the missing junction.
    assert all(tuple(N[i]) not in G+M for i in V)
    X={i:(max(N[i]) if max(N[i])-min(N[i])==1 else 0) for i in V}
    assert len(set(X.values()))==len(V)
    Q=[]
    for i,j in G:
        if i not in V or j not in V: continue
        a=next(k for k in N[i] if k!=j)
        b=next(k for k in N[j] if k!=i)
        assert len(set((a,i,j,b)))==4 and pq(a,b) not in G
        x,y=pq(X[i],X[j])
        if x: w=int((x,y) in E)
        else: continue  # no virtual junction used
        Q.append((i,j,w,int(pq(a,b) in M)))
    for (i,j,x,d),(k,l,y,e) in combinations(Q,2):
        if not {i,j}&{k,l}:continue
        verts={i,j,k,l}
        assert len(verts)==3 and len(verts.union(*(N[v] for v in verts)))==5
        reason='pass'
        if x==y==1 and d!=e:reason='tie'
        elif (x>y and e) or (x<y and d):reason='order'
        yield (i,j,k,l,x,d,y,e,reason)
counts=Counter()
stages=Counter()
survivors=[]
for n,(E,G,M) in enumerate(R,1):
    C=list(comparisons(E,G,M))
    counts.update(p[-1] for p in C)
    reasons={p[-1] for p in C}
    reason=next((s for s in ('tie','order') if s in reasons),'keep')
    stages[len(E),reason]+=1
    if reason=='keep':survivors.append(n)
    if '--ledger' in sys.argv:print(n,fmt(E),'|',fmt(G),'|',fmt(M),'|',reason,C)
print('comparisons by outcome:',sorted(counts.items()))
for h in (4,5,6):print('inner edges',h,'tie/order/keep:',*(stages[h,s] for s in ('tie','order','keep')))
print('retained 1-based row indices:',*survivors)
assert len(R)==312 and len(survivors)==224
assert [stages[h,'keep'] for h in (4,5,6)]==[143,77,4]
assert counts=={'order':90,'pass':258,'tie':36}
assert [(n,len(G)) for n,(E,G,M) in enumerate(R,1) if n in survivors and len(E)==6]==[(1,5),(3,5),(39,5),(82,5)]

