from fractions import Fraction as F
from itertools import product

U=(1,7,11,13)
def factor(p,e): return F(p)**e
C=[]
for u,i,j,l in product(U,range(-3,5),range(-2,4),range(-1,3)):
    d,e,f = factor(2,i),factor(3,j),factor(5,l)
    P=u*d*e*f
    S,R,Q=u*d*e,u*d*f,u*e*f
    if P>=1 and S<6 and R<10 and Q<15:
        C.append((P,S,R,Q,u,i,j,l))
C.sort(reverse=True)
assert len(C)==33
def cuts(index,top):
    return sorted({F(1),F(top)} | {c[index] for c in C if 1<c[index]<top})
X,Y,Z=cuts(1,6),cuts(2,10),cuts(3,15)
cells=0
max_squared=F(0)
critical=[]
for a,b,c in product(range(len(X)-1),range(len(Y)-1),range(len(Z)-1)):
    lo=(X[a],Y[b],Z[c]); hi=(X[a+1],Y[b+1],Z[c+1])
    q=next((c for c in C if all(c[i+1]<=lo[i] for i in range(3))),None)
    assert q is not None
    val=hi[0]*hi[1]*hi[2]/q[0]**2
    assert val<=33
    if val>max_squared:
        max_squared=val; critical=[]
    if val==max_squared: critical.append((lo,hi,q))
    cells+=1
assert cells==7920 and max_squared==33
print("candidates",len(C),"cells",cells,"maximum squared loss",max_squared)
print("critical cells",len(critical))
print("floor-offset candidates (u,i,j,l)")
print([c[4:] for c in C])

def floor_exp(p,k):
    # Largest e>=0 satisfying p^(2e+2k)<=30^k.
    # 30/p^2>1 and < p^4 for p=2,3,5; upper e=2k+1.
    l,h=0,2*k+1
    T=30**k
    while l+1<h:
        m=(l+h)//2
        if p**(2*m+2*k)<=T:l=m
        else:h=m
    assert p**(2*l+2*k)<=T<p**(2*(l+1)+2*k)
    return l
def valid(a,b,c,u,k):
    return u*3**b*5**c<2**k and u*2**a*5**c<3**k and u*2**a*3**b<5**k

def exact(k):
    floors=[floor_exp(p,k) for p in (2,3,5)]
    best=None
    for _,_,_,_,u,i,j,l in C:
        a,b,c=(floors[0]+i,floors[1]+j,floors[2]+l)
        if min(a,b,c)<0 or not valid(a,b,c,u,k):continue
        m=2**a*3**b*5**c*u
        if best is None or m>best[0]:best=(m,a,b,c,u)
    assert best is not None
    assert 33*best[0]**2>30**k
    return best

def brute(k):
    best=0
    for u in U:
        a=0
        while 2**a*u < 3**k and 2**a*u < 5**k:
            b=0
            while 3**b*u <2**k and 2**a*3**b*u<5**k:
                c=0
                while u*3**b*5**c<2**k and u*2**a*5**c<3**k:
                    best=max(best,u*2**a*3**b*5**c)
                    c+=1
                b+=1
            a+=1
    return best
for k in range(1,51):
    v=exact(k)
    assert v[0]==brute(k)
    if k<18: print("small",k,v)
print("49+1 direct brute comparisons PASS")
for k,expect in [(137,(198,74,7,7)),(597,(866,326,33,11)),(31426,(45675,17219,1780,1))]:
    v=exact(k)
    assert v[1:]==expect
    print("source selected factorization",k,v[1:])
print("PASS")
