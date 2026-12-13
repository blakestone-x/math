"""Enumerate motions from two matches, rather than prescribing rotation labels.
Finite checks only; no numerical constants for the asymptotic theorem inferred."""
from itertools import combinations,product
from collections import Counter,defaultdict
from math import gcd

def norm(v):return v[0]**2+v[1]**2
def sub(u,v):return u[0]-v[0],u[1]-v[1]
def dot(u,v):return u[0]*v[0]+u[1]*v[1]
def det(u,v):return u[0]*v[1]-v[0]*u[1]
def getrot(P,Q,X,Y):
    u=sub(Q,P);v=sub(Y,X)
    assert norm(u)==norm(v)>0
    D=norm(u); a,b=dot(u,v),det(u,v)
    g=gcd(gcd(a,b),D)
    D//=g; a//=g; b//=g
    return (a,b,D,D*X[0]-a*P[0]+b*P[1],D*X[1]-b*P[0]-a*P[1])

def check(S,d,T):
    n=len(S)
    assert all(det(sub(S[j],S[i]),sub(S[k],S[i]))<0 for i,j,k in combinations(range(n),3))
    assert len({sub(P,Q) for P,Q in product(S,S) if P!=Q})==n*(n-1)
    distances=defaultdict(list)
    for i,j in combinations(range(n),2):
        distances[norm(sub(S[j],S[i]))].extend([(i,j),(j,i)])
    M=defaultdict(set)
    for L in distances.values():
        for (i,j),(k,l) in product(L,L):
            g=getrot(S[i],S[j],S[k],S[l])
            M[g].update(((i,k),(j,l)))
            T['witness']+=1
    byrot=defaultdict(list)
    bounded={}
    for g,v in M.items():
        a,b,D,u,w=g
        u2={(i,j) for i,(x,y) in enumerate(S) for j,(z,t) in enumerate(S) if
            D*z==a*x-b*y+u and D*t==b*x+a*y+w}
        assert v==u2
        row=sorted(v)
        J=[j for i,j in row]
        assert sum(x>y for x,y in zip(J,J[1:]+J[:1]))==1
        Z=[(i,j) for i,j in row if 0<j-i<=d]
        if len(Z)>=2:
            byrot[g[:3]].append(set(i for i,j in Z))
            bounded[g]=dict(Z)
        T['motion']+=1
        T['triple']+=len(v)>=3
    for labels in byrot.values():
        for C,H in combinations(labels,2):
            assert len(C&H)<=1
            T['translate']+=1
    for (g,C),(h,H) in product(bounded.items(),repeat=2):
        z=sorted((H[i],C[i]) for i in C.keys()&H.keys())
        assert all(abs(i-j)<=d for i,j in z)
        if len(z)>=2:
            (i,k),(j,l)=z[:2]
            r=getrot(S[i],S[j],S[k],S[l])
            assert set(z)<=M[r]
            T['quotient']+=1

def circle(n):
    q=2048
    a,b,r=q*q-1,2*q,q*q+1
    x,y=1,0
    for k in range(n):
        yield y*r**(n-k-1),x*r**(n-k-1)
        x,y=a*x-b*y,b*x+a*y

T=Counter()
for k in (1,2,3):
    grid=[(x*(10**12+i%k),y*(10**12+i%k)) for i,(x,y) in enumerate(circle(15))]
    for skip in range(15):
        check(grid[:skip]+grid[skip+1:],6,T)
for j in range(4):
    check([(i,-(i**2+j*i**4)) for i in range(-7,8) if i!=j],5,T)
print(dict(T))
