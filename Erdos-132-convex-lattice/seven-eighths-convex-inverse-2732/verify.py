"""Rational diagnostics for exponent balances, frames, conic identities and finite controls.
No numerical test below is used in place of a uniform incidence or structure theorem.
"""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product

if not __debug__:
    raise RuntimeError("run without -O")

# (7)-(8), (10), (13), (18): exponents relative to m.
eps=F(1,210)
alpha,beta=F(10,21),F(19,21)+eps
r0,h,L=F(3,7),F(6,7),F(2,7)
assert (alpha,beta)==(F(100,210),F(191,210))
assert alpha/(1-beta)==F(100,19) and 1/(1-beta)==F(210,19)
assert r0>=F(62,153)
N=lambda r:max(2-3*r,1-r)
J=N(r0)+r0
assert (N(r0),J,N(h))==(F(5,7),F(8,7),F(1,7))
assert F(8,3)<3-L==2+L+r0==h+J+N(r0)==4-3*r0==F(19,7)
assert 1+J+2*N(h)==F(17,7)
assert 2+2*L<F(19,7)
assert F(5)-F(19,7)==F(16,7)
# (11)-(12), dyadic split points and final Cauchy.
for r in [F(i,7) for i in range(8)]:
    f=(1+2*r)/3
    assert 2+f-r==3+r-2*f==F(7,3)-r/3
    assert 2+r/2<=max(F(7,3),1+2*r)
    assert F(7,3)+F(4,3)*r<=max(F(10,3),2+2*r)
assert 1+F(10,3)/2==F(8,3)
# (19)-(23): endpoint powers relative to D or n.
u=F(7,8)
seed=3*u-2
assert u*(5-F(19,7))==2
assert u+seed==F(3,2)
assert 2*(u+seed-1)-u>0
H=2*u-1
assert H==F(3,4)
assert 2*u-F(1,2)-F(3,2)*H==F(1,8)>F(1,10)
assert 1-H>F(1,5)
assert F(3,10)+H==F(21,20)>1>2*F(3,10)
print("exponents: SZ, frames, two conic families, cap transfer, energy endpoint OK")

def add(x,y):
    return tuple(a+b for a,b in zip(x,y))

def sub(x,y):
    return tuple(a-b for a,b in zip(x,y))

def mul(s,x):
    return tuple(s*a for a in x)

def dot(x,y):
    return sum(a*b for a,b in zip(x,y))

def n2(x):
    return dot(x,x)

def turn(x):
    return (-x[1],x[0])

pt=[(F(a),F(b)) for a,b in product(range(-1,2),repeat=2)]
cc=0
for idx in range(-8,9):
    p=F(idx,3)
    c,d=(1-p*p)/(1+p*p),2*p/(1+p*p)
    for b,y in product(pt,repeat=2):
        w=add(add(mul(c,y),mul(d,turn(y))),b)
        assert sub(b,mul(p,turn(b)))==sub(sub(w,y),mul(p,turn(add(w,y))))
        cc+=1
print("Cayley line tests:",cc)

def tr(A):
    return tuple(zip(*A))

def mm(A,B):
    return tuple(tuple(dot(x,y) for y in tr(B)) for x in A)

def mv(A,x):
    return tuple(dot(r,x) for r in A)

def det3(A):
    (a,b,c),(d,e,f),(g,h,i)=A
    return a*(e*i-f*h)+b*(f*g-d*i)+c*(d*h-e*g)

def polar(A,B):
    return mm(mm(tr(B),A),B)

def aff(A,v):
    return tuple(r+(s,) for r,s in zip(A,v))+((0,0,1),)

def diag(a,b):
    return ((a,0),(0,b))

def hom(M,w,q):
    return tuple(r+(s,) for r,s in zip(M,w))+(w+(q,),)

def minus(A,B):
    return tuple(sub(row,col) for row,col in zip(A,B))

def quad(Q,x):
    y=x+(1,)
    return dot(y,mv(Q,y))

def distance_form(a):
    return hom(diag(1,1),mul(-1,a),n2(a))

# Positive, distinct singular values; both elliptic signs, hyperbolic,
# and parabolic cases. Translation and orthogonal frames are nontrivial.
cover=Counter()
samples=[F(1,2),F(3,4),F(1),F(4,3),F(2)]
R=((F(3,5),F(-4,5)),(F(4,5),F(3,5)))
t=(F(2),F(-3))
w=(F(2),F(1))
for i,j in combinations(samples,2):
    L=mm(R,diag(i,j))
    M=mm(R,diag(1/i,1/j))
    V=diag(1-i*i,1-j*j)
    J=minus(diag(1,1),mm(tr(M),M))
    ext=aff(L,t)
    Linv=tr(M)
    inv=aff(Linv,mul(-1,mv(Linv,t)))
    assert mm(inv,ext)==((1,0,0),(0,1,0),(0,0,1))
    for a in pt:
        g=mv(M,add(a,w))
        b=add(t,g)
        q=n2(a)-n2(g)
        Q=hom(V,w,q)
        Rloc=hom(J,mul(-1,mv(mm(tr(M),M),w)),-q-n2(mv(M,w)))
        assert quad(Rloc,a)==0
        assert minus(distance_form(a),Q)==polar(distance_form(b),ext)
        assert det3(minus(distance_form(a),Q))==0
        if det3(Q)==0:
            continue
        Qp=polar(Q,inv)
        assert det3(Q)==det3(Qp)*(i*j)**2
        Up=tuple(row[:2] for row in Qp[:2])
        v1,v2=1-i*i,1-j*j
        A,B=v1/i**2,v2/j**2
        assert polar(Up,R)==diag(A,B)
        assert A!=B
        if v1*v2:
            assert A/B==v1*j**2/(v2*i**2)
        else:
            v=v1+v2
            assert (A+B)**3*(i*j)**2==v**3/(1-v)**2
        Minv=tr(L)
        u=add(t,mv(M,w))
        Rtarget=polar(Rloc,aff(Minv,mul(-1,mv(Minv,u))))
        assert quad(Rtarget,b)==0
        Udual=tuple(row[:2] for row in Rtarget[:2])
        assert Udual==minus(mm(L,tr(L)),diag(1,1))
        for x in pt:
            y=add(mv(L,x),t)
            assert quad(Q,x)==quad(Qp,y)==n2(sub(x,a))-n2(sub(y,b))
        cover[(v1>0)-(v1<0),(v2>0)-(v2<0)]+=1
assert set(cover)=={(1,1),(1,0),(1,-1),(0,-1),(-1,-1)}
print("affine identities, normalized spectra (cubed), dual conics by signature:")
for tag in sorted(cover):
    print(tag,cover[tag])

def lag(j,k,T):
    return max(0,1-F(j+k,T))

for m in range(1,101):
    T=F(m,3)
    assert sum((r-1)*lag(1,r-1,T) for r in range(2,m+1)) <= T**2/6
print("two-dimensional lag weights: 100 tests OK")

# Same physical sites are pins AND anchors. The parabola is symmetric.
# Shifting its frame converts some symmetry matches to ordinary ones.
P=[(32*i,160-i*i) for i in range(-8,9)]
m=len(P)
R=range(m)
def d2(u,v):
    return sum((s-t)**2 for s,t in zip(u,v))
D=[[d2(p,q) for q in P] for p in P]
labels = {d for row in D for d in row if d}
for i,j,k in combinations(R,3):
    assert D[i][k]>max(D[i][j],D[j][k])
def sides(i):
    return [range(i),range(i+1,m)]
def inspect(origin):
    Q=[(F(x)-origin[0],F(y)-origin[1]) for x,y in P]
    radius=[x*x+y*y for x,y in Q]
    assert all(radius)
    def collinear(i,j):
        return Q[i][0]*Q[j][1]==Q[i][1]*Q[j][0]
    def tag(i,a):
        return sorted((radius[i],radius[a]))
    shells=Counter(radius)
    s=len(shells)
    A=B=E=L=C=0
    counts=Counter()
    W=F(0)
    T=F(17,2)
    for i,j in product(R,repeat=2):
        gaps=ends=0
        for I,J in product(sides(i),sides(j)):
            U=[]
            for a,b in product(I,J):
                if D[i][a]!=D[j][b]:
                    continue
                if tag(i,a)==tag(j,b):
                    if radius[i]==radius[j]:
                        A+=1
                    else:
                        B+=1
                    continue
                U.append((a,b))
                E+=1
            if not U:
                continue
            eps=1 if (U[0][0]<i)==(U[0][1]<j) else -1
            ends+=1
            cut=0
            for (a,b),(c,d) in zip(U,U[1:]):
                g,h=c-a,eps*(d-b)
                assert g>0 and h>0
                gaps+=g+h
                if collinear(a,c) or collinear(b,d):
                    cut+=1
                    continue
                counts[a,b,eps,g,h,radius[i],radius[j]]+=1
                W+=lag(g,h,T)
            assert cut<=4
            C+=cut
            ends+=cut
        assert gaps<=4*m and ends<=20
        L+=ends+F(gaps,T)
    assert (m*(m-1))**2<=(A+B+E)*len(labels)
    assert A+B<=4*m*sum(k*k for k in shells.values())
    assert max(counts.values(),default=0)<=4
    assert E<=L+W
    assert W<=F(4,3)*s*s*m*m*T*T
    assert E<=(20+4*m/T+F(4,3)*s*s*T*T)*m*m
    return (A,B,E,sum(counts.values()),C)

# Interior, exterior, boundary, and a supporting line with a tangent edge.
origins=[(0,0),(32,0),(0,126),(0,96),(-16,F(319,2)),
         (320,66),(96,157),(0,177)]
rows=[inspect(o) for o in origins]
assert all(sum(x)>0 for x in zip(*rows))
print("cap controls: preserved, exchanged, ordinary, transitions, cut losses")
for row in rows:
    print(*row)

def predicted(N,e):
    return N//2+e*(1-2*(N%6==0))

# Exhaust every dense subset in the indicated cyclic range.
tot=0
for N in range(7,17):
    for b in range(2*N//3+1,N+1):
        for A in combinations(range(N),b):
            chords=Counter(min(j-i,N-j+i) for i,j in combinations(A,2))
            assert len(chords)==N//2
            for e in [0,1]:
                hits=chords.copy()
                if e:
                    hits[N//6 if N%6==0 else -1]+=b
                assert sum(1<=r<=b+e for r in hits.values())==predicted(N,e)
                tot+=1
print("dense labeled regular-polygon subsets, with/without center:",tot)

for n in range(12,501):
    pairs=[(predicted(N,e),e,N) for e in [0,1]
           for N in range(n-e,(3*(n-e)+1)//2)]
    assert min(x[0] for x in pairs)==n//2-(n%6 in [0,1])
    below=[(e,N) for k,e,N in pairs if k<n//2]
    assert below==([(1,n-n%2)] if n%6 in [0,1] else [])
print("minimum and strict sub-half cases: n=12..500, all dense grid orders OK")
