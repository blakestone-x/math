"""Exact arithmetic and finite stress controls; standard library only."""
from fractions import Fraction as F
from collections import Counter
from itertools import combinations,product

n=10**7
x0=F(".666")
u0=x0*n
assert n*(F(2,3)-x0)>2 and u0==6660000
a=F(13,5)
T=120
R=2580
q=F(".013")/x0
assert 608/u0<F(".0001")
assert 8*24*F(".013")==F("2.496")
assert F("7.9999")*x0**2+F("4.496")*x0-3*F("2.496")*x0>0
assert F("7.9999")-2/x0>0
assert sum((8-j)**2 for j in range(1,8))==140
lower=x0*(F("7.9999")-2/x0)**2/140
assert lower>F(".1187")
assert R**2<u0 and a*R>8
b2=a/(a*a-2)
b4=a/(a*a-4)
A,C,G=map(F,(".0277",".0512",".0385"))
assert 2/u0+2*q*q<A*A
assert F(7,R)<2*A*C
assert q+2*T*T/(3*u0)+a*T/(4*R)<C
assert 8/u0+F(4,T)+(4*a*b4*b4+4*a*b2*b2*(1+b2*b2))/R<G
assert A+C+G==F(".1174")<F(".1187")
print("moments: lower >",F(".1187"),"upper <",A+C+G)
print("heavy constants:", b4, b2)
assert sum(max(0,T-j-k) for j in range(1,T) for k in range(1,T))*6<=T**3
assert 4*sum(max(0,T-2*j) for j in range(1,T))<=T**2

def arc_order(S,v,I):
    if not I:
        return []
    # All displacement vectors make angles <= pi/3 with one another.
    # Their oriented slopes relative to any one of them sort the fan.
    x,y=S[v]
    p,q=S[min(I)]
    p,q=p-x,q-y
    def sl(i):
        r,s=S[i]
        r,s=r-x,s-y
        assert r*p+s*q>0
        return F(p*s-q*r,r*p+s*q)
    return sorted(I,key=sl)

def fans(S):
    V=range(len(S))
    dist=[[sum((x-y)**2 for x,y in zip(p,q)) for q in S] for p in S]
    D,L=sorted({dist[i][j] for i,j in combinations(V,2)},reverse=True)[:2]
    top=[{j for j in V if dist[i][j]==D} for i in V]
    unit=[{j for j in V if dist[i][j]==L} for i in V]
    A={i for i in V if top[i]}
    B={i for i in V if unit[i]}-A
    U=A|B
    Z=(A if len(A)>=3 else set()) | (B if len(B)>=3 else set())
    H=max((len(g)for g in top+unit),default=0)
    assert sum(map(len,top))<=2*len(A)
    for v in V:
        inside=arc_order(S,v,top[v])[1:-1]
        assert all(top[i]=={v} and not (unit[i]&B) for i in inside)
    stats=[]
    for take in [min,max]:
        W={i:take(top[i] or unit[i]) for i in Z}
        f=Counter(W[i] for i in A&Z)
        g=Counter(W[i] for i in B&Z)
        a=sum(max(0,t-4) for t in f.values())
        b=sum(max(0,t-2) for t in g.values())
        IA=set()
        IB=set()
        for v in V:
            I=arc_order(S,v,{i for i in A&Z if W[i]==v})[2:-2]
            J=arc_order(S,v,{i for i in B&Z if W[i]==v})[1:-1]
            assert all(not unit[i] for i in I)
            assert all(unit[i]=={v} for i in J)
            IA.update(I)
            IB.update(J)
            assert sum(g[t] for t in top[v])<=min(2*H,4+sum(max(0,g[t]-2) for t in top[v]))
            assert sum(f[t] for t in top[v])<=9+sum(max(0,f[t]-4) for t in top[v])
        assert (a,b)==(len(IA),len(IB))
        assert sum(map(len,unit))<=3*len(U)-3*a-b
        unusable=sum(i==j or dist[i][j]>=L or
             (W[i] in top[W[j]] and (i in B or j in B)) or
             (i in B and j in top[W[i]]) or
             (j in B and i in top[W[j]]) for i,j in product(Z,repeat=2))
        assert unusable<=36*len(Z)+4*H*(a+b)
        stats.append((a,b))
    return stats

def arc_point(radius,i):
    z=F(i,100)
    return radius*(1-z*z)/(1+z*z),radius*(2*z)/(1+z*z)

special=[(0,0)]+[arc_point(5,i) for i in range(-3,4)]+[arc_point(4,i) for i in range(-2,3)]
assert fans(special)==[(3,3)]*2
grid=list(product(range(3),repeat=2))
total=0
for k in range(5,len(grid)+1):
    for S in combinations(grid,k):
        total+=len(fans(S))
print("fan assignments: grid",total,"plus two concentric controls with (3,3) refunds")

# Arbitrary incidences with at most four shared bisectors per center pair.
def check_center_lists(rows,h):
    N=len(h)
    J=sum(h)
    u=len(rows)
    assert all(sum(i in d and j in d for d in rows)<=4 for i,j in combinations(range(N),2))
    weight=lambda d:sum(h[c] for c in d)-max((h[c] for c in d),default=0)
    D=sum(map(len,rows));B=sum(map(weight,rows))
    assert D<=u+2*N*(N-1)
    assert B<=4*sum(min(h[i],h[j]) for i,j in combinations(range(N),2))<=2*N*J
    assert B*(u+D)<=4*N*J*(u+N*N)

N=4
boards=0
for h in [(2,2,2,2),(1,5,3,7),(100,2,1,1)]:
    L=[set(j for j in range(N) if b>>j&1) for b in range(1<<N)]
    for rows in combinations(L,4):
        check_center_lists(rows,h)
        boards+=1
    check_center_lists([set(e) for e in combinations(range(N),2)]*4,h)
    boards+=1
    check_center_lists([set(range(N))]*4,h)
    boards+=1
print("weighted secondary-bisector controls:",boards)
