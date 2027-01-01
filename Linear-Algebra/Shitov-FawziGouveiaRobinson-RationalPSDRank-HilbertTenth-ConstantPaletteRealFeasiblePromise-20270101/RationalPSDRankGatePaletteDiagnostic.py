#!/usr/bin/env python3
"""Exact arithmetic and gadget checks for rational PSD rank reduction."""
from fractions import Fraction as F
from itertools import product
import json

E=[(F(1),F(0),F(0)),(F(0),F(1),F(0)),(F(0),F(0),F(1))]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def trprod(A,B):return sum(A[i][j]*B[j][i] for i in range(len(A)) for j in range(len(A)))
def incidence(p,l):
    assert dot(p,l)==0
    return 1
def markers(v):
    k=v.index(F(1)); js=[j for j in range(3) if j!=k]
    ts=[tuple(E[j][a]-v[j]*E[k][a] for a in range(3)) for j in js]
    assert all(dot(v,t)==0 for t in ts)
    for a,j in enumerate(js):
        for b,l in enumerate(js):
            assert dot(E[j],ts[b])==(a==b)
    assert all(max(map(abs,t))<=4 for t in ts)
    return ts

def check(t,s):
    O,X,Y=E[2],E[0],E[1]
    D=(F(1),F(-1),F(0))
    lx,ly,linf=E[1],E[0],E[2]
    T=(t,F(0),F(1));S=(s,F(0),F(1));Sy=(F(0),s,F(1))
    tr=(F(1),F(1),-s); vt=(F(1),F(0),-t);hs=(F(0),F(1),-s)
    W=(t,s,F(1)); da=(F(1),F(1),-(t+s)); add=(t+s,F(0),F(1))
    U=(F(1),F(0),F(1));vu=(F(1),F(0),F(-1))
    A=(F(1),s,F(1));oa=(-s,F(1),F(0));B=(t,t*s,F(1))
    hb=(F(0),F(1),-t*s);By=(F(0),t*s,F(1));dm=(F(1),F(1),-t*s);mul=(t*s,F(0),F(1))
    pairs=[(S,tr),(D,tr),(Sy,tr),(Sy,ly),(T,vt),(Y,vt),(Sy,hs),(X,hs),
           (W,vt),(W,hs),(W,da),(D,da),(add,da),(add,lx),
           (U,vu),(Y,vu),(A,vu),(A,hs),(O,oa),(A,oa),(B,oa),(B,vt),
           (B,hb),(X,hb),(By,hb),(By,ly),(By,dm),(D,dm),(mul,dm),(mul,lx)]
    n=sum(incidence(p,l) for p,l in pairs)
    points=[O,X,Y,D,T,S,Sy,W,add,U,A,B,By,mul]
    lines=[lx,ly,linf,tr,vt,hs,da,vu,oa,hb,dm]
    for v in points+lines: assert F(1) in v and max(map(abs,v))<=4
    points_ext=points+[a for v in lines for a in markers(v)]
    lines_ext=lines+[a for v in points for a in markers(v)]
    largest=max(dot(p,l)**2 for p in points_ext for l in lines_ext)
    assert largest<=2304
    return n,len(points)+len(lines),largest

vals=list(map(F,(-2,-1,0,1,2)))+[F(-3,2),F(3,2),F(-1,3),F(1,3)]
out=[check(t,s) for t,s in product(vals,repeat=2)]
for alpha in (F(0),F(1,7),F(1),F(2),F(4)):
    a=F(1);b=alpha/2-1
    A=[((1,a),(a,1)),((1,0),(0,0)),((0,0),(0,1))]
    B=[((1,b),(b,1)),((1,0),(0,0)),((0,0),(0,1))]
    assert abs(a)<=1 and abs(b)<=1
    assert [[trprod(x,y) for y in B] for x in A]==[[alpha,1,1],[1,1,0],[1,0,1]]
# A concrete nonsquare-scale rational zero and the homogeneous real-boundary case.
w=F(3,4);t=2*w*w-1
assert t==F(1,8) and (2*t)**2==t*(4*t) and 2*w*w==1+t
print(json.dumps({
 "rational_input_pairs":len(out),
 "exact_gate_incidences":sum(a for a,_,_ in out),
 "original_marker_pairs":sum(b for _,b,_ in out),
 "max_squared_dot_on_these_fixtures":str(max(c for _,_,c in out)),
 "uniform_proved_palette_bound":2304,
 "missing_entry_gadget_factorizations":5,
 "sample_rational_scale":str(t)
},indent=2))

