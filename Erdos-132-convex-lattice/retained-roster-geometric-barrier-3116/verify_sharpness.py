"""Exact sharpness examples for the projective fan threshold. No numerical packages."""
from fractions import Fraction as Q
from math import isqrt

if not __debug__:
    raise RuntimeError("Assertions are required.")

D = Q(11,10)
A = (D/2, Q(0))
one = (Q(1), Q(0))
i = (Q(0), Q(1))

def add(*args):
    return tuple(map(sum, zip(*args)))
def smul(a,v):
    return (a*v[0],a*v[1])
def neg(v):
    return smul(-1,v)
def sub(v,w):
    return add(v,neg(w))
def mul(z,w):
    x,y = z
    a,b = w
    return (x*a-y*b,x*b+y*a)
def normsq(z):
    return z[0]**2+z[1]**2
def rot(t):
    return ((1-t*t)/(1+t*t), 2*t/(1+t*t))

z = rot(Q(2,13))
w = rot(Q(-2,13))
u = rot(Q(1,100))
g = rot(Q(29,50))
assert z == (Q(165,173), Q(52,173))
assert all(normsq(v)==1 for v in (z,w,u,g))

P9 = [(Q(0),Q(0))]
e = smul(D,one)
for j in range(8):
    P9.append(add(P9[-1], smul((-1)**j,e)))
    e = mul(e,rot(Q(3,20) if j%2==0 else Q(7,40)))

P6 = [add(neg(A),smul(D,sub(w,mul(w,w)))),add(neg(A),smul(D,w)),
      neg(A),A,sub(A,smul(D,z)),add(A,smul(D,sub(mul(z,z),z)))]
S,T = smul(Q(51,100),i),smul(Q(-59,100),i)
P3 = [T,S,add(S,mul(u,sub(T,S)))]

P4 = [sub(v,smul(Q(3,20),i)) for v in (sub(A,smul(D,w)),A,neg(A),add(neg(A),smul(D,z)))]
Q4 = [mul(i,v) for v in P4]

stars = []
for v in (one,g,(-g[0],g[1])):
    B = smul(D/2,v)
    stars.append([neg(B),B,sub(B,mul(u,smul(D,v)))])

def fixed(v):
    return tuple((x,x) for x in v)

def fan(L,U,R):
    M = smul(Q(1,2),add(L,R))
    s = normsq(sub(L,R))
    assert 0 < s < 1
    t2 = (4-s)/(4*D*D-s)
    k = 10**8
    a = isqrt((k*k*t2.numerator)//t2.denominator)
    lo,hi = Q(a,k),Q(a+1,k)
    assert 0 < lo and lo*lo <= t2 < hi*hi and hi < 1
    return tuple(tuple(sorted((m+lo*v,m+hi*v))) for m,v in zip(M,sub(U,M)))

def sqbounds(B,C):
    x,y=Q(0),Q(0)
    for (a,b),(c,d) in zip(B,C):
        p,q=a-d,b-c
        x+=0 if p<=0<=q else min(p*p,q*q)
        y+=max(p*p,q*q)
    return x,y

def run(paths):
    boxes = []
    diameters,units,pivots=set(),set(),set()
    for p in paths:
        j=len(boxes)
        boxes.extend(map(fixed,p))
        for k in range(len(p)-1):
            diameters.add((j+k,j+k+1))
        for k in range(1,len(p)-1):
            y = len(boxes)
            boxes.append(fan(p[k-1],p[k],p[k+1]))
            units.update(((j+k-1,y),(j+k+1,y)))
            pivots.add((j+k,y))
    center = smul(Q(1,sum(map(len,paths))),add(*(v for p in paths for v in p)))
    upper=Q(0)
    for j,B in enumerate(boxes):
        assert sqbounds(B,fixed(center))[1] < Q(81,100)
        for k,C in enumerate(boxes[:j]):
            a,b=sqbounds(B,C)
            assert a>0
            if (k,j) in diameters:
                assert a==b==D*D
            elif (k,j) in units:
                assert a<=1<=b # exact equality is by construction
            else:
                assert b<1,(k,j,a,b)
                upper=max(upper,b)
                if (k,j) in pivots:
                    assert Q(1,100)<a
    print('+'.join(str(len(p)) for p in paths),
          'sites',len(boxes),'diameters',len(diameters),'units',len(units),
          'other squared distances <',1+(1000000*upper)//1,'millionths')
for ps in ([P9],[P6,P3],[P4,Q4],stars):
    run(ps)
