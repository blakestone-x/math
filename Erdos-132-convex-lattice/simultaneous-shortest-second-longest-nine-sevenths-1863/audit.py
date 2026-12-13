"""Independent audit diagnostics; no floating point or third-party modules."""
from fractions import Fraction as F

# Five nodes for an identity of degree at most four.
for i in range(5):
    c = F(i,4)
    assert (5*c*c-1)-(2*c*c+c-1)**2 == (1-c)*(4*c**3+8*c*c-2)
assert F(6,7)**2 < F(3,4)
assert 4*F(6,7)**3 + 8*F(6,7)**2 - 2 > 0
assert 1-F(1,12) > F(19,20)**2
assert 1/(2*F(3,4)*(F(9,20)+F(3,2))) < F(2,3) < 4*F(9,20)**2
assert F(3*22*101,7*10000) < F(1,10)

steps = ((1,0), (0,1), (-1,1), (-1,0), (0,-1), (1,-1))
def check():
    points = {(0,0)}
    e = 0
    for h in range(1,151):
        x,y=h,0
        for dx,dy in steps[2:]+steps[:2]:
            for _ in range(h):
                assert max(abs(x),abs(y),abs(x+y))==h and (x,y) not in points
                e += sum((x+a,y+b) in points for a,b in steps)
                points.add((x,y))
                q=len(points)
                assert max(0,3*q-10-e)**2 <= 12*q
                x,y=x+dx,y+dy
        assert (x,y)==(h,0) and len(points)==1+3*h*(h+1)
        assert e==3*len(points)-6*h-3
    print('PASS polynomial, interval margins, partial hexagons through',len(points),'sites')
check()
