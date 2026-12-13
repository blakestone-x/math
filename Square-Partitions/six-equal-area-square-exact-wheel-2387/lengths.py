#!/usr/bin/env python3
"""Length boxes from 12 polygon lists; 1024 exact Laplacian corner solves."""
from fractions import Fraction as F
from math import isqrt, factorial
from itertools import product
from pathlib import Path
import json

NEXT=[1,2,3,4,0]
PREV=[4,0,1,2,3]
LOW=[24,24,10,11,10,25,4,19,19,4]
HIGH=[47,47,35,33,35,45,37,52,52,37]
PI=F('3.1415926535897932384626433832795')
ERR=F(1,10**30)
DELTA=[PI*e/6 for e in (-2,1,1,1,1)]
GRID=10**8

def check_pi():
    def atan(q):
        return sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(30))
    assert abs(PI-16*atan(5)+4*atan(239))+20*F(1,5**61)<ERR

def hull(P):
    assert P and all(len(p)==2 and all(type(x)==int for x in p) for p in P)
    P=sorted(set(map(tuple,P)))
    if len(P)<3:return P
    def side(points):
        res=[]
        for x,y in points:
            while len(res)>=2:
                a,b=res[-2];c,d=res[-1]
                if (c-a)*(y-b)>(d-b)*(x-a):break
                res.pop()
            res.append((x,y))
        return res[:-1]
    return side(P)+side(P[::-1])

def polygons():
    D=10**6
    data=json.loads(Path(__file__).with_name("edges.json").read_text())
    G=[(PREV[i],i) for i in range(5)]+[(i,5) for i in range(5)]
    required={(i,s) for i in (0,2,3,5,6,7) for s in (1,-1)}
    assert len(data)==len(required)
    for i,s,b,body in data:
        required.remove((i,s))
        assert all(type(k)==int for k in (i,s,b)) and b>=D
        K=[hull(P) for P in body]
        assert len(K)==6
        for e,(p,q) in enumerate(G):
            cap=b+(D*s if e==i else 0)
            for x,y in K[p]:
                for u,v in K[q]:
                    assert (x-u)**2+(y-v)**2<=cap*cap
        w=sum(max((-y,x,y,-x)[j] for p in side for x,y in K[p])
              for j,side in enumerate(((4,0,1),(1,2),(2,3),(3,4))))
        bound=-w
        for P in K:
            r=sum(x*v-y*u for (x,y),(u,v) in zip(P,P[1:]+P[:1]))
            assert r>=0
            bound+=isqrt(r//3)
        # b L + s D length_i >= bound; here L < 147/50.
        assert 100*bound-294*b >= s*D*(LOW[i] if s==1 else HIGH[i])
    assert not required
    assert all((LOW[i],HIGH[i])==(LOW[j],HIGH[j]) for i,j in [(0,1),(2,4),(6,9),(7,8)])

def turn_ratios(x):
    # Conductance matrix, lengths in hundredths; loads here omit pi/6.
    a=[]
    for i in range(5):
        r=[0]*5
        r[i]=x[i]+x[NEXT[i]]+x[i+5]
        r[PREV[i]]=-x[i]
        r[NEXT[i]]=-x[NEXT[i]]
        a.append(list(map(F,r+[-200 if i==0 else 100])))
    for i in range(5):
        assert a[i][i]>0
        a[i]=[v/a[i][i] for v in a[i]]
        for j in range(5):
            if j!=i:a[j]=[u-a[j][i]*v for u,v in zip(a[j],a[i])]
    q=[r[-1] for r in a]
    K=[q[i]-q[PREV[i]] for i in range(5)]+q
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
    assert max(map(abs,l[10:20]+u[10:20]))<1
    return l,u

if __name__=="__main__":
    if not __debug__:raise RuntimeError("Enable assertions")
    l,u=initial()
    for i in range(0,30,10):
        print("lo",*[str(int(v*GRID)) for v in l[i:i+10]])
        print("hi",*[str(int(v*GRID)) for v in u[i:i+10]])
    print("PASS: 12 length certificates, 1024 Laplacian corners, units of 1e-8.")

