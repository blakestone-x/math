from fractions import Fraction as F
from math import comb
ct=0
for n in range(2,51):
    for j in range(1,n+1):
        # η positive below 1/2: density 1+(-1)^(n-m) on m left counts.
        ex=F(0)
        for m in range(n+1):
            pr=F(comb(n,m),2**n)*(1+(-1)**(n-m))
            q=F(j,2*(m+1)) if j<=m else F(1,2)+F(j-m,2*(n-m+1))
            ex+=pr*q
        delta=ex-F(j,n+1)
        assert delta==F((-1)**(n+j-1)*comb(n-1,j-1),(2**n)*(n+1))
        ct+=1
print('PASS',ct,'exact order statistic means')


