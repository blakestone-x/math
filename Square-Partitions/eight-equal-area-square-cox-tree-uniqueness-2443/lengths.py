#!/usr/bin/env python3
"""Eight weighted edge boxes and all 8192 conductance corners."""
from fractions import Fraction as F
from itertools import product
from math import isqrt
from pathlib import Path
import json

D=10**6
CAP=F(1799,500)
G=[((i-1)%8,i) for i in range(8)]+[((i+1)%8,i-1) for i in range(1,8,2)]+[(4,0)]
LOW=[26,26,23,23]*2+[7]*4+[5]
HIGH=[42,42,39,39]*2+[32]*4+[25]
PI=F('3.1415926535897932384626433832795028841971693993751')
ERR=F(1,10**41)
LOADS=[-2,1,0,1]*2
THETA=[PI*e/6 for e in LOADS]
GRID=10**8

def check_pi():
    def atan(q):
        return sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(36))
    assert abs(PI-16*atan(5)+4*atan(239))+20*F(1,5**73)<ERR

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

def bound(c,body,b,i=-1,s=0):
    # c[j] corners in the jth consecutive wall interval.
    K=[hull(P) for P in body]
    assert len(K)==8
    for e,(p,q) in enumerate(G):
        cap=b+(D*s if e==i else 0)
        assert cap>=0
        for x,y in K[p]:
            for u,v in K[q]:
                assert (x-u)**2+(y-v)**2<=cap*cap
    walls=[[] for _ in range(4)]
    start=0
    for j,h in enumerate(c):
        for k in range(start,start+h+1):
            walls[k%4].extend((-y,x,y,-x)[k%4] for x,y in K[j])
        start+=h
    result=-sum(max(w) for w in walls)
    for P in K:
        r=sum(x*v-y*u for (x,y),(u,v) in zip(P,P[1:]+P[:1]))
        assert r>=0
        result+=isqrt(r//4)
    return result


def polygons():
    data=json.loads(Path(__file__).with_name("edges.json").read_text())
    required={(i,s) for i in (0,2,8,12) for s in (1,-1)}
    assert len(data)==len(required)
    for i,s,b,body in data:
        required.remove((i,s))
        assert all(type(k)==int for k in (i,s,b)) and b>=D
        C=bound((0,1)*4,body,b,i,s)
        assert 100*(C-CAP*b)>=s*D*(LOW[i] if s==1 else HIGH[i])
    assert not required
    for orbit in ((0,1,4,5),(2,3,6,7),(8,9,10,11),(12,)):
        assert len({(LOW[i],HIGH[i]) for i in orbit})==1

def turn_ratios(x):
    # Conductances in hundredths; ground chamber 7. Remove factor pi/6.
    a=[[0]*8 for _ in range(8)]
    for length,(p,q) in zip(x,G):
        a[p][p]+=length;a[q][q]+=length
        a[p][q]-=length;a[q][p]-=length
    a=[r[:7]+[100*t] for r,t in zip(a[:7],LOADS)]
    # Exact fraction-free elimination.
    den=1
    for i in range(7):
        pivot=a[i][i];assert pivot>0
        for j in range(i+1,7):
            for k in range(i+1,8):
                n=pivot*a[j][k]-a[j][i]*a[i][k]
                assert n%den==0
                a[j][k]=n//den
        den=pivot
    q=[F(0)]*8
    for i in reversed(range(7)):
        q[i]=(F(a[i][7])-sum(a[i][j]*q[j] for j in range(i+1,7)))/a[i][i]
    K=[q[i]-q[j] for i,j in G]
    return [length*k/100 for length,k in zip(x,K)]+K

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
    assert max(map(abs,l[13:26]+u[13:26]))<1
    return l,u

if __name__=="__main__":
    if not __debug__:raise RuntimeError("Enable assertions")
    l,u=initial()
    for i in range(0,39,13):
        print("lo",*[str(int(v*GRID)) for v in l[i:i+13]])
        print("hi",*[str(int(v*GRID)) for v in u[i:i+13]])
    print("PASS: 8 length certificates, 8192 Laplacian corners, units of 1e-8.")
