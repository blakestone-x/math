"""Integer-force-star orientation and angular coefficient audit. Python stdlib."""
from random import Random
from math import atan2
rng=Random(451750)
def cross(a,b):return a[0]*b[1]-a[1]*b[0]
def add(a,b):return a[0]+b[0],a[1]+b[1]
def sub(a,b):return a[0]-b[0],a[1]-b[1]
def count2(a):return sum(cross(x,y) for x,y in zip(a,a[1:]+a[:1]))
def chain(a):
    Q=[]
    for p in a:
        while len(Q)>=2 and cross(sub(Q[-1],Q[-2]),sub(p,Q[-1]))<=0: Q.pop()
        Q.append(p)
    return Q[:-1]
def cases():
    for i in range(1,129):
        yield [(0,0),(1,0),(1,i),(0,i)]
        yield [(0,0),(1,0),(1,i)]
    for _ in range(10000):
        p=sorted(set((rng.randrange(-17,18),rng.randrange(-20,21)) for j in range(rng.randrange(3,51))))
        q=chain(p)+chain(p[::-1])
        if len(q)>=3:yield q
n=pairs=degrees=opp=0
for q in cases():
    n+=1
    m=len(q)
    degrees=max(degrees,m)
    e=sorted([sub(b,a) for a,b in zip(q,q[1:]+q[:1])],key=lambda a:atan2(a[1],a[0]))
    c=0
    an=[0]*m
    for j,b in enumerate(e):
        for i,a in enumerate(e[:j]):
            pairs+=1
            u=cross(a,b)
            opp+=not u
            c+=u
            an[j]+=u
            an[i]-=u
    assert not any(an) and c==count2(q)>0
    f=(431,-217)
    h=f
    total=0
    for x,y in reversed(e):
        g=add(h,(y,-x))
        total+=cross(h,g)
        h=g
    assert h==f and total==-c
print('stars',n,'max degree',degrees,'unordered pairs',pairs,'opposite pairs',opp)
print('PASS: symbolic angle coefficients, counterclockwise shoelace, clockwise endpoint terms')
