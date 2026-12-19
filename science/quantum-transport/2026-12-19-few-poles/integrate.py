"""Rational-containment quadrature of switch moments. Standard library only."""
from fractions import Fraction as F
from math import lcm,prod
from functools import cache
from itertools import pairwise

if not __debug__:
    raise RuntimeError("Assertions required")

# Chebyshev-like integers. Only their rational moments and absolute weights matter.
NX=10000
NODES=(-9986,-9870,-9638,-9280,-8819,-8241,-7557,-6788,
       -5929,-5000,-4000,-2960,-1880,-800,800,1880,2960,4000,
       5000,5929,6788,7557,8241,8819,9280,9638,9870,9986)
S=10**36
S2=S*S
S3=S**3
N=len(NODES)
PAIRS=((0,2),(0,3),(1,2),(1,3),(2,3))
# Moment channels: two difference moments and three derivative moments per incident probe.
CH=[(k,-1) for k in range(5)]+[(k,i) for k,pair in enumerate(PAIRS) for i in pair if i in (1,2)]
CH+=[(j,-1) for j in range(5,11)]+[(5,1),(5,2)]
ALL=PAIRS+((0,1),)
CLASSES=[2 if i<0 else 3 for k,i in CH]
COUNT=sum(CLASSES)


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


def safe(c,r,q,profiles):
    # Disk center c/q and radius r/q. Both gates bounded by 7 on this disk.
    if r>q:
        return False
    for P,Z,g in profiles:
        a0=am=g
        b0=bm=1000
        for p,z in zip(P,Z,strict=True):
            u=abs(1000*c-z*q)
            t=abs(1000*c-p*q)
            a0*=u
            am*=u+1000*r
            b0*=t
            bm*=t+1000*r
        if 4*(am*am+bm*bm)>7*(a0*a0+b0*b0):
            return False
    return True


def gate(x,q,P,Z,g):
    a=g*prod(1000*x-q*z for z in Z)
    b=1000*prod(1000*x-q*p for p in P)
    return S*a*a//(a*a+b*b)


def panel(c,h,q,profiles,states,values,counters):
    if not safe(c,4*h,q,profiles):
        panel(2*c-h,h,2*q,profiles,states,values,counters)
        panel(2*c+h,h,2*q,profiles,states,values,counters)
        return
    counters[0]+=1
    m=NX*q
    total=[0]*COUNT
    for node,weight in zip(NODES,WEIGHTS):
        x=NX*c+h*node
        s=gate(x,m,*profiles[0])
        w=gate(x,m,*profiles[1])
        t=(s,S-s,(S-s)*w//S,s*w//S,s*(S-s)*(S-w)//S2)+(S,)*6
        f=[fermi(a*m+b*x,m*10**8) for a,b in states]
        deriv=(0,f[1]*(S-f[1])//S,f[2]*(S-f[2])//S,0)
        j=0
        for k,i in CH:
            if i<0:
                u,v=PAIRS[k] if k<5 else ALL[k-5]
                y=weight*t[k]*(f[u]-f[v])
            else:
                y=weight*t[k]*deriv[i]
            total[j]+=y
            total[j+1]+=y*x
            j+=2
            if i>=0:
                total[j]+=y*x*x
                j+=1
    j=0
    for degree in CLASSES:
        divisor=S2*q
        for k in range(degree):
            values[j]+=h*total[j]//divisor
            divisor*=m
            j+=1


def integers(t,factor):
    assert (t*factor).denominator==1
    return int(t*factor)


def quad(cuts,row,counters):
    profiles=[]
    for key in ('s','w'):
        p,z,g=row[key]
        assert g>0 and len(p)==len(z) and not set(p)&set(z)
        profiles.append(([integers(t,1000) for t in p],
                         [integers(t,1000) for t in z],integers(g,1000)))
    states=[(integers(a,10**8),integers(b,10**8)) for a,b in row['states']]
    for L,U in pairwise(cuts):
        q=lcm(L.denominator,U.denominator)
        a,b=int(q*L),int(q*U)
        values=[0]*COUNT
        panel(a+b,b-a,2*q,profiles,states,values,counters)
        j=0
        result={}
        for ch,m in zip(CH,CLASSES):
            result[ch]=[F(v,S) for v in values[j:j+m]]
            j+=m
        yield L,U,result
