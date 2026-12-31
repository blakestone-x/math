from fractions import Fraction as F
from collections import defaultdict

def T(mu,p):
    d=defaultdict(F)
    for x,u in mu.items():
        for y,v in mu.items():
            d[x+y]+=p*u*v
            d[min(x,y)]+=(1-p)*u*v
    return {k:v for k,v in d.items() if v}

num=0
for N in range(1,7):
    for theta in [F(-1,4), F(0), F(1,4)]:
        p=F(1,2)+theta/N
        for r0 in [F(1,13),F(2,7),F(7,9)]:
            mu={0:1-r0,1:r0}
            nu={1:F(1)}
            r=r0
            for n in range(N):
                full=T(mu,p)
                rp=r*(1+2*theta/N*(1-r))
                a=r*r/rp
                d=defaultdict(F)
                for k,v in nu.items():d[k]+=(1-a)*v
                for k,v in T(nu,p).items():d[k]+=a*v
                nu={k:v for k,v in d.items() if v}
                assert sum(v for k,v in full.items() if k)>0
                assert 1-full[0]==rp
                assert nu=={k:v/rp for k,v in full.items() if k}
                assert sum(nu.values())==1
                mu,r=full,rp
                num+=1
print(f'{num} exact rational conditional-lazy recursions PASS')
