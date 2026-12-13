"""Exact supplementary checks for the singleton lifting audit."""
from collections import defaultdict
from fractions import Fraction as F
from itertools import product
from math import gcd, isqrt

def add(x,y):
    return tuple(a+b for a,b in zip(x,y))

def minus(x,y):
    return tuple(a-b for a,b in zip(x,y))

def neg(x):
    return tuple(-a for a in x)

def dot(x,y):
    return sum(i*j for i,j in zip(x,y))

def sq(x):
    return dot(x,x)

def arcs():
    limit=40
    S=defaultdict(set)
    for v in product(range(-limit,limit+1),repeat=2):
        if 0<sq(v)<=limit**2:
            S[sq(v)].add(v)
    pairs=both=0
    for r,V in list(S.items()):
        for v,w in product(V,repeat=2):
            if v[0]*w[1]==v[1]*w[0]:
                continue
            g=gcd(*v)
            a=(-v[1]//g,v[0]//g)
            for k in range(1,isqrt((limit**2-r)//sq(a))+1):
                b=tuple(k*z for z in a)
                U=S[r+sq(b)]
                p,q=add(v,b),minus(v,b)
                assert p in U and q in U
                pairs+=1
                chord=[z for z in U if minus(add(v,w),z) in U]
                if not chord:
                    continue
                both+=1
                assert len(chord)==2
                inside=[z for z in chord if dot(z,v)>r]
                assert inside
                for z in inside:
                    assert sq(add(p,z))>4*r and sq(add(q,z))>4*r
    print('planar chord tests (first / both available)',pairs,both)

# A Gaussian-rational Laurent polynomial in four torus variables maps
# an integer frequency to (real,imaginary). Zero coefficients are omitted.
zero=(0,0,0,0)
O={}
one={zero:(F(1),F(0))}
def mon(x):
    return {x:(F(1),F(0))}
def accum(d,k,x,y):
    a,b=d.get(k,(0,0))
    if a+x or b+y:
        d[k]=(a+x,b+y)
    else:
        d.pop(k,None)
def total(*terms):
    d={}
    for f in terms:
        for k,(x,y) in f.items():
            accum(d,k,x,y)
    return d
def mul(f,g):
    d={}
    for u,(a,b) in f.items():
        for v,(c,z) in g.items():
            accum(d,add(u,v),a*c-b*z,a*z+b*c)
    return d
def star(f):
    return {neg(u):(a,-b) for u,(a,b) in f.items()}
def scaled(f,t):
    return {u:(t*a,t*b) for u,(a,b) in f.items() if t}
def I(f):
    return {u:(-b,a) for u,(a,b) in f.items()}
def cos(x):
    return scaled(total(mon(x),mon(neg(x))),F(1,2))
def sin(x):
    return I(scaled(total(mon(x),scaled(mon(neg(x)),-1)),F(-1,2)))
def real(f):
    return scaled(total(f,star(f)),F(1,2))
def inner(a,b):
    return real(total(*(mul(star(x),y) for x,y in zip(a,b))))

def orthonormal(rows):
    for i,a in enumerate(rows):
        for j,b in enumerate(rows):
            assert inner(a,b)==(one if i==j else O)
def frame(rows):
    orthonormal(rows)
    for m,a in enumerate(rows,1):
        assert {sq(k) for f in a for k in f}=={m}
def move(q,before,after):
    scalars=[inner(q,u) for u in before]
    front=tuple(total(*(mul(c,a[i]) for c,a in zip(scalars,after))) for i in range(2))
    return front+q[2:]

def examples():
    x,y,z,w=[tuple(int(i==j) for i in range(4)) for j in range(4)]
    xy=add(x,y)
    P=(mon(x),O,O,O,O)
    A=(mul(I(mon(x)),cos(y)),mul(mon(z),sin(y)),O,O,O)
    B=(mul(I(mon(x)),scaled(sin(y),-1)),mul(mon(z),cos(y)),O,O,O)
    C=(O,I(mon(z)),O,O,O)
    before=(P,A,B,C)
    after=((mon(z),O,O,O,O),(O,mon(add(z,y)),O,O,O),
           (O,I(mon(add(z,y))),O,O,O),(I(mon(z)),O,O,O,O))
    unchanged=(O,O,O,O,mon(add(x,x)))
    orthonormal(before)
    orthonormal(after)
    for a,b in [(F(0),F(1)),(F(3,5),F(4,5))]:
        f=scaled(cos(w),a)
        R=scaled(cos(xy),b)
        K=(mul(mon(xy),scaled(sin(w),a)),mul(mon(z),scaled(sin(xy),b)),O)
        third=(mul(f,B[0]),total(mul(f,B[1]),mul(R,C[1])))+K
        original=(P,A,third,unchanged)
        frame(original)
        transformed=tuple(move(q,before,after) for q in original)
        frame(transformed)
        expected=(mul(I(mon(z)),R),mul(I(mon(add(z,y))),f))+K
        assert transformed==(after[0],after[1],expected,unchanged)
        print('moving-basis test',str(a),str(b),'on shells 1,2,3,4 passed')

def application():
    T={32,33,441,2466,2467}
    remaining=[]
    for subset in product((0,1),repeat=5):
        S={t for t,b in zip(sorted(T),subset) if b}
        if len(S)>2:      # 2335
            continue
        if len(S)==2:
            if 32 not in S:   # 2340
                continue
            if 441 in S or 2466 in S: # 2345
                continue
            if 33 in S or 2467 in S:  # 2350, 2353
                continue
        remaining.append(S)
    assert len(remaining)==6 and all(len(S)<=1 for S in remaining)
    print('support patterns not excluded by cited implications',len(remaining))

if __name__=='__main__':
    arcs()
    examples()
    application()
