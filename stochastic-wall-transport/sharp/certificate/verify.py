"""Rigorous bounds by integer polynomial integration and downward Schur elimination."""
from fractions import Fraction as F
from math import comb,lcm,isqrt
import json
from pathlib import Path

def mul(a,b):
    c=[0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b): c[i+j]+=x*y
    return c
def lin(a,b):
    return [sum(x*y for x,y in zip(a,t)) for t in zip(*b)]
def dot(a,b):return sum(x*y for x,y in zip(a,b))
def leg(i,p):
    return [(-1)**(i-j)*comb(i,j)*comb(i+j,j) if j<=i else 0 for j in range(p+1)]
def diff(v): return [i*a for i,a in enumerate(v) if i]
def load(name):
    with Path(__file__).with_name(name+'.json').open() as f:
        d=json.load(f)
    assert all(type(v)==int for v in [d['p'],d['scale'],d['l'],*d['mesh'],*d['ks']])
    assert all(type(t)==int for row in d['u']+d['h'] for t in row)
    assert d['l']>0 and d['scale']>0
    return d
def prepare(d, squared=False):
    p=d['p'];ks=d['ks'];scale=d['scale'];z=d['mesh'];n=len(z)-1;D=2*z[-1]
    assert z[0]==0 and p>=5 and n>=1 and len(d['h'])==n
    assert len(ks)==len(d['u']) and all(k>=1 and type(k)==int for k in ks)
    assert all(len(u)==n*(p-1)-1 for u in d['u'])
    L=lcm(*range(1,p+1))**2
    P=[leg(i,p) for i in range(p+1)]
    T=[a+[0]*(p-3) for a in ([1,0,-3,2],[0,1,-2,1],[0,0,3,-2],[0,0,-1,1])]
    # Cubic Hermite functions and twice-integrated shifted Legendre bubbles.
    A=[[v*L for v in t] for t in T]+[[0,0]+[v*L//((i+1)*(i+2)) for i,v in enumerate(a[:-2])] for a in P[2:p-1]]
    M=lcm(*range(1,6*p+2))
    moments=[M//j for j in range(1,6*p+2)]
    def integral(a):
        assert len(a)<=len(moments)
        return F(dot(a,moments),M)
    def sq(a):return integral(mul(a,a))
    E=I=J=F(0);Q=[];cells=[];maxh=F(0)
    for j,h in enumerate(d['h']):
        assert len(h)==p+1
        H=lin(h,P);hh=mul(H,H)
        hmax=F(sum(map(abs,h)),scale)**2
        maxh=max(maxh,hmax)
        width=z[j+1]-z[j];w=F(width,D)
        assert w>0
        U=[[v*(width if i in (1,3) else D) for v in t] for i,t in enumerate(A)]
        AT=L*D
        q=[0]*(2*p+1)
        for k,u in zip(ks,d['u']):
            nodes=[0,0]+u[:2*n-1]+[0]
            indices=nodes[2*j:2*j+4]+u[2*n-1+j*(p-3):2*n-1+(j+1)*(p-3)]
            v=lin(indices,U)
            vv=mul(v,v)
            m=k if squared else k*k
            E+=2*(sq(diff(diff(v)))/(w**3*m)+2*sq(diff(v))/w+integral(vv)*w*m)/(AT*scale)**2
            q=[i+t for i,t in zip(q,vv)]
        I+=2*w*integral(H)/scale
        J+=2*w*integral(hh)/scale**2
        Q.append((q,w,H))
        def moments_for(v):
            return [dot(v,moments[i:]) for i in range(p+1)]
        # Full and projected lower-triangular Gram matrices carry a factor M^2.
        def proj(Y,r):
            rows=[[dot(P[i],v) for i in range(r+1)] for v in map(moments_for,Y)]
            return [sum((2*t+1)*x*y for t,(x,y) in enumerate(zip(a,b))) for i,a in enumerate(rows) for b in rows[:i+1]]
        U1=list(map(diff,U));U2=list(map(diff,U1))
        HU=[mul(a,H) for a in U];HHU=[mul(a,hh) for a in U]
        # max degree in any full product is 6p.
        def full(Y):
            return [dot(mul(a,b),moments)*M for i,a in enumerate(Y) for b in Y[:i+1]]
        tail=[x-y for x,y in zip(full(HHU),proj(HHU,p-4))]
        cells.append((w,hmax,(full(U2),proj(U1,p-3),proj(U,p-4),full(HU),tail),(AT*M)**2))
    # normalized primal with D(z)=1+b*q/E, 1/D <= 2H-DH^2+(1-DH)^2
    assert E>0 and I>0
    R=F(0)
    for q,w,H in Q:
        c=F(5000,(AT*scale)**2)/E
        A=[t*c.numerator for t in q];A[0]+=c.denominator
        AH=mul(A,H)
        residual=[-x for x in AH];residual[0]+=c.denominator*scale
        R+=2*w*(2*integral(H)/scale-integral(mul(AH,H))/(c.denominator*scale**2)+sq(residual)/(c.denominator*scale)**2)
    assert R>0
    return p,cells,maxh,scale,I,J,1/R
def checkmode(data,m,lam,span=0):
    assert m>0 and 0<=span<=2*m and lam>0
    p,cells,_,scale,*_=data
    C2=F(1,16*(p-3)**2*((p-3)**2-1))
    # old is a lower bound on the condensed form at the next left node.
    old=None
    for w,hmax,mat,S in cells:
        t=m*w*w
        a=m*w**4/lam
        if a*hmax*C2>=1:return False
        vals=[F(1),2*t,t*t-F(span**2,4)*w**4,-a/scale**2,-a*a*C2/((1-a*hmax*C2)*scale**4)]
        den=lcm(*(v.denominator for v in vals))
        coeff=[v.numerator*(den//v.denominator)*w.denominator**3*10**35 for v in vals]
        den*=S*w.numerator**3
        # symmetric entrywise downward rounding with diagonal reserve
        vals=[dot(col,coeff)//den for col in zip(*mat)]
        A=[vals[i*(i+1)//2:(i+1)*(i+2)//2] for i in range(p+1)]
        for i in range(p+1): A[i][i]-=p+1
        if old is None:
            A=[a[2:] for a in A[2:]]
        else:
            A[0][0]+=old[0][0];A[1][0]+=old[1][0];A[1][1]+=old[1][1]
        # eliminate bubbles first
        while len(A)>(2 if old is None else 4):
            v=A.pop();d=v.pop()
            if d<=0:return False
            for i,row in enumerate(A):
                for j in range(i+1):row[j]+=(-v[i]*v[j])//d
                row[i]-=len(A)
        if old is not None:
            for _ in range(2):
                d=A.pop(0)[0];v=[r.pop(0) for r in A]
                if d<=0:return False
                for i,row in enumerate(A):
                    for j in range(i+1):row[j]+=(-v[i]*v[j])//d
                    row[i]-=len(A)
        old=A
    # On reflection, the value-slope cross terms cancel at the center.
    return old[0][0]>0 and old[1][1]>0

def main():
    if not __debug__:raise RuntimeError("Run without -O, assertions must be enabled")
    d=load('main')
    data=prepare(d)
    p,cells,maxh,scale,I,J,lo=data
    candidates=[6,22,50,51]
    assert d['ks']==candidates
    lam=F(d['l'],scale)*(1+F(50,10**15))
    inactive=lam*(1-F(2,100000))
    cutoff=isqrt(int(maxh/inactive))
    assert cutoff>=max(candidates)
    for k in range(1,cutoff+1):
        assert checkmode(data,k*k,lam if k in candidates else inactive), k
    up=(J+5000*lam)/I**2
    gap=up-lo
    assert F('11.0501864080701')<lo<=up<F('11.0501864080704')
    assert gap<F(22,10**14)
    print('Certified 11.0501864080701 < Nu < 11.0501864080704')
    print('Gap < 2.2e-13, checked k=1 through',cutoff)
    # ||h||<3, ||h-h*||<=sqrt(gap)<5e-7
    assert J/I**2<9 and gap<F(5,10**7)**2
    lower_star=(lo-J/I**2-7*F(5,10**7))/5000
    upper_inactive=(1+F(1,100000))*inactive/I**2+100001*gap/8
    assert upper_inactive<lower_star
    print('All other radii strictly inactive')
    for k,limit in zip(candidates,['6.492','10.746','11.050119','11.050186401']):
        d=load(str(k))
        data=prepare(d)
        p,cells,maxh,scale,I,J,_=data
        lam=F(d['l'],scale)*(1+F(1,10**11))
        for r in candidates:
            if r!=k:assert checkmode(data,r*r,lam), (k,r)
        assert (J+5000*lam)/I**2<F(limit)<lo
        print('Remaining candidates without',k,'give Nu <',limit)
    print('Every optimizer uses precisely the radii',candidates)

if __name__=='__main__':main()
