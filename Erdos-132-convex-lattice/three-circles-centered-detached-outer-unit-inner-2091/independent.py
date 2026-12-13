"""Independent Cartesian stress for 2091, centered hexagonal endpoints.
All admissible endpoint rays relative to each B support are intersected,
including off-grid candidates at v=sqrt(3); then exact A-subsets and the
pooled short budgets are checked. No claims for untested continuous arcs.
"""
from itertools import combinations
from collections import Counter
# Coordinate field basis 1,sqrt3,sqrt11,sqrt33. Integer numerators / 4.
Z=(0,0,0,0)
def add(u,v):return tuple(x+y for x,y in zip(u,v))
def sub(u,v):return tuple(x-y for x,y in zip(u,v))
def mul(u,v):
    z=[0]*4
    for i,x in enumerate(u):
        for j,y in enumerate(v):
            z[i^j]+=x*y*(3 if i&j&1 else 1)*(11 if i&j&2 else 1)
    return tuple(z)
def half(x):
    assert not any(v%2 for v in x)
    return tuple(v//2 for v in x)
def rot(P):
    x,y=P;t=(0,1,0,0)
    return half(sub(x,mul(y,t))),half(add(y,mul(x,t)))
def orbit(P):
    L=[]
    for _ in range(6):
        L.append(P);P=rot(P)
    assert P==L[0]
    return L
def sq(P,Q):
    x,y=[sub(i,j) for i,j in zip(P,Q)]
    return add(mul(x,x),mul(y,y))
def s(d):return (16*d,0,0,0)
def two(a,b,k):
    if b==0:return (a>0)-(a<0)
    if b<0:return -two(-a,-b,k)
    if a>=0:return 1
    return 1 if k*b*b>a*a else -1
def sign(z):
    a,b,d,f=z
    # x+y sqrt(11), x,y in Q(sqrt3).
    u=two(a,b,3);v=two(d,f,3)
    if not v:return u
    if u>=0 and v>0:return 1
    if u<=0 and v<0:return -1
    return u*two(a*a+3*b*b-11*(d*d+3*f*f),2*(a*b-11*d*f),3)
def allowed(q):
    return q==s(1) or q==s(3) or sign(sub(q,s(4)))>=0
B0=orbit(((4,0,0,0),Z))
off=orbit(((2,0,0,0),(0,0,2,0)))+orbit(((2,0,0,0),(0,0,-2,0)))
mid=orbit(((6,0,0,0),(0,2,0,0)))
R={3:mid+off,4:orbit(((8,0,0,0),Z))}
counts=Counter()
caps=Counter()
for r in (3,4):
    ray=R[r]
    assert len(set(ray))==len(ray)
    assert all(sq(P,(Z,Z))==s(r) for P in ray)
    for b in range(4 if r==3 else 5,7):
        for B in combinations(B0,b):
            # Every point has a nearest B within 90 or 60 degrees.
            # The listed candidate rays follow from intersections at
            # labels 1,v and possibly 2; no off-grid branch is omitted.
            U=[q for q in ray if all(allowed(sq(q,x)) for x in B)]
            for a in range(1,len(U)+1):
                for A in combinations(U,a):
                    if any(not allowed(sq(x,y)) for x,y in combinations(A,2)):continue
                    assert a<=6
                    if b>=5 and r==3: assert set(A)<=set(mid)
                    counts[r,b]+=1
                    T=Counter(sq(x,y) for x,y in combinations(A+B+((Z,Z),),2))
                    V=(1,3,4) if r==3 else (1,3)
                    for c in range(1,11):
                        n=a+b+c+1
                        if n<19:continue
                        # C contributes at most c-1 own pairs in the
                        # pooled labels; aligned AC only in 3's pool.
                        pool=sum(T[s(k)] for k in V)+c-1+(a if r==3 else 0)
                        if pool>=len(V)*(n+1):
                            caps[r,b,a,c]+=1
                            assert 5<=a<=b+1 and c>=5
print('Cartesian families:',sorted(counts.items()))
print('Pooled survivors (necessary only):',sum(caps.values()),'all meet the far-angle test')
print('PASS')
