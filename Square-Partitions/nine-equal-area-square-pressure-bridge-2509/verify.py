#!/usr/bin/env python3
"""Exact support losses and all length corners for three nine-chamber incidences."""
from itertools import product
from pathlib import Path
from hashlib import sha256
from math import isqrt
from fractions import Fraction as F
import json

D=10**6
HERE=Path(__file__).resolve().parent
SLUG='nine-equal-area-square-stationary-forks-2498'
PIN='44009b18ea75e02c7345cbe8f223a217a14d1182ea324c7bb83734ff265beb69'

def records(h):
    manifest=(HERE/'2498.sha256').read_bytes()
    assert sha256(manifest).hexdigest()==PIN
    hashes={line.split()[1]:line.split()[0]for line in manifest.decode().splitlines()}
    directory=HERE.parent/SLUG
    if not directory.is_dir():directory=HERE.parent/'freeze_2498'/SLUG
    if not directory.is_dir():directory=HERE.parent.parent/'freeze_2498'/SLUG
    for part in (0,1):
        name='lengths-%d-%d.json'%(h,part)
        data=(directory/name).read_bytes()
        assert sha256(data).hexdigest()==hashes[name]
        yield from json.loads(data)

def geom(J):
    S={(j+1)%8 for j in J}
    G=[((i-1)%8,i)for i in range(8)]+[(8,i)for i in range(8)if i not in J]
    G+=[((j-1)%8,(j+1)%8)for j in J]
    assert len(set(map(frozenset,G)))==16
    load=[-1 if i in J else -2+3*(i%2)+2*((i in S)+((i+1)%8 in J))for i in range(8)]
    return G,load

def orbit(G,J,i):
    for d in (-1,1):
        for r in (0,2,4,6):
            f=lambda u:8 if u==8 else (r+d*u)%8
            if set(map(f,J))!=set(J):continue
            e=set(map(f,G[i]))
            yield next(j for j,v in enumerate(G)if e==set(v))

def hull(P):
    assert P and all(type(x)==type(y)==int for x,y in P)
    def half(P):
        s=[]
        for a,b in P:
            while len(s)>1:
                x,y=s[-2];u,v=s[-1]
                if (u-x)*(b-y)>(v-y)*(a-x):break
                s.pop()
            s.append((a,b))
        return s
    P=sorted(set(map(tuple,P)))
    return P if len(P)==1 else half(P)[:-1]+half(P[::-1])[:-1]

def score(G,i,s,b,W):
    assert len(W)==9 and b>=D and 0<=i<16 and s in (1,-1)
    P=list(map(hull,W))
    for j,(a,c)in enumerate(G):
        cap=b+(s*D if i==j else 0)
        assert cap>=0
        assert all((x-u)**2+(y-v)**2<=cap**2 for x,y in P[a]for u,v in P[c])
    H=sorted((sum(x*v-y*u for (x,y),(u,v)in zip(A,A[1:]+A[:1]))for A in P),reverse=True)
    Z=sum(max((-y,x,y,-x)[n]for j in ((2*n-1)%8,2*n,2*n+1)for x,y in P[j])for n in range(4))
    def val(d):
        mass=[1000-9*d]+[1000]*7+[1000+9*d]
        return sum(isqrt(2*r*m//9000)for r,m in zip(H,mass))-Z
    return val(0),val(40)

def lens(h,J,G):
    out={};slopes=[]
    for i,s,b,W in records(h):
        assert type(i)==type(s)==type(b)==int
        C0,C1=score(G,i,s,b,W)
        slopes.append(F(25*(C0-C1),b))
        assert slopes[-1]<F(11,5)
        bound=s*((1000*C0-3901*b)//D)
        for j in set(orbit(G,J,i)):
            assert (j,s)not in out
            out[j,s]=bound
    print('lists, max slope, ceiling at 1e-6',len(slopes),max(slopes),-((-10**6*max(slopes))//1))
    X=[(out[i,1],out[i,-1])for i in range(16)]
    assert all(0<a<b<500 for a,b in X)
    print('length intervals at 1e-3',X)
    return X

def corners(G,load,Y):
    a=[[0]*8+[1000*k]for k in load]
    for x,(i,j)in zip(Y,G):
        a[j][j]+=x
        if i!=8:
            a[i][i]+=x
            a[i][j]-=x
            a[j][i]-=x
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
    for i in reversed(range(8)):
        p=a[i][i]
        v=den*a[i][8]-sum(a[i][j]*q[j]for j in range(i+1,8))
        assert v%p==0
        q[i]=v//p
    # Independent substitution in the original grounded system.
    z=[0]*9
    for x,(i,j)in zip(Y,G):
        w=x*(q[j]-q[i])
        z[i]-=w;z[j]+=w
    assert z[:8]==[1000*den*k for k in load] and q[8]==0
    return max(q)-min(q),den

def check(h,J,upper):
    G,load=geom(J)
    print('forks, loads',J,load)
    X=lens(h,J,G)
    num=0;den=1;count=0;which=0
    for n,Y in enumerate(product(*X)):
        p,d=corners(G,load,Y)
        count+=1
        if p*den>num*d:num,den,which=p,d,n
    assert count==2**16 and num>0
    span=F(355*num,113*6*den)
    print('corner count, first maximizer, span coefficient of pi/6',count,which,F(num,den))
    print('rational span upper, required upper',span,F(upper,10**5))
    assert span<F(upper,10**5)<F(517,200)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    def atan(q):
        return sum(F((-1)**i,(2*i+1)*q**(2*i+1))for i in range(12))
    assert 16*atan(5)-4*atan(239)+F(20,5**25)<F(355,113)
    check(2,(1,3),258419)
    check(3,(1,5),223650)
    check(4,(1,3,5),238586)
    print('PASS: full mass interval, signed support boxes, pressure spans.')

