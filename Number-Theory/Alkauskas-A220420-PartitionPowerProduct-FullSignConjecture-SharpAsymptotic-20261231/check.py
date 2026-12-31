N=2048
b=[0]*(N+1)
sig=[0]*(N+1)
div=[[] for _ in range(N+1)]
for d in range(1,N+1):
    for n in range(d,N+1,d):
        sig[n]+=d
        div[n].append(d)
for n in range(1,N+1):
    c=2*sig[n]-(2*sig[n//2] if n%2==0 else 0)
    numerator=c+sum(d*(-b[d])**(n//d) for d in div[n][:-1])
    assert numerator%n==0
    b[n]=numerator//n
    if n>=5:
        assert (b[n]>0 if n%4==0 else b[n]<0)
    if 3<=n<512:
        assert abs(b[n])*100**n<=198**n
    if n>=512:
        assert n*abs(b[n])<=4*2**n
assert b[1:5]==[2,4,0,14]
assert 131072*99**2049*1024<100**2049
from fractions import Fraction
r=Fraction(1,128)
assert 16*(2/(1-r)+r/(1-r)**2)<33
print("PASS: 2048 exact divisibility checks; 2044 signs; "
      "509 small bounds; 1537 large bounds; two constants.")
