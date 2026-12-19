"""Exact integer certificate for radial dissipation at the matched optimum."""
from argparse import ArgumentParser
from fractions import Fraction
from itertools import product
from pathlib import Path

if not __debug__:
    raise RuntimeError("Run Python without -O.")

# Units for angular and radial coordinates, logit, occupation, and energy.
P = 1024
Z = 10**4
G = 10**8
X = 100
H = P*X       # p+q*x
M = P*H       # t*(p+q*x)
T = 4*P       # beginning of the unbounded radial interval
K = 12*Z
CENTER = [(119473,87075),(165639,52779)]  # scaled lower endpoints, 10^5


def root_checks(root):
    """Check enclosures at every corner of the certified local root box."""
    radius = Fraction(1,10**19)
    rows = [Fraction(x) for x in root.read_text().split()]
    assert len(rows)==12
    ranges = [(w-radius,w+radius) for w in rows]
    for v,a,b,d,e,A,B,C,D,lam,z,t in product(*ranges):
        for (u,w), (i,j) in zip([(a,b),(d,e)],CENTER):
            assert i<10**5*u<i+1 and j<10**5*w<j+1
        assert B>0 and B>D and 0<lam<-D and Fraction(1,2)<e<b<1
        assert -270 < -100*A/B < 100*(v-a)/(b-1) < -247
        assert -523 < 100*(C-v*(1-2*lam))/(-lam-D) < 100*(v-d)/(e-Fraction(1,2)) < -511
        assert 18<100*z<134
        assert 134<100*(a-d)/(e-b)<100*(C-A)/(B-D)<515
        assert 16<t<17
    print("Root coordinates and fixed intervals enclosed.")


def table():
    """Scaled lower bounds on F(i/Z), errors at most 2/G."""
    q = lo = hi = 10**21
    term = value = Fraction(1)
    for j in range(1,8):
        term *= -Fraction(1,Z*j)
        value += term
    r = int(value*q)
    assert value-term < Fraction(r+1,q)
    F = []
    for _ in range(K+1):
        u = G*lo//(q+lo)
        assert (u+2)*(q+hi)>=G*hi
        F.append(u)
        lo = lo*r//q
        hi = (hi*(r+1)+q-1)//q
    return F


FERMI = table()


def fmin(x):
    assert abs(x)<=K
    return FERMI[x] if x>=0 else G-FERMI[-x]-2


def fmax(x):
    return fmin(x)+2


def gmin(x):
    assert abs(x)<=K
    y = FERMI[abs(x)]
    return y*(G-y)//G


def gmax(x):
    """Upper bound for g on [x,infinity) in grid coordinates."""
    return gmin(max(0,x))+4


def logit(i,x):
    """Enclose reference logit on [x/X,(x+1)/X] at scale Z."""
    a,b = CENTER[i]
    c = (a*X+x*(b+(x<0)))//(10*X)
    d = -(-((a+1)*X+(x+1)*(b+(x+1>0)))//(10*X))
    assert -K<c<d<K
    return c,d


def data(i):
    exterior = []
    internal = []
    for x in range(-12*X,18):
        if (-270 if not i else -523)<=x<(-247 if not i else -511):
            continue
        a,b = logit(i,x)
        exterior.append((x,gmin(max(abs(a),abs(b))),G-fmin(b),fmax(a)))
    for x in range(134,515):
        a,b = logit(0,x)
        c,d = logit(1,x)
        assert a>0 and c>0
        R = max(0,fmax(c)-fmin(b))
        r = max(0,b-c)
        internal.append((x,c,gmax(c),R,r,a+c))
    return exterior,internal


def check(i,face,left,right,u,v,large,dat):
    """Compare the normalized contact and internal integrals on one box."""
    exterior,internal = dat
    if face==0:
        p=r=P
        q,s=left,right
    elif face==1:
        p=r=-P
        q,s=left,right
    elif face==2:
        q=s=P
        p,r=left,right
    else:
        assert face==3
        q=s=-P
        p,r=left,right
    assert -P<=left<right<=P and 0<=u<=v<=T
    assert not large or u==v==T
    p*=X
    r*=X
    # Both integrals are accumulated at scale X*H^2*G.
    total=0
    for x,g,c,d in exterior:
        low=p+min(q*x,s*x)+min(q,0)
        high=r+max(q*x,s*x)+max(s,0)
        if low>0:
            k=low
        elif high<0:
            k=-high
            c=d
        else:
            continue
        n=k*v
        m=2*M+n
        score=k*k*g
        total+=min(score,score*m*G*M//(2*M*M*G+c*n*m))
    fee=0
    for x,b,g,R,a,m in internal:
        pos=max(0,r+s*x+max(s,0))
        neg=max(0,-p-q*x-min(q,0))
        if i==1:
            if not large and neg*v*Z<=m*M:
                continue
            fee+=R*neg*M//u+1 if u else R*neg**2*Z//m+1
            continue
        if large:
            cost=R*pos*M//u+1
            ncost=a*a*M*M*G//(16*u*u*Z*Z)+1
        else:
            cost=pos*pos*g//4+1
            ncost=neg*neg*gmax(b-(neg*v*Z+M-1)//M)//4+1
            if u:
                cost=min(cost,R*pos*M//u+1)
                ncost=min(ncost,a*a*M*M*G//(16*u*u*Z*Z)+1)
        fee+=max(cost,ncost)
    return total-fee


def verify(i,face,left,right,u,v,large,dat):
    margin=check(i,face,left,right,u,v,large,dat)
    if 20*margin>=X*H*H*G:
        return 1,margin
    if right-left>=v-u and right-left>1:
        mid=(left+right)//2
        n,m=verify(i,face,left,mid,u,v,large,dat)
        a,b=verify(i,face,mid,right,u,v,large,dat)
    else:
        assert v-u>1
        mid=(u+v)//2
        n,m=verify(i,face,left,right,u,mid,large,dat)
        a,b=verify(i,face,left,right,mid,v,large,dat)
    return n+a,min(m,b)


def main():
    parser=ArgumentParser(description=__doc__)
    default=Path(__file__).resolve().parent.parent/"2026-12-19-local"/"root.txt"
    parser.add_argument("--root",type=Path,default=default)
    root_checks(parser.parse_args().root)
    count=0
    minimum=None
    print("Probe, face, bounded boxes, unbounded boxes, least margin rounded down to 1e-6")
    scale=X*H*H*G
    for i in range(2):
        dat=data(i)
        for face in range(4):
            n,m=verify(i,face,-P,P,0,T,False,dat)
            a,b=verify(i,face,-P,P,T,T,True,dat)
            count+=n+a
            lower=min(m,b)
            minimum=lower if minimum is None else min(minimum,lower)
            print("AB"[i],face,n,a,10**6*lower//scale)
    assert 20*minimum>=scale
    print("Accepted",count,"boxes. Smallest numerator",minimum,"scale",scale)
    print("Dissipation coefficient 1/20 verified.")


if __name__=="__main__":
    main()
