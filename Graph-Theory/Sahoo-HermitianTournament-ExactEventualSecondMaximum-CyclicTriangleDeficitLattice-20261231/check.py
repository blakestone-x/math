"""Numerical diagnostic; not part of the analytic proof."""
import itertools, math
import numpy as np
import mpmath as mp

mp.mp.dps=70
def second_root(n,a,b):
    a,b=map(mp.mpf,(a,b));phi=mp.atan(b/a)
    # Work in angles for stable high-precision differences.
    f=lambda th:(n-3)*th+mp.atan(3*mp.tan(th))-phi
    th=mp.findroot(f,(phi/n,phi/(n-2)))
    return b/mp.tan(th)-a,b/mp.tan(phi/n)-a,8*b*phi

for a,b in [(1,1),(.7,1.2),(3,.2)]:
    for n in [32,128,512,4096]:
        L,M,c=second_root(n,a,b)
        rel=abs(n*n*(M-L)/c-1)
        assert rel < mp.mpf(1)/n
        print(f"root gap PASS a={a} b={b} n={n} n²Δ={float(n*n*(M-L)):.9f} target={float(c):.9f}")
    
def trans(n,a,b):
    return a*(np.ones((n,n))-np.eye(n))+1j*b*(np.triu(np.ones((n,n)),1)-np.tril(np.ones((n,n)),-1))
def cyclic_count(n,rev):
    scores=np.arange(n-1,-1,-1)
    for i,j in rev:scores[i]-=1;scores[j]+=1
    return math.comb(n,3)-sum(int(s)*(int(s)-1)//2 for s in scores)
for n in [24,48,96,192]:
    a,b=1.,1.
    A=trans(n,a,b);M=1/math.tan(math.pi/(4*n))-1
    cases=[[(0,2)],[(0,2),(3,5)],[(n//2,n//2+3),(n//2+1,n//2+2)],[(0,3),(0,2),(2,3)]]
    for rev in cases:
        B=A.copy()
        for i,j in rev:B[i,j]=B[i,j].conjugate();B[j,i]=B[j,i].conjugate()
        c=cyclic_count(n,rev)
        gap=n*n*(M-np.linalg.eigvalsh(B)[-1])
        # Diagnostic tolerance looser than proven uniform O(log n/n).
        assert abs(gap-2*math.pi*c)<20*(c+1)*math.log(n)/n
        print(f"reversal PASS n={n} reversals={len(rev)} c3={c} n²Δ={gap:.8f}")
for n in range(3,7):
    pairs=list(itertools.combinations(range(n),2))
    A=trans(n,1.,1.);target=float(second_root(n,1,1)[0]) if n>3 else 2.
    best=-math.inf; best_counts=set()
    for mask in range(1<<len(pairs)):
        rev=[p for k,p in enumerate(pairs) if mask>>k&1]
        c=cyclic_count(n,rev)
        if not c:continue
        B=A.copy()
        for i,j in rev:B[i,j]=B[i,j].conjugate();B[j,i]=B[j,i].conjugate()
        l=np.linalg.eigvalsh(B)[-1]
        if l>best+1e-9:best=l;best_counts={c}
        elif abs(l-best)<1e-9:best_counts.add(c)
    assert abs(best-target)<1e-8 and best_counts=={1}
    print(f"finite diagnostic n={n} best nontransitive={best:.9f} c3={best_counts}")
