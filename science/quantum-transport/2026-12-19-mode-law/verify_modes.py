"""Exact arithmetic regression tests. These finite cases do not certify the continuum."""
from collections import Counter
from fractions import Fraction as Q
from itertools import product


def cls(u,s):
    if u>=0 and u+s>=0:return "G"
    if s<0 and abs(u)<=-s:return "N"
    if s>0 and u<0 and -u<=2*s:return "P"
    assert u<0 and u<=s<=-u/2
    return "D"

def test(u,s,v,r):
    large=max(abs(u),abs(v))>=Q(3,4)
    if large:
        if abs(v)>abs(u):u,v,s,r=v,u,r,s
        i,j='D','G'
    else:i,j=cls(u,s),cls(v,r)
    if 'DNPG'.index(i)>'DNPG'.index(j) or (i==j=='D' and -u<-v):
        u,s,v,r,i,j=v,r,u,s,j,i
    d,e,D=1-s,1-r,1-s-r
    label=i+j
    if i=='D':
        a,b=-u,v
        if b>=a and not large and b+r>=0:
            z=(b-a)/D
            c=(1-z/2)/(a-s*z/2)
            params=(c*u,c*s,0,0)
            label+=' interpolate'
        else:
            c=1+Q(3,4)/a
            params=(c*u,c*s,v-max(0,r),r)
            label='large' if large else label+' discount'
    elif label=='NN' or label=='NG':
        params=(min(2*u,0),-1,min(2*v,0) if j=='N' else 0,-1 if j=='N' else 0)
    elif label=='NP':
        params=(min(0,2*u),-1,-1,1)
    elif label=='PP':
        g=lambda x:(5*x+2*x*x+x**3)/(1+2*x+5*x*x)
        z=(1+g(s)-g(r))/2
        params=(-z,z,z-1,1-z)
    elif label=='PG':
        params=(-1,1,0,0)
    elif label=='GG':
        params=(0,0,0,0)
    else:
        raise ValueError(label)
    x,y,p,q=params
    def cap(d,u,x,y):
        if y==1:
            assert x==-1
            return Q(0)
        assert y<1
        return abs(d*(1+x)-(1-y)*u)**3/(d*(1-y))**2
    def cost(u,s,x,y):
        if y==0:
            assert u*x>=0 and x*s==0
            return Q(0)
        assert y*s>0
        return abs(x*s-u*y)**3/(s*y)**2
    A=cap(d,u,x,y)
    B=cap(e,v,p,q)
    W=cap(D,u+v,x+p,y+q)
    C=cost(u,s,x,y)+cost(v,r,p,q)
    assert A+cost(u,s,x,y)<=1 and B+cost(v,r,p,q)<=1,(u,s,v,r,label,params,A,B,W,C)
    if label=='GG':
        rhs=1+2*W
        if u+v>D:assert max(A,B)+W<=1
    else:
        rhs=1+A+B+2*W+C
    assert rhs<=3 and W<=1,(u,s,v,r,label,params,rhs,A,B,W,C)
    return label,rhs


def lower(h,m,a,b):
    """Check the six-band leading balances and simultaneous window capacity."""
    p,q=min(h,a),min(h,b)
    R=Q(p,q)
    e=Q(1,1000)
    # Orientation H,A,B,C. H is the smaller lead for the staggered data.
    lines=[(0,0),(e,e**2),(2*e,-R*e**2),(1,0)]
    modes=[m,a,b,h]
    bridge=-p/(2+R)
    edges=[
        (0,3,m,m),
        (1,3,(1-e)*p,p),
        (2,3,(1-2*e)*q,q),
        (0,1,(1-e)*p+bridge,1),
        (0,2,(1-2*e)*q-bridge,1),
        (1,2,bridge,1)
    ]
    centers=set()
    I=[Q(0)]*4
    E=[Q(0)]*4
    for i,j,J,n in edges:
        assert 0<n<=min(modes[i],modes[j]) and J
        slope=lines[j][0]-lines[i][0]
        assert slope>0
        z=Q(lines[i][1]-lines[j][1],slope)
        centers.add(z)
        I[i]+=J
        I[j]-=J
        E[i]+=J*z
        E[j]-=J*z
    assert len(centers)==6
    assert I[1:3]==[0,0] and all(x==0 for x in E)
    assert I[0]==m+(1-e)*p+(1-2*e)*q
    r=min(h-m,b-a)
    assert m+r<=h and a+r<=b
    assert m+a+r==min(h+a,m+b)


def main():
    if not __debug__:
        raise RuntimeError("Enable Python assertions")
    counts=Counter()
    offsets=[Q(x,16) for x in range(-12,13)]+[Q(-9),Q(9)]
    slopes=[Q(x,16) for x in range(-4,5)]
    for u,s,v,r in product(offsets,slopes,offsets,slopes):
        if abs(s)+abs(r)<=Q(1,4):
            label,_=test(u,s,v,r)
            counts[label]+=1
    print("PASS",sum(counts.values()),"exact local price tests")
    for k in sorted(counts):
        print(k,counts[k])
    n=0
    for h,m,a,b in product(range(1,10),repeat=4):
        if h>=m and b>=a:
            lower(h,m,a,b)
            n+=1
    print("PASS",n,"exact lower balance and capacity tests")


if __name__=='__main__':
    main()
