#!/usr/bin/env python3
"""Independent finite diagnostics of Stieltjes price change and ramp patching.
No asymptotic assertion is decided by these finite tests.
"""
from fractions import Fraction as Q
from itertools import combinations, product
from collections import Counter


def check_price():
    # Atoms have actual sizes 1/z. Use coordinate T(x)=x for this
    # algebraic change of measure test, not as an asymptotic template.
    laws=tests=lower=upper=ties=0
    for m in range(2,5):
        for prices in combinations((2,3,5,6,8),m):
            pp=(1,)+prices
            for raw in product((1,2,4),repeat=m):
                weights={z:Q(n,sum(raw)) for z,n in zip(prices,raw)}
                def rank(z):
                    return sum(w/t for t,w in weights.items() if t>=z)
                def inverse(v):
                    return max(t for t in prices if rank(t)>=v)
                # Direct Lebesgue slabs: constant rank on each open unit
                # interval in price.  Reverse rank atoms found from the CDF.
                direct=Counter(rank(Q(2*k+1,2)) for k in range(1,max(prices)))
                cuts=sorted(1/rank(t) for t in prices)
                stieltjes={}
                prev=1
                for t in cuts:
                    G=inverse(1/t)
                    stieltjes[t]=4*(G-prev)/t
                    assert G>prev
                    prev=G
                assert sum(direct.values())==max(prices)-1
                assert {1/v:Q(4*dz)*v for v,dz in direct.items()}==stieltjes
                # Nontrivial split of each atom, both position and probability.
                for z in prices:
                    for frac in (Q(1,5),Q(2,3),Q(1)):
                        v=rank(z)-(1-frac)*weights[z]/z
                        assert inverse(v)==z
                        assert (v-sum(w/y for y,w in weights.items() if y>z))*z/weights[z]==frac
                        ties+=1
                sample=sorted({t*a for t in cuts for a in (Q(1,2),Q(1),Q(2))})
                for n in set(sample)|{(x+y)/2 for x,y in zip(sample,sample[1:])}:
                    h=lambda x:1+(x-1)**2
                    a=sum(dz*h(n*v) for v,dz in direct.items() if Q(1,2)<=n*v<=2)
                    b=sum(dm*t/4*h(n/t) for t,dm in stieltjes.items() if n/2<=t<=2*n)
                    assert a==b
                    tests+=1
                    lower+=int(n/2 in stieltjes)
                    upper+=int(2*n in stieltjes)
                laws+=1
    return laws,tests,lower,upper,ties


def check_ramps():
    # Three adjacent transitions with continuous background and uneven
    # signed deviations, including atoms at 0 and all ramp switches.
    def weight(t):
        ramp=lambda r:max(Q(0),min(Q(1),(t-r)/r))
        a,b,c=(ramp(Q(r)) for r in (3,12,48))
        return 1-a,a-b,b-c,c
    acc=[Q(0)]*4
    variation=direct=Q(0)
    tests=0
    for i in range(401):
        t=Q(i,4)
        b=weight(t)
        assert sum(b)==1 and min(b)>=0 and sum(x>0 for x in b)<=2
        for j in range(4):
            if i:
                # acc[j] = M_j(t-1/4)-gamma*(t-1/4); gamma=1/2.
                a=weight(t-Q(1,4))
                density=Q((j+1)*(i+i*i+1)%11,7)-Q(1,2)
                direct+=(a[j]+b[j])*density/8
                variation+=(b[j]-a[j])*(acc[j]+density/8)
                acc[j]+=density/4
            atom=Q((3*j+i)%7,1+j)
            direct+=b[j]*atom
            acc[j]+=atom
        assert direct==sum(w*x for w,x in zip(b,acc))-variation
        tests+=1
    return tests

if __name__=='__main__':
    print('atomic laws, price windows, lower/upper endpoint hits, ties:', *check_price())
    print('four-way signed cumulative checks (atoms plus densities):',check_ramps())
    print('Exact finite algebra: PASS')
