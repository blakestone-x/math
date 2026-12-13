"""Independent exact physical-profile and marked-cycle verification for six cells.

Run: python3 -IB audit.py path/to/packet
"""
from fractions import Fraction as Q
from itertools import product
from math import isqrt
from pathlib import Path
from sys import argv
from collections import Counter

if not __debug__: raise RuntimeError("enable assertions")
den = 10**22
def root(x):
    return Q(isqrt(x.numerator*den**2//x.denominator), den)
def upper(x): return root(x) + Q(1,den)
def atan(z,n): return sum((-1)**j*z**(2*j+1)/(2*j+1) for j in range(n))
pil=16*atan(Q(1,5),20)-4*atan(Q(1,239),5)
pih=16*atan(Q(1,5),21)-4*atan(Q(1,239),6)
assert Q(333,106)<pil<pih<Q(355,113)
a,b=Q(574,1000),Q(479,1000)
u,v=root(3),upper(3)
d=a-b
w=Q(139,50)
loss=Q(162,100)
P=lambda x: root(2*pil*x)
guards=[
    5*P(a)+P(b)+P(d), 4+5*P(a),
    Q(4,5)*6*a+5*w*root(a), 12*a+4*P(b),
    2*root(pil*a)+5*P(a), 3+4*u*a+4*Q(127,100)]
assert all(x>Q("12.002") for x in guards)
assert 6*a<P(5*b) and 2*pih*a<4
assert 2*pil*a*a>16*d and 2*pil>25*loss**2*d
assert w*root(a)>Q("2.01") and w/(2*root(b))<Q("2.1")
assert b/(Q("12.002")-5*P(a))>Q(".19")
assert Q(13,19)<Q(".69") and v/2+Q(".69")<loss
print("doubled comparison floors, parts per million", [int(x*10**6) for x in guards])
G=[(Q(x,100),Q(y,100)) for x,y in [(0,100),(60,90),(90,78),(110,47),(120,0)]]
for (p,h),(q,z) in product(G,G):
    assert (p-q)**2+(z+h)**2<=4
    assert p*p+(h+1)**2<=4 and p*p+h*h<=Q(36,25)
I=sum((q-p)*(z+h)/2 for (p,h),(q,z) in zip(G,G[1:]))
assert I==Q("0.9705") and min(8*I,64*pil/25)>w*w
rho=upper(upper(12))
assert 2*pih*v/(3*16)<Q(".82")<b*u
# The four lower bounds minus the target are concave on their rectangles.
# A direct corner check in both signed excess and clipped area avoids derivatives.
diff=[]
for t0,t1,f in [
    (Q(".21"),2,lambda z,t:2*root(pil*z)),
    (-2,Q("-.4"),lambda z,t:2*root(pil*(z-2*t))),
    (Q("-.4"),Q(".21"),lambda z,t:2*root(pil*(z+1-2*t))),
    (Q("-.4"),Q(".21"),lambda z,t:4*root(z-t))]:
    for z,t in product([Q(".82"),1],[t0,t1]):
        diff.append(f(z,t)-rho*(2*z-t)-Q(".201"))
assert min(diff)>Q(".01")
print("four-mark corners",len(diff), "minimum surplus in millionths",int(min(diff)*10**6))
gap=6*u*a-(v-loss)*d+root(2/v)/20
assert gap>Q("6.008")
assert 6/u-5*a<Q(".60")
assert root(a/v)>Q(".57") and Q(".60")/u+Q(".43")**2<1
counts=Counter()
for s in product("LR", repeat=6):
    if s.count("L")!=3: continue
    N=[4+2*next(h for h in range(6) if s[(j+h+1)%6]==s[j]) for j in range(6)]
    assert sum(N)==36 and min(N)>=4
    alt=all(s[j]!=s[j-1] for j in range(6))
    assert (alt and set(N)=={6}) or (not alt and N.count(4)>=2)
    counts[N.count(4)]+=1
print("number of four-mark faces among balanced words",sorted(counts.items()))
print("nonalternating lower length in millionths",int(gap*10**6))

edges=coeffs=0
for code,targets,groups,eligible in (
    ("11",["2.005","2.005"],[(1,1)],[(0,1)]),
    ("21",["2.35","1.33"],[(2,1),(3,1),(4,1)],[(0,1),(0,0)]),
    ("32",["2.39","1.43"],[(4,2)],[(0,1),(0,0),(1,1)]),
    ("star",["2.35","1.33","2.30"],[(2,1,1)],[(0,1),(0,0),(1,2)]),
    ("mix",["2.25","1.64"],[(3,2)],[(0,1),(0,0),(1,1)]),
    ("triple",["2.37","1.44","2.55"],[(3,2,1)],[(0,1),(0,0),(1,1),(1,2)])):
    m=14 if code=="mix" else 12
    targets=list(map(Q,targets))
    for group in groups:
        assert sum((k-2)*n for n,k in zip(group,targets))>=Q(".01")
    assert Q(2,m)<Q(".19")<Q(3,m)
    def twice(y): return sum(y[j-1]+y[j] for j in range(1,len(y)))/m
    lines=(Path(argv[1])/f'profiles-{code}.txt').read_text().splitlines()
    ext=[Q(int(x),10000) for x in lines[0].split()]
    assert len(ext)==m+1 and min(ext)>=0
    assert twice(ext)>=2 if code not in ("32","triple") else twice(ext)==0
    prof={}
    for row in lines[1:]:
        r,i,s,*y=map(int,row.split())
        assert (r,i) not in prof and len(y)==i+1 and 0<=s<=45000 and min(y)>=0
        prof[r,i]=(Q(s,10000),[Q(j,10000) for j in y])
    assert set(prof)==set(product(range(len(targets)),range(3,m+1)))
    gaps=[]
    for (side,i),(r,y) in prof.items():
        for j in range(i+1):
            z=j if side==0 else m-j
            h=Q((1-2*int(bool(side)))*j,m)*r
            gaps.append(4-h*h-(y[j]+ext[z])**2)
            for (other,k),(s,ds) in prof.items():
                if (side,other) not in eligible: continue
                jj=z if other==0 else m-z
                if jj>k:continue
                hh=Q((1-2*int(bool(other)))*jj,m)*s
                gaps.append(4-(h-hh)**2-(y[j]+ds[jj])**2)
    assert min(gaps)>0
    edges+=len(gaps)
    sl=[]
    for (side,target),mass in product(enumerate(targets),(b,a)):
        mrg=Q("3.2")*(a-mass)-target
        sl.append(mrg+mass*prof[side,3][0]+twice(prof[side,3][1][:3]))
        for i in range(3,m):
            r,y=prof[side,i]
            s,ds=prof[side,i+1]
            def value(t):
                blend=(i+1)*t/(i+t)
                lam=r+(s-r)*blend
                start=[z+blend*(zz-z) for z,zz in zip(y,ds)]
                end=y[-1]+t*(ds[-1]-y[-1])
                assert (i+t)*lam==(1-t)*i*r+t*(i+1)*s
                return (i+t)*(mass*lam+twice(start)+t*(start[-1]+end)/m+mrg)
            A,B,C,D=map(value,[Q(q,3) for q in range(4)])
            U=27*B-8*A-D
            V=27*C-A-8*D
            co=[A,(2*U-V)/18,(2*V-U)/18,D]
            for t in (Q(1,2),Q(1,7)):
                assert value(t)==sum(j*x*t**l*(1-t)**(3-l) for l,(j,x) in enumerate(zip([1,3,3,1],co)))
            sl.extend(co)
    assert min(sl)>0
    coeffs+=len(sl)
    print(code, "mass",twice(ext)/2,"edges",len(gaps),"edge margin",min(gaps),
          "coefficients",len(sl),"minimum margin",min(sl))
print("exact profile totals",edges,coeffs)
