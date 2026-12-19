"""Interval proof for the reflected-to-absorbed interpolation."""
from fractions import Fraction as F
from itertools import product
from verify import load,quad,coeff,zeros,tail,upper,TOL,ALL,benchmark
from heat_intervals import positive
from math import factorial

if not __debug__:raise RuntimeError("Run with assertions enabled")

def base(y,h):
    row=load(3)
    v=row['v']
    row['center']=y;row['radius']=h
    row['states']=[(v,F(1,2)),(-y[0],-y[1]),(-y[2],-y[3]),(v,F(1))]
    for i in (0,2):
        assert abs(y[i])+h[i]<2 and F(".5")<-y[i+1]-h[i+1]<-y[i+1]+h[i+1]<1
        assert 0<h[i] and h[i]+64*h[i+1]<1

    C=coeff(row)[:6]
    states=row['states']
    K=row["K"]
    assert row["Kr"]==0 and row["reflect"] and row["survival"]==F(".995")
    mid=[F(0)]*6
    err=[F(0)]*6
    deriv=[[F(-int(j==k)) for j in range(4)] for k in range(6)]
    dev=[[F(0)]*4 for k in range(6)]
    for k,Y in enumerate(C):
        for edge,(i,j) in enumerate(ALL):
            a,b=Y[edge]
            w=K if edge in (0,2,3) else F(0)
            ti,tj=1/states[i][1],1/states[j][1]
            mid[k]+=w*b*(ti-tj)
            q=(abs(a)+abs(b))*tail
            err[k]+=q
            for node,sign in ((i,1),(j,-1)):
                if node not in (1,2):continue
                j0=2*node-2
                tt=1/states[node][1]
                tm=1/(states[node][1]-h[j0+1])
                deriv[k][j0+1]+=w*sign*b*tt*tt
                dev[k][j0]+=q
                full=abs(b)*(w*tm*tm-w*tt*tt)
                dev[k][j0+1]+=q+full
    counters=[0]
    for L,U,M in quad(zeros(row,C),row,counters):
        E=(U-L)*TOL+F(1,10**21)
        for k,Y in enumerate(C):
            for e,(i,j) in enumerate(ALL):
                a,b=Y[e]
                if (not a and not b) or e==5:continue
                er=E*(abs(a)+abs(b))
                u,v=M[0,-1,e]
                mid[k]+=a*u+b*v
                err[k]+=er
                for node,sign in ((i,1),(j,-1)):
                    if node not in (1,2):continue
                    j0=2*node-2
                    s=h[j0]+h[j0+1]*max(abs(L),abs(U))
                    for z in (0,1):
                        p,t=M[0,node,e][z:z+2]
                        u=a*p+b*t
                        deriv[k][j0+z]+=sign*u
                        dev[k][j0+z]+=upper(er+s/(1-s/2)*(abs(u)+er))
    assert counters[0]<10**5
    print("panels",counters[0])
    return mid,err,deriv,dev

def atan(n,N):
    return sum(F((-1)**k,(2*k+1)*n**(2*k+1)) for k in range(N))
pi2=[(16*atan(5,12+t)-4*atan(239,13-t))**2/6 for t in range(2)]
assert F('1.64')<pi2[0]<pi2[1]<F('1.65')

def idot(Y,D):
    return [sum(fn(a*x for x in p) for a,p in zip(Y,D)) for fn in (min,max)]

def alpha(y,h):
    # Exact bounds on dR/dα and on d²R/dydα.
    row=load(3)
    v=row['v']
    G=[[] for _ in range(4)]
    J=[[[0] for _ in range(4)] for _ in range(4)]
    for i in (0,2):
        for tau in (i,i+1):
            for eta in (i,i+1):
                J[tau][eta]=[]
        for pi,a,w in product(pi2, (y[i]-h[i],y[i]+h[i]), (y[i+1]-h[i+1],y[i+1]+h[i+1])):
            T=-1/w
            G[i].append(v+T*a)
            G[i+1].append((T*T*a*a-v*v)/2+pi*(T*T-1))
            J[i][i].append(T)
            J[i][i+1].append(T*T*a)
            J[i+1][i].append(T*T*a)
            J[i+1][i+1].append(T**3*(a*a+2*pi))
    lo=[];hi=[];L=[];H=[]
    for i,Y in enumerate(row['Y']):
        p,q=idot(Y,G)
        extra=[[0],[0],[0],[0],[-v*v],[3*pi-v*v/2 for pi in pi2]][i]
        lo.append(p+min(extra));hi.append(q+max(extra))
        bounds=[idot(Y,Z) for Z in zip(*J)]
        L.append([p for p,q in bounds]);H.append([q for p,q in bounds])
    return lo,hi,L,H

def box(y,h,span):
    mid,err,D,var=base(y,h)
    Gc,Hc,_,_=alpha(y,[F(0)]*4)
    G,H,A,B=alpha(y,h)
    radii=[]
    for i in range(6):
        rad=0
        for j in range(4):
            t=max(abs(D[i][j]+a*X[i][j]) for a in span for X in (A,B))
            rad+=h[j]*(var[i][j]+t)
        radii.append(rad)
    kappa=max(a/b for a,b in zip(radii,h))
    contract=max((abs(mid[i]+a*Z[i])+err[i]+radii[i])/h[i] for a in span for Z in (Gc,Hc) for i in range(4))
    print('kappa, step',float(kappa),float(contract))
    assert kappa<F(".04") and contract<F(".8")
    M=max(abs(a)/b for z in (G,H) for a,b in zip(z,h))/(1-kappa)
    print('M',float(M))
    assert M<300 or span[0]>0
    for i,lower,upper0 in ((4,"-4.80","-4.70"),(5,"7","7.23")):
        low=G[i]-radii[i]*M
        high=H[i]+radii[i]*M
        print('slope',i,float(low),float(high))
        assert F(lower)<low<high<F(upper0)
    def values(t):
        assert span[0]<=t<=span[1]
        P=mid[4]+t*Gc[4]-err[4]-radii[4],mid[4]+t*Hc[4]+err[4]+radii[4]
        Q=mid[5]+t*Gc[5]-err[5]-radii[5],mid[5]+t*Hc[5]+err[5]+radii[5]
        print("absorption",float(t),"P and Q brackets",*(float(s) for s in (*P,*Q)))
        return P,Q
    return values

def direct_upper(cap):
    price=F(".00211")
    factor=1-2*price
    assert price<F(1,60)
    assert sum(F(30**i,factorial(i)) for i in range(61))>10**13
    def slope(v):
        f,L,_=positive(v)
        return (1+price)*L-factor*v*f
    l,r=F(1),F(2)
    assert slope(l).lo>0>slope(r).hi
    for _ in range(50):
        m=(l+r)/2
        y=slope(m)
        if y.lo>0:
            l=m
        else:
            assert y.hi<0
            r=m
    _,L,_=positive(l)
    _,_,D=positive(r)
    return max(positive(F(1))[1].hi,
               factor*r*L.hi-3*price*D.lo+price*cap+4*price/10**13)

if __name__=='__main__':
    c=[F(t) for t in ['-1.21642','-.85872','-1.68215','-.53036']]
    h=[F(t) for t in ['.0013','.0007','.0014','.0008']]
    P,Q=benchmark()
    assert all(load(2)[k]==load(3)[k] for k in ["poles","v","gain","survival","K","Kr"])
    p=F(".005")
    vals=box(c,h,[F(0),p])
    assert vals(F(0))[0][0]>P.hi
    power,heat=vals(p)
    assert power[1]<P.lo and heat[1]<Q.lo
    assert heat[1]<F("1.51783")
    for idx in [2,3]:
        row=load(idx)
        assert all(abs(a-b)+r<s for a,b,r,s in zip(c,row['center'],row['radius'],h))
    # A second, nested box encloses both crossings.
    y=[F(t) for t in ["-1.21712311","-.85903219","-1.68141188","-.53070068"]]
    r=[F(".0000004")]*4
    assert all(abs(a-b)+t<s for a,b,t,s in zip(c,y,r,h))
    vals=box(y,r,[F(".00471430"),F(".00471555")])
    assert vals(F(".00471430"))[0][0]>P.hi
    assert vals(F(".00471436"))[0][1]<P.lo
    power,heat=vals(F(".00471548"))
    d=direct_upper(heat[1])
    print("matched direct upper",float(d))
    assert d<power[0]
    power,heat=vals(F(".00471555"))
    v=F("1.150977")
    _,L,D=positive(v)
    p=v*L
    q=2*p+3*D
    print("direct step lower and heat upper",float(p.lo),float(q.hi))
    assert p.lo>power[1] and q.hi<heat[0]
    print("Verified both strict crossings.")
