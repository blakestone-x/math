"""Independent finite checks for the sparse peak law. Run with Python 3.10+."""
from fractions import Fraction as F
from itertools import product
from math import prod
from finite import mm, transpose as tr, matrix, solve, identity, cyclic

def mv(A,x):
    return [sum(a*b for a,b in zip(r,x) if a and b) for r in A]

def scale(A,c):
    return [[x*c for x in r] for r in A]

def coin(d,plus):
    a,b=(1+d,F(1)) if plus else (F(1),1+d)
    return [[a if i==j else b if (i+1)%3==j else F(0)
             for j in range(3)] for i in range(3)]

def local(d):
    P,V=coin(d,True),coin(d,False)
    c=2+d
    R=[solve(tr(P),row) for row in V]
    assert mm(R,P)==V and mm(R,tr(R))==identity(3) and mv(R,[1]*3)==[1]*3
    s=[1,0,-1]
    lam=(1+d+d*d)/(c*c)
    resistance=5+1/c
    b=1/(1+c*resistance*(1-lam))
    inc=[5/c,6,7,4]
    assert [c*inc[0]-inc[3],inc[1]-c*inc[0],inc[2]-inc[1],2*inc[3]-inc[2]]==[1]*4
    for A,score in ((P,(1+d)/c),(V,1/c)):
        T=scale(A,1/c)
        t=mv(T,s)
        assert max(t)==score and mv(tr(T),t)==[lam*x for x in s]
        for r in range(6):
            assert mv(tr(T),[x*lam**r for x in t])==[lam**(r+1)*x for x in s]
        # Check all harmonic equations for the position-aware score
        # from before its first crossing through ten subsequent levels.
        a=[b]
        for h in range(10):
            for x in [1,1,F(1,2),1/(2*c)]:
                a.append(a[-1]+(1-b)*x/(resistance*2**h))
            assert a[-1]==1-(1-b)/2**(h+1)
        assert a[1]-a[0]==c*b*(1-lam)
        forward=[1,1,2,c]
        back=[c,1,1,1]
        for j in range(1,len(a)-1):
            assert forward[j%4]*(a[j+1]-a[j])==back[j%4]*(a[j]-a[j-1])
    return R

def loads(tree):
    z,*children=tree
    assert z+len(children)<=2 and (children or z)
    records=[loads(k) for k in children]
    conductance=F(z)+sum(x[1] for x in records)
    supply=F(1)+sum(x[2] for x in records)
    return (1+sum(x[0] for x in records),conductance/(1+conductance),supply/(1+conductance))

def padding():
    a=(1,)
    t8=(0,(0,a),(1,(0,(0,a,a))))
    t9=(0,(0,(1,(1,a))),(0,a,(1,a)))
    for n,t in [(8,t8),(9,t9)]: assert loads(t)==(n,F(19,40),F(63,40))
    r,s=F(0),F(0)
    for j in range(1,55):
        w=F(19,40)+r
        r,s=w/(1+w),(F(103,40)+s)/(1+w)
        assert 0<=r<=1 and 0<=s<=F(103,19)
        if j>=9: assert 10*j>=9*(j+1)

def model(d,plus):
    # Two successive letters. Zero-based symbols. All final grounding
    # weights are deterministic, rational and common to both devices.
    P=coin(d,plus)
    ids={}
    ground=[]
    layers=[]
    def new(label,number_written,g=0):
        assert label not in ids
        ids[label]=len(ground)
        ground.append(F(g))
        layers.append(number_written)
    def link(x,y,w):
        a,b=sorted([ids[x],ids[y]])
        assert a<b and (a,b) not in edges
        edges[a,b]=F(w)
    edges={}
    words=list(product(range(3),repeat=2))
    for v in words:new(('A',0,0,v),0)
    for i in (1,2):
        for t in range(1<<(i-1)):
            for v in words:
                for part in 'BDC':new((part,i,t,v),i)
                # Single private satellite in two selected families.
                if v[i-1]==0:
                    new(('leaf',i,t,v),i)
                    link(('leaf',i,t,v),('D',i,t,v),1+d*F(i,3))
                link(('B',i,t,v),('D',i,t,v),1)
                link(('D',i,t,v),('C',i,t,v),1)
                for bit in (0,1):
                    u=2*t+bit
                    j=9*u+3*v[0]+v[1]
                    g=0 if i<2 else 1+d*F((17*j+5)%37,37)
                    new(('A',i,u,v),i,g)
                    link(('C',i,t,v),('A',i,u,v),1)
            for v in words:
                for j,w in enumerate(P[v[i-1]]):
                    if w:
                        dest=v[:i-1]+(j,)+v[i:]
                        link(('A',i-1,t,v),('B',i,t,dest),w)
    n=len(ground)
    L=matrix(n)
    deg=[int(g>0) for g in ground]
    for i,x in enumerate(ground):L[i][i]=x
    for (i,j),w in edges.items():
        deg[i]+=1; deg[j]+=1
        L[i][j]=L[j][i]=-w
        L[i][i]+=w; L[j][j]+=w
    assert max(deg)==3 and all(1<=w<=1+d for w in [*edges.values(),*filter(bool,ground)])
    seen={0}
    while True:
        larger=seen|{j for i,j in edges if i in seen}|{i for i,j in edges if j in seen}
        if larger==seen:break
        seen=larger
    assert len(seen)==n
    return L,ground,ids,layers

def two(d):
    R=local(d)
    L,b,ids,layers=model(d,True)
    M,b2,ids2,layers2=model(d,False)
    n=len(L)
    assert n==153 and (b,ids,layers)==(b2,ids2,layers2)
    assert all(bool(x)==bool(y) for r,s in zip(L,M) for x,y in zip(r,s))
    Q=matrix(n)
    for (part,i,t,v),x in ids.items():
        k=layers[x]
        for word in product(range(3),repeat=2-k):
            y=ids[part,i,t,v[:k]+word]
            Q[x][y]=prod(R[a][z] for a,z in zip(v[k:],word))
    assert mm(Q,tr(Q))==identity(n) and mv(Q,b)==b and mv(Q,[1]*n)==[1]*n
    assert mm(Q,L)==mm(M,Q)
    # Solve and compare via exact rational arithmetic.
    h=solve(L,[1]*n)
    u=mv(Q,h)
    assert mv(M,u)==[1]*n
    dets=[cyclic(A,1000003) for A in (L,M)]
    assert all(dets)
    assert max(h)!=max(u)
    print(n,'sites, contrast',d,'cyclic residues',dets,
          'peak plus %.10f, minus %.10f, plus/minus %.10f'%
          (float(max(h)),float(max(u)),float(max(h)/max(u))))

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without optimization')
    padding()
    print('8/9-site loads, branch degrees and all 54 path recurrences passed.')
    for i in range(1,101):local(F(i,100))
    print('Letter conjugacy, drift and harmonic score equations passed at 100 contrasts.')
    two(F(1))
    two(F(1,100))

