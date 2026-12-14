#!/usr/bin/env python3
"""Signed support comparison and sharp electrical-box pressure spans."""
from itertools import product
from math import isqrt
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
import json

HERE=Path(__file__).resolve().parent
D=10**6
FILES={
 2443:('eight-equal-area-square-cox-tree-uniqueness-2443',
       'f47934f1d29ad2409ef776dce71afddc307573f5d04ecfae2e0ee7201adc5c99'),
 2458:('eight-equal-area-square-forked-wheel-exclusions-2458',
       '13a16b98ce3a25bdf7fa96b3513375109a89190acf4258e2300e9f8666e8b03d')}
def records(h):
    n=2458 if h else 2443
    folder,pin=FILES[n]
    manifest=(HERE/('%d.sha256'%n)).read_bytes()
    assert sha256(manifest).hexdigest()==pin
    hashes={p:k for k,p in (line.split() for line in manifest.decode().splitlines())}
    root=HERE.parent/folder
    if not root.is_dir():root=HERE.parent.parent/('freeze_%d'%n)/folder
    paths=['lengths-%d-%d.json'%(h,j) for j in range(4)] if h else ['edges.json']
    out=[]
    for name in paths:
        raw=(root/name).read_bytes()
        assert sha256(raw).hexdigest()==hashes[name]
        out.extend(json.loads(raw))
    return out

def hull(P):
    def half(points):
        S=[]
        for a,b in points:
            while len(S)>1:
                x,y=S[-2];u,v=S[-1]
                if (u-x)*(b-y)>(v-y)*(a-x):break
                S.pop()
            S.append((a,b))
        return S
    assert P and all(type(x)==type(y)==int for x,y in P)
    p=sorted(set(map(tuple,P)))
    return p if len(p)==1 else half(p)[:-1]+half(p[::-1])[:-1]

def incidence(h):
    if not h:
        c=(0,1)*4
        G=[((i-1)%8,i)for i in range(8)]+[((2*i+2)%8,2*i)for i in range(4)]+[(4,0)]
        load=[-2,1,0,1]*2
    else:
        c=(0,1,0,1,0,1,1)
        J=(1,3)[:h]
        G=[((i-1)%7,i)for i in range(7)]+[(7,i)for i in range(7)if i not in J]+[(i-1,i+1)for i in J]
        load=[1 if i in J else 2-3*c[i]-2*((i-1 in J)+((i+1)%7 in J))for i in range(7)]
        load.append(-sum(load))
    assert sum(load)==0
    return c,G,load

def bounds(h,c,G):
    tests=records(h)
    req={(i,s)for i in (range(len(G))if h else (0,2,8,12)) for s in [1,-1]}
    endpoints={}
    worst=0
    for i,s,b,points in tests:
        assert all(type(x)==int for x in (i,s,b)) and b>=D and len(points)==8
        req.remove((i,s))
        K=[hull(P)for P in points]
        for e,(v,w) in enumerate(G):
            cap=b+(s*D if e==i else 0)
            assert cap>=0 and all((x-u)**2+(y-t)**2<=cap**2 for (x,y),(u,t)in product(K[v],K[w]))
        walls=[[] for _ in range(4)]
        p=0
        for j,n in enumerate(c):
            for l in range(p,p+n+1):
                walls[l%4].extend((-y,x,y,-x)[l%4]for x,y in K[j])
            p+=n
        R=[sum(x*v-y*u for (x,y),(u,v) in zip(P,P[1:]+P[:1]))for P in K]
        assert min(R)>=0
        C=sum(isqrt(r//4)for r in R)-sum(max(w)for w in walls)
        # ceil(1000 * 4 sqrt(r) / b) for maximum doubled polygon area r.
        Rmax=max(R)
        u=isqrt((16*1000**2*Rmax)//(b*b))
        u+=int((u*b)**2<16*1000**2*Rmax)
        assert 16*1000**2*Rmax<=(u*b)**2
        worst=max(worst,u)
        endpoints[i,s]=s*((1000*C-3598*b)//D)
    assert not req and worst<=4026
    if not h:
        for orb in [(0,1,4,5),(2,3,6,7),(8,9,10,11),(12,)]:
            for j,s in product(orb,(1,-1)):endpoints[j,s]=endpoints[orb[0],s]
    box=[(endpoints[i,1],endpoints[i,-1])for i in range(len(G))]
    assert all(0<lo<hi for lo,hi in box)
    print('case',h,'lists',len(tests),'loss numerator / 1000',worst)
    print('lengths / 1000',*box)
    return box

def corner(G,load,Y):
    # p_i = (pi/6)*q_i/den, ground p_7=0.  Y=1000*x.
    a=[[0]*8 for _ in range(8)]
    for y,(i,j)in zip(Y,G):
        a[i][i]+=y;a[j][j]+=y
        a[i][j]-=y;a[j][i]-=y
    a=[v[:7]+[1000*e]for v,e in zip(a[:7],load)]
    d=1
    for t in range(6):
        p=a[t][t];assert p>0
        for i in range(t+1,7):
            c=a[i][t]
            for j in range(t+1,8):
                v=p*a[i][j]-c*a[t][j]
                assert v%d==0
                a[i][j]=v//d
        d=p
    den=a[6][6];assert den>0
    q=[0]*8
    for i in range(6,-1,-1):
        v=den*a[i][7]-sum(a[i][j]*q[j] for j in range(i+1,7))
        q[i]=v//a[i][i]
    # The actual check does not need to trust the proposal above.
    check=[0]*8
    for y,(i,j) in zip(Y,G):
        w=y*(q[i]-q[j])
        check[i]+=w;check[j]-=w
    assert q[7]==0 and check==[1000*den*t for t in load]
    return max(q)-min(q),den

def check(h):
    c,G,load=incidence(h)
    box=bounds(h,c,G)
    m,d,count=0,1,0
    for Y in product(*box):
        v,t=corner(G,load,Y)
        if m*t<v*d:m,d=v,t
        count+=1
    assert count==2**len(G)
    # pi < 355/113. Print an upper endpoint in millionths.
    limit=-((-355*m*10**6)//(113*d*6))
    print('load / (pi/6)',*load,'corners',count,'span upper / 10^6',limit)
    assert limit<2116000

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    # Machin's formula, alternating upper and lower truncations.
    atan=lambda q,n:sum(F((-1)**i,(2*i+1)*q**(2*i+1))for i in range(n))
    assert 16*atan(5,7)-4*atan(239,2)<F(355,113)
    assert F(905,1000)**2<F(82,100) and 4026*1000<2116*1905
    for h in range(3):check(h)
    print('PASS: signed length tests, all conductance corners and pressure spans.')
