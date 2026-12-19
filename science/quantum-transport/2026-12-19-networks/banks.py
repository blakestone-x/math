"""Rational-containment quadrature of switch moments. Standard library only."""
from fractions import Fraction as F
from math import prod
from circuit import preconditioner, mag, box, Box, benchmark
from pathlib import Path
import json

if not __debug__:
    raise RuntimeError("Assertions required")

# Chebyshev-like integers. Only their rational moments and absolute weights matter.
NX=10000
NODES=(-9985, -9923, -9812, -9651, -9442, -9187, -8885, -8540, -8151, -7723, -7255,
       -6752, -6215, -5647, -5051, -4429, -3786, -3124, -2446, -1756, -1057, -353,
       353, 1057, 1756, 2446, 3124, 3786, 4429, 5051, 5647, 6215, 6752,
       7255, 7723, 8151, 8540, 8885, 9187, 9442, 9651, 9812, 9923, 9985)
S=10**36
S2=S*S
N=len(NODES)
PAIRS=((0,2),(0,3),(1,2),(1,3),(2,3))
PAIRS+=((1,2),)  # Internal exchange on each orthogonal channel.
R=100000
T=10**15

def rule():
    # Integrate the cardinal polynomial exactly on [-1,1], then round down.
    weights=[]
    for xi in NODES:
        p=[1]
        denom=1
        for xj in NODES:
            if xj!=xi:
                p=[a*NX-b*xj for a,b in zip([0]+p,p+[0])]
                denom*=xi-xj
        weights.append(sum(F(2*t,(j+1)*denom) for j,t in enumerate(p) if j%2==0))
    for j in range(N):
        assert sum(w*t**j for w,t in zip(weights,NODES))==(F(2*NX**j,j+1) if j%2==0 else 0)
    assert all(w>0 for w in weights)
    return [(w*S).__floor__() for w in weights]

WEIGHTS=rule()

def fermi(y,q):
    # y/q is the logit. Approximate the exponential on [0,1], then square.
    a=abs(y)
    assert a<=128*q
    e=t=S
    for k in range(1,36):
        t=t*a//(k*128*q)
        e+=t
        if not t:
            break
    for k in range(7):
        e=e*e//S
    b=S2//(S+e)
    return b if y>=0 else S-b


def integral(profiles, states):
    # Six edge profiles. For each use two current and six derivative moments.
    total=[[0]*8 for _ in PAIRS]
    count=0
    def safe(c,h,q):
        r=4*h
        if r>q:return False
        for p,z,g in profiles:
            a=A=g
            b=B=R
            for pi,zi in zip(p,z):
                t=abs(c*R-q*zi)
                v=abs(c*R-q*pi)
                a*=t
                b*=v
                A*=t+r*R
                B*=v+r*R
            if 4*(A*A+B*B)>7*(a*a+b*b):return False
        return True
    def panel(c,h,q):
        nonlocal count
        if not safe(c,h,q):
            panel(2*c-h,h,2*q)
            panel(2*c+h,h,2*q)
            return
        count+=1
        m=NX*q
        sums=[[0]*8 for _ in PAIRS]
        for t,W in zip(NODES,WEIGHTS):
            x=NX*c+h*t
            vals=[]
            for p,z,g in profiles:
                a=g*prod(R*x-i*m for i in z)
                b=R*prod(R*x-i*m for i in p)
                vals.append(S*a*a//(a*a+b*b))
            s,w,u=vals
            prob=(s,S-s,(S-s)*w//S,s*w//S,s*(S-s)*(S-w)//S2,u)
            y=[fermi(m*a+x*b,m*T) for a,b in states]
            d=[a*(S-a)//S for a in y]
            for v,(i,j),b in zip(prob,PAIRS,sums):
                k=W*v
                a=k*(y[i]-y[j])
                b[0]+=a
                b[1]+=a*x
                for t,z in ((2,i),(5,j)):
                    a=k*d[z]
                    b[t]+=a
                    b[t+1]+=a*x
                    b[t+2]+=a*x*x
        for b,v in zip(total,sums):
            for j,e in enumerate((0,1,0,1,2,0,1,2)):
                b[j]+=h*v[j]//(q*S2*m**e)
    panel(0,112,1)
    assert count<100000
    e=F(1,10**15)
    return [[Box(F(z,S)-e,F(z,S)+e) for z in b] for b in total],count

def scaled(z,s):
    t=F(z)*s
    assert t.denominator==1
    return int(t)

def distinct(profiles):
    # Work modulo the prime 1009 to prove squarefreeness over the rationals.
    p=1009
    assert all(p%k for k in range(2,32))
    def product(a,b):
        c=[0]*(len(a)+len(b)-1)
        for i,x in enumerate(a):
            for j,y in enumerate(b):
                c[i+j]=(c[i+j]+x*y)%p
        return c
    def poly(g,y):
        a=[g]
        for z in y:
            a=product(a,[-z,R])
        return product(a,a)
    P=[1]
    for u,v,g in profiles:
        P=product(P,[(a+b)%p for a,b in zip(poly(g,v),poly(R,u),strict=True)])
    assert P[-1]
    D=[(i*t)%p for i,t in enumerate(P)][1:]
    assert D[-1]
    while D:
        while len(P)>=len(D):
            a=P[-1]*pow(D[-1],-1,p)
            for i in range(-len(D),0):
                P[i]=(P[i]-a*D[i])%p
            while P and not P[-1]:
                P.pop()
        P,D=D,P
    return len(P)==1

def check(row):
    m=row['m']
    assert type(m)==int and m>=2
    y=list(map(F,row['state']))
    v,a,b,d,f=y
    states=[(v,F(1,2)),(a,b),(d,f),(v,F(1))]
    r=F(1,10**11)
    assert all(0<z-r and z+r<3 for z in (a,d,v))
    assert F(1,2)<f-r<f+r<b-r<b+r<1
    profiles=[]
    for key in 'swu':
        p,z,g=row[key]
        assert g>0 and len(p)==len(z)>0 and not set(p)&set(z)
        profiles.append(([scaled(i,R) for i in p],[scaled(i,R) for i in z],scaled(g,R)))
    assert distinct(profiles)
    values,count=integral(profiles,[(scaled(a,T),scaled(b,T)) for a,b in states])
    N=[[box(0),box(0)] for _ in states]
    D=[[[box(0)]*5 for _ in range(2)] for _ in states]
    for h,((i,j),q) in enumerate(zip(PAIRS,values)):
        copies=m-1 if h==5 else 1
        for l in (0,1):
            N[i][l]+=q[l]*copies
            N[j][l]-=q[l]*copies
            for k,t,sgn in ((i,2,-copies),(j,5,copies)):
                col=0 if k in (0,3) else 2*k-1
                for u in range(2 if col else 1):
                    z=q[t+l+u]*sgn
                    D[i][l][col+u]+=z
                    D[j][l][col+u]-=z
    P,Q=benchmark()
    a,b=N[0]
    G=[2*v*a+b-Q]+N[1]+N[2]
    J=[[2*v*z+w for z,w in zip(*D[0])]]+D[1]+D[2]
    J[0][0]+=2*a
    A=preconditioner(J)
    norm=max(sum(map(abs,row)) for row in A)
    contraction=max(sum(mag(box(int(i==j))-sum(t*z for t,z in zip(u,col)))
                        for j,col in enumerate(zip(*J))) for i,u in enumerate(A))
    assert contraction+norm*50000*m*r<F(1,10)
    assert norm*max(map(mag,G))<r/2, (float(norm),float(max(map(mag,G))))
    power=v*a+Box(-2000*r,2000*r)
    gain=100*(power/P-1)
    assert gain.lo>F(row['gain'])
    s,w,u=(len(p) for p,z,g in profiles)
    print('probes',2*m,'degrees',s,w,u,'distinct poles',s+w+u,'determinant',2*s+w+(m-1)*u,
          'panels',count,'P >','0.'+str((power.lo*10**9).__floor__()),'gain >',row['gain'],'%',flush=True)

if __name__=='__main__':
    for row in json.loads(Path(__file__).with_name('banks.json').read_text(),parse_float=F):
        check(row)
