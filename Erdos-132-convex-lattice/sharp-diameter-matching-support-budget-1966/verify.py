from fractions import Fraction as F
from collections import Counter
assert 32 - 207*F(22,63)**2>0
for m in range(2,1001):
    k=4*m+1
    gone={(-2*j)%k for j in range(m)}
    keep=set(range(k))-gone
    assert len(keep)==3*m+1
    assert all((j+1)%k not in gone for j in gone)
    assert sum((j+2*m-1)%k in keep for j in keep)==2*m+1
    lengths=[]
    for j in gone:
        v=(j+2*m)%k
        d=0
        while v in keep:
            d+=1
            v=(v+2*m)%k
        lengths.append(d)
    assert Counter(lengths)=={3:m-1,4:1}
    assert sum(x//2 for x in lengths)==m+1
print('PASS: m=2..1000; radius-sign margin',32-207*F(22,63)**2)
