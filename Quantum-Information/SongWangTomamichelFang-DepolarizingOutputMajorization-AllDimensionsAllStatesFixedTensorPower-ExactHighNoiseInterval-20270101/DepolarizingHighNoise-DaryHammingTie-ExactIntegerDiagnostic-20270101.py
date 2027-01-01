"""Exact integer diagnostic for the two d-ary Hamming tie lemmas."""
from itertools import product, combinations
from math import comb

def weight(x):
    return sum(z!=0 for z in x)

cases=0
checks=0
full_subsets=0
for d in range(2,6):
    for n in range(2,5):
        states=list(product(range(d),repeat=n))
        for sign in (1,-1):
            ts=range(0,n) if sign==1 else range(1,n)
            for t in ts:
                ties=[x for x in states if weight(x)==t]
                strict=[x for x in states if (sign*(weight(x)-t)<0)]
                B=(comb(n-1,t-1)*(d-1)**(t-1) if t else 0) if sign==1 else comb(n-1,t)*(d-1)**t
                # Direct count of strict levels: telescoping baseline.
                for i in range(n):
                    for j in range(1,d):
                        c0=sum(x[i]==0 for x in strict)
                        cj=sum(x[i]==j for x in strict)
                        assert sign*(c0-cj)==B
                # A zero coefficient forces a required set and a forbidden set.
                # Different sites cannot both be exceptional: required_i
                # intersects forbidden_l.
                if t>=1:
                    for i in range(n):
                        for j in range(1,d):
                            req=[x for x in ties if x[i]==(j if sign==1 else 0)]
                            for l in range(n):
                                if l==i:continue
                                for h in range(1,d):
                                    assert any(x[l]==(0 if sign==1 else h) for x in req)
                                    checks+=1
                # Exhaust all partial tie sets whenever tractably small.
                if len(ties)<=13:
                    for q in range(1,len(ties)+1):
                        for add in combinations(ties,q):
                            F=strict+list(add)
                            exceptional=[]
                            for i in range(n):
                                c0=sum(x[i]==0 for x in F)
                                v=[sign*(c0-sum(x[i]==j for x in F)) for j in range(1,d)]
                                assert min(v)>=0
                                if min(v)==0:exceptional.append(i)
                            assert len(exceptional)<=1
                            full_subsets+=1
                cases+=1
print(f"PASS {cases} d-ary weight/sign levels; {checks} distinct-site incompatibility checks; {full_subsets} exhaustive partial-tie sets")

