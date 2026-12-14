#!/usr/bin/env python3
"""Initial boxes for nine-cell wheels."""
from fractions import Fraction as F
from math import isqrt
from itertools import product, combinations
import json
from pathlib import Path
D=10**6
GRID=10**8
PI=F('3.1415926535897932384626433832795028841971693993751')
ERR=F(1,10**41)
WALL=(0,1)*4
SIDE=(0,0,1,1,2,2,3,3)
def lower(x):return F((x*GRID)//1,GRID)
def upper(x):return -lower(-x)
def check_pi():
    def atan(q):
        return sum(F((-1)**i,(2*i+1)*q**(2*i+1)) for i in range(36))
    assert abs(PI-16*atan(5)+4*atan(239))+20*F(1,5**73)<ERR
def hull(P):
    def half(p):
        s=[]
        for a,b in p:
            while len(s)>1:
                x,y=s[-2];u,v=s[-1]
                if (u-x)*(b-y)>(v-y)*(a-x):break
                s.pop()
            s.append((a,b))
        return s
    assert P and all(type(x)==type(y)==int for x,y in P)
    p=sorted(set(map(tuple,P)))
    if len(p)==1:return p
    return half(p)[:-1]+half(p[::-1])[:-1]
def terms(c,points):
    B=[hull(P)for P in points]
    R=[sum(x*v-y*u for (x,y),(u,v) in zip(P,P[1:]+P[:1])) for P in B]
    walls=[[] for _ in range(4)];start=0
    for i,a in enumerate(c):
        for j in range(start,start+a+1):
            walls[j%4].extend((-y,x,y,-x)[j%4]for x,y in B[i])
        start+=a
    return B,R,sum(max(w)for w in walls)

from system9 import geom,CASES
class Geometry:
    def __init__(self,h):
        self.h=h
        self.cut=CASES[h]
        self.cyc,self.st,self.edges,self.B,self.load=geom(self.cut)
        assert len(set(map(frozenset,self.edges)))==16
def orbits(J,g):
 canon=[]
 for i,e in enumerate(g):
  orb=set()
  for d in [-1,1]:
   for r in [0,2,4,6]:
    R=lambda k:(r+d*k)%8 if k<8 else 8
    if set(map(R,J))!=set(J):continue
    E=set(map(R,e))
    orb.add(next(k for k,f in enumerate(g)if set(f)==E))
  if i==min(orb):canon.append((i,sorted(orb)))
 return canon

def lens(obj):
    data=[]
    for part in (0,1):
        data+=json.loads(Path(__file__).with_name('lengths-%d-%d.json'%(obj.h,part)).read_text())
    out={}
    for i,s,b,points in data:
        assert type(i)==type(b)==type(s)==int and b>=D and s in (1,-1)
        assert len(points)==9
        B,R,cost=terms(WALL,points)
        for j,(a,e) in enumerate(obj.edges):
            r=(b+(s*D if j==i else 0))**2
            assert all((x-u)**2+(y-v)**2<=r for (x,y),(u,v) in product(B[a],B[e]))
        C=sum(isqrt(2*x//9)for x in R)-cost
        y=s*((1000*C-3901*b)//D)
        for j in dict(orbits(obj.cut,obj.edges))[i]:
            assert (j,s)not in out
            out[j,s]=y
    lo,hi=[[out[j,t]for j in range(16)]for t in (1,-1)]
    assert all(0<a<b<500 for a,b in zip(lo,hi))
    return lo,hi
def corners(obj,Y):
    a=[[0]*8+[1000*k] for k in obj.load]
    for x,(i,j) in zip(Y,obj.edges):
        a[j][j]+=x
        if i!=8:
            a[i][i]+=x
            a[i][j]-=x
            a[j][i]-=x
    # Fraction-free elimination of the eight voltages (factor pi/6 omitted).
    last=1
    for t in range(7):
        p=a[t][t];assert p>0
        for i in range(t+1,8):
            c=a[i][t]
            for j in range(t+1,9):
                v=p*a[i][j]-c*a[t][j]
                assert v%last==0
                a[i][j]=v//last
        last=p
    den=a[7][7];assert den>0
    q=[0]*9
    for i in range(7,-1,-1):
        p=a[i][i]
        v=den*a[i][8]-sum(a[i][j]*q[j] for j in range(i+1,8))
        assert v%p==0
        q[i]=v//p
    k=[q[j]-q[i] for i,j in obj.edges]
    return [x*y for x,y in zip(Y,k)]+[1000*y for y in k],1000*den
def initial(obj):
    check_pi()
    a,b=lens(obj)
    l=[F(v,1000)for v in a];u=[F(v,1000)for v in b]
    mi=ma=None
    for c in product(*zip(a,b)):
        nums,den=corners(obj,c)
        if mi is None:
            mi=[(p,den)for p in nums];ma=mi[:]
        for i,p in enumerate(nums):
            v,d=mi[i]
            if p*d<v*den:mi[i]=p,den
            v,d=ma[i]
            if p*d>v*den:ma[i]=p,den
    for (m,d),(M,D0) in zip(mi,ma):
        l.append(lower((PI*m-ERR*abs(m))/(6*d)))
        u.append(upper((PI*M+ERR*abs(M))/(6*D0)))
    assert len(l)==len(u)==48
    return l,u

