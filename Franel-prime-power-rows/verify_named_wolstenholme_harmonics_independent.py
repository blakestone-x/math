from array import array
from math import isqrt
for p, expected1, expected2, digit in [
    (16843, 48177927432085881, 3835443494480, 13520),
    (2124679, 7789974034231319599150893, 2258507276080677505, 500305),
]:
    assert all(p % i for i in range(2,isqrt(p)+1))
    P2=p*p; P3=P2*p; P4=P2*P2
    inv=array('I',[0])*p
    inv[1]=1
    s1=s2=1
    for i in range(2,p):
        a=(p-(p//i)*inv[p%i]) % p
        inv[i]=a
        a=(a*(2-i*a)) % P2
        a=(a*(2-i*a)) % P4
        s1=(s1+a)%P4
        s2=(s2+a*a)%P3
    assert (s1,s2)==(expected1,expected2)
    assert s2%P2==0 and s2//P2==digit
    print(p, s1,s2,digit,flush=True)
