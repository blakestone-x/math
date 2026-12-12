#!/usr/bin/env python3
"""Independent marked product checks. Numerical convergence is diagnostic, not proof."""
from math import log,exp,expm1,sqrt,fsum
kap=log(2)
def q(z):return z/(-expm1(-z))-1
def c2(z):
    b=-expm1(-z)
    return z/b-z*z*exp(-z)/(b*b)
def moments(m,a):
    lam=[(a*m)**(j/m)/j for j in range(1,m+1)]
    K=fsum(q(z) for z in lam); D=fsum((m-j)*q(z) for j,z in enumerate(lam,1)); S=m*K-D
    return lam,K,D,S
# Coefficients of independent product probabilities and first two K moments.
def product(m,lam,R,mark=0.,tau=1.):
    dp=[(1.,0.,0.)]+[(0.,0.,0.)]*R
    for j,z in enumerate(lam,1):
        pp=[z/expm1(z)]
        for e in range(1,R//j+1):pp.append(pp[-1]*z/(e+1))
        nd=[(0.,0.,0.)]*(R+1)
        for s,(p,u,v) in enumerate(dp):
            if not p:continue
            for e,f in enumerate(pp[:(R-s)//j+1]):
                f*=exp(mark*(m-j)*e/tau)
                a,b,c=nd[s+j*e]
                nd[s+j*e]=(a+p*f,b+(u+e*p)*f,c+(v+2*e*u+e*e*p)*f)
        dp=nd
    return dp[R]
print('Columns: m,R,a,(conditional meanD-barD)/tau,conditional varD/tau^2')
checks=0
for m in [10,20,40,80]:
    R=round(moments(m,kap)[3]); lo,hi=.1,2.
    for _ in range(60):
        a=(lo+hi)/2
        if moments(m,a)[3]<R:lo=a
        else:hi=a
    a=(lo+hi)/2; lam,K,D,S=moments(m,a);tau=sqrt(m**3/log(m)**3)
    p,u,v=product(m,lam,R); ek=u/p; vk=v/p-ek*ek
    print(m,R,a,(m*ek-R-D)/tau,m*m*vk/(tau*tau))
    for t in [-.5,.5]:
        marked=product(m,lam,R,t,tau)[0]*exp(-t*D/tau)/p
        lp=[z*exp(t*(m-j)/tau) for j,z in enumerate(lam,1)]
        normalizer=exp(fsum(log(expm1(y)/y)-log(expm1(z)/z) for y,z in zip(lp,lam))-t*D/tau)
        via_change=normalizer*product(m,lp,R)[0]/p
        assert abs(marked-via_change)<1e-10*max(1,abs(marked))
        checks+=1
        print('  t, centered conditional mgf:',t,marked)
print('Real-mark change-of-measure identities:',checks)
print('Discrete exact-saddle center slopes, scaled by log m:')
# Adjacent exact-saddle means use the SAME real size n for both m, and n integer.
for m in [100,1000,10000]:
    n=round(m*(m+1)/2+moments(m,kap)[3]); vals=[]
    for mm in [m,m+1]:
        lo,hi=.1,2.
        for _ in range(50):
            a=(lo+hi)/2
            if mm*(mm+1)/2+moments(mm,a)[3]<n:lo=a
            else:hi=a
        a=(lo+hi)/2; vals.append(mm+moments(mm,a)[1])
    print(m,(vals[1]-vals[0])*log(m))
I=-log(kap);J=.3565630914931552631235543321516758935;Q=2*kap-1;v=Q/(1+Q)
print('Limits B,VarL coefficient,Cov coefficient,center slope:',2*J-I*I/Q,2*J+I*I,-I,-I/v)
print('PASS marked identities. All floating-point convergence lines are illustrations only.')
