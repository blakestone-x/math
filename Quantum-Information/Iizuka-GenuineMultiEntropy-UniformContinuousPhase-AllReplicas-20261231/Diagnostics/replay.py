"""Exact finite replica polynomial enumeration and formal log checks.
Ket labels 0, single excitations 1..q, full q+1. Every ket assignment
determines all bra bits via the replica edge rule. Counts are integers.
"""
from itertools import product
from collections import Counter,defaultdict
from fractions import Fraction
import numpy as np

def polynomial(q,n):
    coords=list(product(range(n),repeat=q-1));R=len(coords)
    lookup={x:i for i,x in enumerate(coords)}
    shift=np.empty((q,R),dtype=int)
    for j in range(q):
        for i,r in enumerate(coords):
            v=list(r)
            if j<q-1:v[j]=(v[j]+1)%n
            shift[j,i]=lookup[tuple(v)]
    alphabet=q+2; total=alphabet**R
    powers=alphabet**np.arange(R,dtype=np.int64)
    labels=np.array([0]+[1<<j for j in range(q)]+[(1<<q)-1],dtype=np.uint16)
    valid=np.zeros(1<<q,dtype=bool);valid[labels]=True
    counts=Counter()
    for start in range(0,total,40000):
        ids=np.arange(start,min(start+40000,total),dtype=np.int64)
        a=((ids[:,None]//powers[None,:])%alphabet)
        kb=labels[a];bra=np.zeros_like(kb)
        for j in range(q):bra|=(kb[:,shift[j]]>>j&1)<<j
        good=np.all(valid[bra],axis=1);ka=kb[good];bb=bra[good]
        v=(ka!=0).sum(axis=1)+(bb!=0).sum(axis=1)
        b=(ka==(1<<q)-1).sum(axis=1)-(bb==(1<<q)-1).sum(axis=1)
        codes=v*(2*R+1)+b+R
        cs=np.bincount(codes,minlength=(2*R+1)**2)
        for c in np.flatnonzero(cs):counts[(int(c//(2*R+1)),int(c%(2*R+1)-R))]+=int(cs[c])
    assert all(counts[(m,k)]==counts[(m,-k)] for m,k in counts)
    return R,counts

def logpoly(P,dmax):
    # formal log(1+U) exact in Q[t,z,z^-1], truncate by t degree
    U={k:Fraction(v) for k,v in P.items() if k!=(0,0) and k[0]<=dmax}
    cur={(0,0):Fraction(1)};L=defaultdict(Fraction)
    for j in range(1,dmax//2+1):
        nxt=defaultdict(Fraction)
        for (m,k),v in cur.items():
            for (n,h),w in U.items():
                if m+n<=dmax:nxt[(m+n,k+h)]+=v*w
        cur=nxt
        for k,v in cur.items():L[k]+=v*((-1)**(j+1))/j
    return {k:v for k,v in L.items() if v}

for q,n in [(3,2),(3,3),(4,2)]:
    R,P=polynomial(q,n)
    L=logpoly(P,q+3)
    phase={k:v for k,v in L.items() if k[1]}
    assert phase[(q+1,1)]==phase[(q+1,-1)]==R
    assert not any(m<=q+2 and m!=q+1 and k for m,k in phase)
    assert phase[(q+3,1)]==phase[(q+3,-1)]==-R*q*q
    print('q,n,R',q,n,R,'admissible assignments',sum(P.values()),'leading phase log coefficients',phase)
    if (q,n)==(4,2):
        odd=[(m,2*sum(v for (j,k),v in P.items() if j==m and k%2)) for m in range(17)]
        assert [(m,v) for m,v in odd if v]==[(5,32),(7,512),(9,2688),(11,5376),(13,3392)]
        print('Source Eq (11) exact sign-difference coefficients match')
    for t in (.05,.15):
        for u in np.linspace(-1,1,201):
            z=np.exp(1j*np.arccos(u))
            val=sum(v*t**m*z**k for (m,k),v in P.items())
            assert abs(val.imag)<1e-8 and val.real>0
        print(f't={t:g}: grid positivity illustrative (not the uniform theorem)')
print('All exact polynomial diagnostics passed')
