"""Exact certificates for three new offset classes."""
from math import gcd,isqrt,prod
classes=[
(1,68,5467098,1332104,{2:0,3:2,7:4,13:7,17:1,19:14,31:3}),
(1,86,3675210,579683,{2:1,3:2,5:3,7:6,11:5,37:4,43:0}),
(0,121,9699690,3521221,{2:1,3:1,5:1,7:4,11:0,13:2,17:11,19:8})]
for e,h,M,r,D in classes:
    assert prod(D)==M
    assert all(r%p==v for p,v in D.items())
    L=isqrt(h-1)
    S=[s for s in range(-L-1,L+1) if s*(s+e)<h]
    assert all(any((h-s*(s+e))%p==0 and (r+s)%p==0 for p in D) for s in S)
    n=r*(r-e)-h
    assert h<=r-e and n>0
    assert all(gcd(r+s,n)>1 for s in S)
    print("PASS",e,h,M,r,n,len(S))
