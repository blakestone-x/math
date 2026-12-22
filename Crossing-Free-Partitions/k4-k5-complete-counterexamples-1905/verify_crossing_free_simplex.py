"""Exact verification of all blocked moves for k=4,5 (or supplied k >=4).
Uses integer vertices and Fraction witnesses, independent of numerical geometry.
"""
from fractions import Fraction as F
from itertools import combinations
import sys

def check(k):
    assert k>=4
    E=list(combinations(range(k),2))
    D=(k-1)*(k-2)//2
    I={e:a for a,e in enumerate(E)}
    def get(x,a,b):
        assert a!=b
        return x[I[(a,b)]] if a<b else -x[I[(b,a)]]
    def put(x,a,b,v):
        assert a!=b
        if a<b:x[I[(a,b)]]=v
        else:x[I[(b,a)]]=-v
    free={}
    orient={}
    classes=[]
    for i in range(k):
        others=[j for j in range(k) if j!=i]
        free[i]=list(combinations(others,2))
        cyc={(others[j],others[(j+1)%len(others)]) for j in range(len(others))}
        sign=[-1 if (b,a) in cyc else 1 for a,b in free[i]]
        orient[i]=sign
        # the spanning directed cycle guarantees indegree/outdegree >=1
        assert all(any((j,h) in cyc for h in others if h!=j)
                   and any((h,j) in cyc for h in others if h!=j) for j in others)
        verts=[]
        for v in range(D+1):
            z=[100*D]*D if v==0 else [-(100*D+50)+(50*D if h==v-1 else 0) for h in range(D)]
            x=[0]*len(E)
            for j in others:put(x,i,j,1)
            for (a,b),sg,u in zip(free[i],sign,z):put(x,a,b,sg*u)
            assert all(abs(get(x,a,b))>=50*D+50 for a,b in free[i])
            verts.append(tuple(F(u) for u in x))
        classes.append(verts)
    flat=[p for c in classes for p in c]
    assert len(set(flat))==k*(D+1)
    def bary(i,p):
        assert all(get(p,i,j)==1 for j in range(k) if i!=j)
        z=[sg*get(p,a,b) for (a,b),sg in zip(free[i],orient[i])]
        mean=sum(z)/D
        alpha=mean/(100*D)
        l=[(1+alpha)/2]+[(1-alpha)/(2*D)+(u-mean)/(50*D) for u in z]
        assert sum(l)==1
        assert all(u>0 for u in l)
        assert all(sum(l[h]*classes[i][h][j] for h in range(D+1))==p[j] for j in range(len(E)))
        return l
    moves=0
    max_abs=F(0)
    min_bary=F(1)
    for i,P in enumerate(classes):
        # fixed opposite coordinates certify separation between classes
        assert all(get(p,i,j)==1 and get(q,i,j)==-1
                   for j,Q in enumerate(classes) if j!=i for p in P for q in Q)
        for p in P:
            for j in range(k):
                if j==i:continue
                m=next(h for h in range(k) if h not in (i,j) and get(p,j,h)<0)
                s=-get(p,j,m); t=F(2)/(s+1)
                assert 0<t<1
                q=[F(0)]*len(E)
                for v in range(k):
                    if v!=j:put(q,j,v,F(1))
                for v in range(k):
                    if v not in (m,j):
                        put(q,m,v,(1-t*get(p,m,v))/(1-t))
                r=tuple(t*u+(1-t)*v for u,v in zip(p,q))
                assert all(get(r,m,h)==1 for h in range(k) if h!=m)
                for idx,point in ((j,q),(m,r)):
                    max_abs=max(max_abs,max(abs(get(point,a,b)) for a,b in free[idx]))
                    assert all(abs(get(point,a,b))<10 for a,b in free[idx])
                    min_bary=min(min_bary,min(bary(idx,point)))
                # r is in conv(P_j union{p}) and in C_m, m distinct i,j
                assert m not in (i,j)
                moves+=1
    assert moves==k*(D+1)*(k-1)
    # A hook partition with k-1 extreme singleton vertices is a different vertex.
    coord_bound=max(abs(int(v)) for p in flat for v in p)
    base=2*coord_bound+2
    def linear(p):return sum(int(x)*base**j for j,x in enumerate(p))
    assert len({linear(p) for p in flat})==len(flat)
    print(f"k={k}, dimension={len(E)}, points={len(flat)}, all blocked moves={moves}, max_free_witness_coordinate={max_abs}, min_barycentric={min_bary}")
for k in map(int,sys.argv[1:] or ['4','5']):check(k)
