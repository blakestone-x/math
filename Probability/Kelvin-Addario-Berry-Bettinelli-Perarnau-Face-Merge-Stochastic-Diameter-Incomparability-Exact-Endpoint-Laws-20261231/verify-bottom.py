import re
from math import factorial, comb, prod
from fractions import Fraction
from collections import Counter
count=quad=0
for line in open('check.out'):
    m=re.fullmatch(r'PROFILE (.*?) N=(\d+) H=(.*),\n',line)
    if not m:continue
    p=[int(x) for x in m[1].split(',') if x]
    n=sum(p);f=len(p);v=n-f+2;N=int(m[2])
    h=dict(tuple(map(int,x.split(':'))) for x in m[3].split(','))
    multiplicities=prod(factorial(t) for t in Counter(p).values())
    stars=Fraction(2*factorial(n),factorial(v-1)*multiplicities)
    correction=0
    if n==2*f:
        quad+=1
        correction=1 if f==2 else 2 if f>=3 else 0
    scale=Fraction(prod(p)*multiplicities,n)
    assert h[2]==(stars+correction)*scale,(p,h[2],stars,correction,scale)
    assert Fraction(h[2],N)==Fraction(v,prod(comb(2*c-1,c) for c in p))+Fraction(correction*scale,N)
    count+=1
print('Bottom endpoint star and all-quadrangles correction PASS',count,'profiles,',quad,'all-quadrangles profiles')

