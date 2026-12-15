from fractions import Fraction as F
from itertools import product
assert F(11,5)**2 < 5
assert F(7,4)**2>3
assert F(9,4)*F(1,20)<F(1,2)
assert F(10,9)/4<F(1,2)
t=F(15,2)
assert t+1+1/(4*t)==F(128,15)
assert 256**2<3*150**2
for beta,u,b,w,i in product(range(3),repeat=5):
    if beta>=1 and beta+u+b+w+i<=2:
        assert 3-beta>w
mates=lambda z:{(z+k)%20 for k in (9,10,11)}
assert mates(0)&set(range(11,20))=={11}
assert not (mates(10)&set(range(2,10)))
assert not (mates(0)&set(range(12,20)))
assert len(list(range(11,20))+[0])-1==9
assert len(list(range(2,11)))-1==len(list(range(12,20))+[0])-1==8
assert 3+(8-1)==10
print("Original armed-bare ledger, rich-gap and reciprocal scalar bounds: PASS")
print("Asymmetric span nine and both balanced span eights: PASS")
