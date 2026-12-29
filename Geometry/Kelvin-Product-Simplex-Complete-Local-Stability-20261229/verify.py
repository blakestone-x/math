from fractions import Fraction as F
from itertools import combinations
from math import prod,comb
def lists(maxsum,maxlen,lo=1):
    if not maxlen:return
    for m in range(lo,maxsum+1):
        yield (m,)
        for t in lists(maxsum-m,maxlen-1,m):yield (m,)+t
def H(ms,T):
    R=prod(ms[j]+2 for j in T)
    B=R*sum(ms[j]+1 for j in T)
    return sum(F(m*(m+1),m+1+B) for i,m in enumerate(ms) if i not in T)
count=checks=0; equal=set()
for ms in lists(23,7):
    k=len(ms)
    if k<2:continue
    count+=1; h=H(ms,{0})
    for r in range(1,k):
        for T in combinations(range(k),r):
            assert H(ms,set(T))<=h
            checks+=1
    if h==1:equal.add(ms)
    if k==2:assert (h<1)==(ms[1]<=ms[0]+1)
    if k>=3 and ms[0]>=4:assert h>1
assert equal=={(1,1,1,1,1),(3,3,3)}
print(count,'factor lists,',checks,'exact H comparisons; equality:',sorted(equal))
for m in [3,4]:
    p=F(19,20);t=F(5,2);d=m+1
    I=sum(F(comb(m,j),j+1)*p**j for j in range(0,m+1,2))
    ratio=(t*t-m*p*p)*I*I*(F(d)/(m+t))**(2*d)
    assert ratio>1
    print('global cube counterexample dimension',d,'exact squared ratio',ratio)
# Tetrahedral case: cubic coefficient.
assert F(6*sum(x**3 for x in [3,-1,-1,-1]),3*4*5*6)==F(2,5)
assert comb(6,3)*F(2,5)==8
print('three tetrahedra cubic coefficient 8')
# d5 hypercube expansion with t=1+5y−25y², h=1+3y−17y².
# (1+y−5y²)^-5 =1−5y+(25+15)y².
a=(1,3,-17);b=(1,2,F(1,5));c=(1,-5,40)
mul=lambda a,b:tuple(sum(a[i]*b[j-i] for i in range(j+1)) for j in range(3))
assert mul(mul(a,b),c)==(1,0,F(21,5))
print('five-cube quartic coefficient',F(21,5))
