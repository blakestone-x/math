"""Finite checks of the directed gap choices and integer side margins."""
from itertools import product
def supports(j):
    return {(j+2)%4,(j+3)%4}

for x,j in product(range(4),repeat=2):
    if (x-j)%2:
        assert len(supports(x)&supports(j))==1
        assert len(supports(x)-supports(j))==1
print("eight cut-single vs junction orientations: PASS")

checks=0
for n,i,d in product([756,757,758,759],[0,1],range(1,5)):
    L=(n-1)//2
    b=n-4-i
    u=b+2-d-L
    assert u>=372 and L-u-1<=5
    assert u-3>=44*8+16 and L-(u-3)-1<=8
    if d==1:
        assert u>=375 and L-u-1<=2
        assert u-3>=372 and L-(u-3)-1<=5
        assert u-3-2-5>=365
    checks+=1
print("side-count boundary tests:",checks,"PASS")
