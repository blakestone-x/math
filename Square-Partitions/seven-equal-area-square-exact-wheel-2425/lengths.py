#!/usr/bin/env python3
"""15 wall patterns and length boxes from 8 more polygon lists; 4096 exact Laplacian corner solves."""
from fractions import Fraction as F
from walls import NEXT,PREV,D,GOAL,bound,wall_patterns
from itertools import product
from pathlib import Path
import json

LOW=[28,28,16,28,28,16,24,8,8,24,8,8]
HIGH=[42,42,32,42,42,32,39,30,30,39,30,30]
PI=F('3.1415926535897932384626433832795028841971693993751')
ERR=F(1,10**41)
DELTA=[PI*e/6 for e in (-2,1,1,-2,1,1)]
GRID=10**8

def check_pi():
    def atan(q):
        return sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(36))
    assert abs(PI-16*atan(5)+4*atan(239))+20*F(1,5**73)<ERR

def polygons():
    wall_patterns()
    data=json.loads(Path(__file__).with_name("edges.json").read_text())
    required={(i,s) for i in (0,2,6,7) for s in (1,-1)}
    assert len(data)==len(required)
    for i,s,b,body in data:
        required.remove((i,s))
        assert all(type(k)==int for k in (i,s,b)) and b>=D
        C=bound(GOAL,body,b,i,s)
        # b L + s D length_i >= C; here L <= 4101/1250.
        assert 125000*C-410100*b >= 1250*s*D*(LOW[i] if s==1 else HIGH[i])
    assert not required
    assert all((LOW[i],HIGH[i])==(LOW[j],HIGH[j]) for i,j in
               [(0,1),(0,3),(0,4),(2,5),(6,9),(7,8),(7,10),(7,11)])

def turn_ratios(x):
    # Conductance matrix, lengths in hundredths; loads here omit pi/6.
    a=[]
    for i in range(6):
        r=[0]*6
        r[i]=x[i]+x[NEXT[i]]+x[i+6]
        r[PREV[i]]=-x[i]
        r[NEXT[i]]=-x[NEXT[i]]
        a.append(list(map(F,r+[-200 if i in (0,3) else 100])))
    for i in range(6):
        assert a[i][i]>0
        a[i]=[v/a[i][i] for v in a[i]]
        for j in range(6):
            if j!=i:a[j]=[u-a[j][i]*v for u,v in zip(a[j],a[i])]
    q=[r[-1] for r in a]
    K=[q[i]-q[PREV[i]] for i in range(6)]+q
    T=[y*k/100 for y,k in zip(x,K)]
    return T+K

def lower(x):return F((x*GRID)//1,GRID)
def upper(x):return -lower(-x)

def initial():
    check_pi();polygons()
    cols=zip(*(turn_ratios(x) for x in product(*zip(LOW,HIGH))))
    l=[F(v,100) for v in LOW];u=[F(v,100) for v in HIGH]
    for col in cols:
        a=min(col);b=max(col)
        l.append(lower((PI*a-ERR*abs(a))/6))
        u.append(upper((PI*b+ERR*abs(b))/6))
    assert all(-3<a<b<3 for a,b in zip(l,u))
    assert max(map(abs,l[12:24]+u[12:24]))<1
    return l,u

if __name__=="__main__":
    if not __debug__:raise RuntimeError("Enable assertions")
    l,u=initial()
    for i in range(0,36,12):
        print("lo",*[str(int(v*GRID)) for v in l[i:i+12]])
        print("hi",*[str(int(v*GRID)) for v in u[i:i+12]])
    print("PASS: 15 wall exclusions, 8 length certificates, 4096 Laplacian corners, units of 1e-8.")
