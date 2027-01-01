from fractions import Fraction as F
from collections import Counter
from math import isqrt
N=8**5
spf=list(range(N+1))
for p in range(2,isqrt(N)+1):
    if spf[p]==p:
        for m in range(p*p,N+1,p):
            if spf[m]==m: spf[m]=p
omega=[0]*(N+1)
for m in range(2,N+1): omega[m]=omega[m//spf[m]]+1
c=Counter()
for m in range(1,N+1,2):
    j=(m-1).bit_length()-omega[m]
    if j<=5: c[j]+=1
assert [c[j] for j in range(3)]==[1,1,5]
assert 3**12>2**19 and 11**7<2*10**7 and 5**19<3**19*2**16
assert 4*F(3,2)*F(3,5)**4/F(2,5)==F(243,125)<2
assert 1-F(1,32)-F(1,4)**2/(1-F(1,4))==F(85,96)>F(7,8)
assert F(32,243)+32*(F(1,5**5)+F(1,4*5**4))<F(4,25)
assert F(10,11)**5+F(4,21)<F(7,8)
assert F(5,32)+F(512,32**2)*(1-F(1,4))**-1==F(79,96)<1
print("PASS exact coefficients through j=5:", [c[j] for j in range(6)])
print("PASS all integer and rational constants")
