"""A uniform affine loss for two and three distinct probe states.

Use the sibling contacts paper and its certificate. Only the scalar root
proposals use floating point. Exact rational sign checks bracket each one.
"""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
from math import exp, floor, isqrt
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError("Enable assertions")
contacts=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'2026-12-19-contacts'
sys.path.insert(0,str(contacts))
import envelope as E

Q0=10**7
U=10**14
S=10**6
T=10**16
assert E.R%Q0==0 and S==E.S

@lru_cache(maxsize=40000)
def occ(a):
    # a in units of 1e-7, occupancy interval in units of 1/U.
    l,h,_,_=E.expon(a*(E.R//Q0))
    low=U*E.U//(E.U+h)
    high=-((-U*E.U)//(E.U+l))
    assert 0<=low<=high<=U
    return low,high

def density(a):
    f,g=occ(abs(a))
    assert f*2<=U
    return f*(U-f)

@lru_cache(maxsize=40000)
def root(a,u,m):
    # Return an interval in units of 1e-7 for the maximizing logit.
    # m is in millionths, u scaled by 1e13.
    A=a/Q0
    f=1/(1+exp(A))
    delta=(u/m-a)/Q0
    t=delta/2
    for j in range(14):
        l=(1-f)*exp(t)
        r=f*exp(-t)
        t-=(t+l-r+2*f-1-delta)/(1+l+r)
    z=floor((A+t)*Q0)
    fa,Fa=occ(a)
    def sign(k):
        y,Y=occ(k)
        p=m*k-u
        lower=min(p*y*(U-Y),p*Y*(U-y))+m*Q0*U*(fa-Y)
        upper=max(p*y*(U-Y),p*Y*(U-y))+m*Q0*U*(Fa-y)
        return (lower>0)-(upper<0)
    assert sign(z-1)<0<sign(z+2)
    return z-1,z+2

def bounds(lead,x0,x1,v0,v1,params):
    l,m,s,r=params
    def corner(x,v):
        a=(x+v)//2 if lead else x
        assert (x+v)%2==0
        u=((S-l)*v-l*x if lead else 0)-r*Q0-s*x
        return a,root(a,u,m)
    a,(L,_)=corner(x0,v0)
    b,(_,H)=corner(x1,v1)
    assert a<=b and L<=H
    p=max(abs(L),abs(H))
    gmin=density(max(abs(a),abs(b)))
    factor=m*(U+2*isqrt(gmin))
    # Maximum radius required for the penalty, with each radius in 1e-7.
    radii=[500000,1000000,2000000,3000000,4000000,5000000]
    dist=max(0,L-b,a-H)
    opts=[]
    for radius in radii:
        c=T*factor*density(p+radius)//(2*S*U**3)
        assert c>0
        d=c*min(radius,dist)**2//Q0**2
        opts.append((radius,c,d))
    return L,H,opts

def penalty(x0,x1,v0,v1,params,steps):
    rows=[]
    gap_lo=0
    gap_hi=0
    a,b,c=steps
    weights=[c-b,a-c,b-a]
    for x,w in zip(steps,weights):
        low=x+x0
        high=x+x1
        assert high<v0
        row=[]
        for lead in (True,False):
            l,h,opt=bounds(lead,low,high,v0,v1,params)
            gap_lo+=min(l*w,h*w)
            gap_hi+=max(l*w,h*w)
            row.append((l,h,opt))
        rows.append(row)
    margin=max(0,gap_lo,-gap_hi)
    if margin==0:return 0
    best=0
    for target in [T*j//10**6 for j in (140,120,100,90,80,70,60,50,40,30,20,10,5)]:
        if target<=best:break
        den=0
        minimum=target
        for w,((a,b,t),(l,h,u)) in zip(weights,rows):
            R,C,D=next((p for p in t if p[2]>=target),t[-1])
            r,c,d=next((p for p in u if p[2]>=target),u[-1])
            if max(a-h,l-b)<=R+r:
                minimum=0
                break
            den+=-(-(w*w*T)//C)-(-(w*w*T)//c)
            minimum=min(minimum,D,d)
        if minimum:
            best=max(best,min(minimum,T*margin**2//(Q0**2*den)))
    return best

def block(lo,hi,params,n=200):
    l,m,s,r=params
    assert 0<m and s+l<0 and 0<=l<S//5 and s<0
    v0=lo*(Q0//1000)
    v1=hi*(Q0//1000)
    steps=[-8*Q0,-21*Q0//10,Q0//2]
    total=Q(0)
    assert 2*Q0%n==0 and all(b-a>=2*Q0 for a,b in zip(steps,steps[1:]))
    for i in range(n):
        l=-Q0+i*(2*Q0//n)
        h=l+2*Q0//n
        total+=Q(h-l,Q0*T)*penalty(l,h,v0,v1,params,steps)
    return total


def prep(lead,steps,x0,x1,v0,v1,params):
    ans=[]
    for x in steps:
        low,high=x+x0,x+x1
        assert high<v0
        data=bounds(lead,low,high,v0,v1,params)
        ans.append((x,*data))
    return ans

def select(rows,t):
    new=[]
    for x,l,h,opt in rows:
        k=next((c for r,c,d in opt if d>=t),None)
        if k is not None:
            new.append((x,l,h,k))
    return new

def linear(triple):
    a,b,c=triple
    weights=[c[0]-b[0],a[0]-c[0],b[0]-a[0]]
    margin=den=0
    for w,(x,l,h,k) in zip(weights,triple):
        margin+=min(l*w,h*w)
        den+=-(-(w*w*T)//k)
    if margin<=0:
        margin=-sum(max(l*w,h*w) for w,(x,l,h,k) in zip(weights,triple))
    return T*max(0,margin)**2//(Q0**2*den)

def line(rows):
    # A linear dependence obtained by projection of the center values.
    a=b=d=u=v=0
    for x,l,h,k in rows:
        a+=k
        b+=k*x
        d+=k*x*x
        u+=k*(l+h)
        v+=k*(l+h)*x
    c=d*a-b*b
    e=d*u-b*v
    f=a*v-b*u
    weights=[k*((l+h)*c-e-f*x) for x,l,h,k in rows]
    assert sum(weights)==sum(w*t[0] for w,t in zip(weights,rows))==0
    margin=sum(min(w*l,w*h) for w,(x,l,h,k) in zip(weights,rows))
    den=sum(-(-(w*w*T)//k) for w,(x,l,h,k) in zip(weights,rows))
    return T*max(0,margin)**2//(Q0**2*den) if den else 0

def three_loss(h,c,target):
    H=select(h,target)
    C=select(c,target)
    if min(len(H),len(C))<4:return 0
    pair=min(line(H),min(line(C[:i]+C[i+1:]) for i in range(len(C))))
    if pair==0:return 0
    mixed=min(linear((i,j,k)) for a,b in ((H,C),(C,H))
                       for i,j in combinations(a,2) for k in b)
    return min(target,pair,mixed)

def blocks3(lo,hi,params,n=1000):
    l,m,s,r=params
    assert 0<m and s+l<0 and 0<=l<S//5 and s<0
    v0=lo*(Q0//1000)
    v1=hi*(Q0//1000)
    hot=[q*Q0//10 for q in [-135,-115,-95,-75,-55,-35,-15,5]]
    cold=[q*Q0 for q in [-8,-6,-4,-2,0]]
    total=Q(0)
    assert 2*Q0%n==0
    for seq in (hot,cold):
        assert all(b-a>=2*Q0 for a,b in zip(seq,seq[1:]))
    for i in range(n):
        l=-Q0+i*(2*Q0//n)
        h=l+2*Q0//n
        H=prep(True,hot,l,h,v0,v1,params)
        C=prep(False,cold,l,h,v0,v1,params)
        best=three_loss(H,C,8*T//10**6)
        total+=Q(h-l,Q0*T)*best
    return total

if __name__=='__main__':
    E.direct()
    two=Q('0.43154')
    three=Q('0.43162')
    high=E.upper(0,0,(0,1550000,-S,0),25)[0]+Q('0.015')
    assert high<two
    print("High bias",float(high),flush=True)
    left=0
    worst2=worst3=high
    for row in (contacts/'prices.txt').read_text().splitlines():
        a,b,n,*params=map(int,row.split())
        assert a==left<b<=6000 and n>1 and Q(b-a,1000)+Q(1,n)<2
        assert E.R%(2*n)==0
        base=E.upper(a,b,params,n)[0]
        loss2=block(a,b,params) if base>=two else Q(0)
        loss3=blocks3(a,b,params) if base>=three else Q(0)
        bound2=base-loss2
        bound3=base-loss3
        print(a,b,n,*[f"{float(x):.11f}" for x in
                      (base,loss2,loss3,bound2,bound3)],flush=True)
        assert bound2<two and bound3<three
        worst2=max(worst2,bound2)
        worst3=max(worst3,bound3)
        left=b
    assert left==6000
    print("Largest bounds",float(worst2),float(worst3))
