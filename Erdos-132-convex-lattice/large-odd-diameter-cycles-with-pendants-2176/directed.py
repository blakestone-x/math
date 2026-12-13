"""Independent diagnostics for 2176 level/minimum. No proof by sampling."""
from math import sin,cos,sqrt,asin,acos,pi
from itertools import product
from collections import Counter
N=Counter()

# Directed loss charges, cyclic wrap allowed. P contracts a positive
# path to its two ports, L is a loaded site with a W debit, G is an
# ordinary test site, D is such a site with loss >= 1. Give an edge a
# bit for a short interface. This overtests patterns; not all necessary.
for n in range(3,7):
    for w in product('PLGD',repeat=n):
        if not 'P' in w: continue
        for short in range(1<<n):
            tags=[]
            for i,p in enumerate(w):
                if p!='P':continue
                for d in (-1,1):
                    j=(i+d)%n; k=(i+2*d)%n
                    if w[j]=='L': t=('W',j,-d)
                    elif short>>((i-(d<0))%n)&1: t=('e',i,d)
                    elif w[j] not in 'GD': continue
                    elif short>>((j-(d<0))%n)&1: t=('e',j,d)
                    elif w[k]=='L': t=('W',k,-d)
                    elif w[j]=='D': t=('L0',j,-d)
                    else: continue
                    tags.append(t)
            assert len(set(tags))==len(tags)
            N['cyclic patterns']+=1;N['lost ends']+=len(tags)

# Residual path certificates at every endpoint pattern and length.
for h in range(1,200):
    for a,b in product((0,1),repeat=2):
        singles={v for v in range(1,h)}
        if a: singles.add(0)
        if b: singles.add(h)
        certs=set()
        if not a: certs.add(1)
        if not b: certs.add(h-1)
        assert len(singles)+min(1,len(certs))>=h
        N['path endpoint profiles']+=1
for t in range(1,100):
    for missing in range(3):
        for k in range(missing+1):
            for sec in range(3-missing):
                E=2*t-sec
                for L in range(4):
                    if t==1 and E==0 and L==0: continue
                    assert k+2*t-1<=2*E+2*L
                    N['loaded payments']+=1

# Independent local trig identities for strict level and split order.
for i in range(2,480):
    x=i/1000
    for j in range(1,i):
        y=j/1000
        if 3*x+2*y>pi/2:continue
        u,v,H=sin(x),sin(y),cos(x+y)
        den=1-8*u*v*H
        if den<=1/1.062**2:continue
        D=1/sqrt(den); p=D**2-1
        if 2*D*u>=1:continue
        F=lambda a,b:8*D**2*sin(a/2)*sin(b/2)*cos((a+b)/2)
        eps=asin(D*u)-x
        if eps>=y:continue
        rho=sin(y-eps)/(D*v)
        RR=lambda a,b:(F(2*a,b)-F(a,b))/F(a,b)
        assert RR(2*y,2*x)>RR(2*x,2*y)>rho+2*u*v*cos(3*x+2*y)/(H*cos(x))
        N['strict-level angle pairs']+=1
for i in range(1,6200):
    D=1+i/100000
    sig=D-1;p=D*D-1
    x=acos((1+1/D)/2)/2
    if x>.121:continue
    M=D*cos(x)-sqrt(1-D**2*sin(x)**2)
    delta=2*M*cos(3*x)-M*M
    rho=delta/p
    assert abs(delta-p*(1-2*M*cos(x)/D))<1e-12
    assert rho>(1-delta)/D and 1-rho>1.86*sig
    assert 4*sin(x)**2+p/(4*D*D*cos(x+pi/6)**2)<1.81*sig
    N['symmetric safeguards']+=1
print(sorted(N.items()))
