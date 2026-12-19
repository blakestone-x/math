"""Rational-containment quadrature of switch moments. Standard library only."""
from fractions import Fraction as F
from math import lcm,prod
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
ALL=PAIRS+((0,1),)
ROOT_SCALE=10**11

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


def safe(c,r,q,profiles,roots):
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
    for group in roots:
        for a,b in group:
            d=abs(c*ROOT_SCALE-a*q)
            H=r*ROOT_SCALE
            if 4*(2*d*H+H*H)>3*(d*d+(b*q)**2):
                return False
    return True


def gate(x,q,P,Z,g):
    if not P: return S,0
    a=g*prod(1000*x-q*z for z in Z)
    b=1000*prod(1000*x-q*p for p in P)
    return S*a*a//(a*a+b*b), 2*S*a*b//(a*a+b*b)


def parameters(x,m,group):
    # The two signed angular derivatives for each pole, up to a fixed sign.
    # The last column represents the half-difference of constant phase shifts.
    out=[]
    for a,b in group:
        X=x*ROOT_SCALE-a*m
        Y=b*m
        den=X*X+Y*Y
        out.extend((S*Y*Y//den,S*X*Y//den))
    out.append(S)
    return out


def channels(roots):
    # Label, node (-1 for center), edge. For a product t=u*v include u and v.
    table=[]
    for e,(a,b) in enumerate(ALL):
        labels=["one"] if e==5 else ["one","t"]
        if 2<=e<5:
            labels.extend(("u","v"))
        for i in (-1,a,b):
            if i not in (0,3):
                table.extend((label,i,e) for label in labels)
        if e<5:
            for branch in range(1+(e>=2)):
                table.extend(((branch,k),-1,e) for k in range(2*len(roots[branch])+1))
    return table


def panel(c,h,q,profiles,states,values,counters,table,roots):
    if not safe(c,4*h,q,profiles,roots):
        panel(2*c-h,h,2*q,profiles,states,values,counters,table,roots)
        panel(2*c+h,h,2*q,profiles,states,values,counters,table,roots)
        return
    counters[0]+=1
    m=NX*q
    total=[0]*len(values)
    for node,weight in zip(NODES,WEIGHTS):
        x=NX*c+h*node
        s,ds=gate(x,m,*profiles[0])
        w,dw=gate(x,m,*profiles[1])
        u=(s,S-s,S-s,s,s*(S-s)//S)
        v=(S,S,w,w,S-w)
        t=[a*b//S for a,b in zip(u,v)]
        # u' and v' in the half-difference angles.
        du=(ds,-ds,-ds,ds,(S-2*s)*ds//S)
        dv=(0,0,dw,dw,-dw)
        data={"one":(S,)*6,"u":u,"v":v,"t":t}
        for j,d in enumerate(([a*b//S for a,b in zip(du,v)],
                              [a*b//S for a,b in zip(u,dv)])):
            for k,dt in enumerate(parameters(x,m,roots[j])):
                data[j,k]=[a*dt//S for a in d]
        f=[fermi(a*m+b*x,m*10**8) for a,b in states]
        g={-1:[weight*(f[a]-f[b]) for a,b in ALL]}
        for i in (1,2):
            g[i]=[weight*(f[i]*(S-f[i])//S)]*6
        j=0
        for label,i,e in table:
            y=data[label][e]*g[i][e]
            total[j]+=y
            total[j+1]+=y*x
            j+=2
            if i>=0:
                total[j]+=y*x*x
                j+=1
    j=0
    for label,i,e in table:
        divisor=S2*q
        for k in range(2+(i>=0)):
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
        assert ((g>0 and len(p)) or (key=="w" and not p and g==0)) and len(p)==len(z) and not set(p)&set(z)
        profiles.append(([integers(t,1000) for t in p],
                         [integers(t,1000) for t in z],integers(g,1000)))
    states=[(integers(a,10**8),integers(b,10**8)) for a,b in row['states']]
    roots=[[(integers(a,ROOT_SCALE),integers(abs(b),ROOT_SCALE)) for a,b in group]
           for group in row["root_centers"]]
    table=channels(roots)
    count=sum(2+(i>=0) for label,i,e in table)
    for L,U in pairwise(cuts):
        q=lcm(L.denominator,U.denominator)
        a,b=int(q*L),int(q*U)
        values=[0]*count
        panel(a+b,b-a,2*q,profiles,states,values,counters,table,roots)
        j=0
        result={}
        for ch in table:
            m=2+(ch[1]>=0)
            result[ch]=[F(v,S) for v in values[j:j+m]]
            j+=m
        yield L,U,result
