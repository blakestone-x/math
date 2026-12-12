"""Arithmetic and symbolic companion to the inner-cycle exclusion."""
from itertools import product
from sympy import expand, symbols

profiles = []
for t,j in product(range(14),range(7)):
    # The four smooth sites are single-supported. Every junction is in B.
    singles_B = 9-t-j
    if singles_B < 0:
        continue
    incidences_B = singles_B + 2*j
    if incidences_B <= 2*6 and 4+4+incidences_B >= 20:
        assert incidences_B == 12
        profiles.append((t,j,singles_B))
assert profiles == [(0,3,6),(1,4,4),(2,5,2),(3,6,0)]
assert [p for p in product(range(3), repeat=6) if sum(p)>=12] == [(2,)*6]
print('unsupported, junctions, single contacts in B:', profiles)

N = {i:{(i-4)%9,(i+4)%9} for i in range(9)}
for i in range(9):
    assert N[i] & N[(i+1)%9] == {(i+5)%9}
    assert N[(i+5)%9] == {i,(i+1)%9}
print('cycle checks: 9')

x,y,c,s,w,d,r = symbols('x y c s w d r')
norm = x*x + y*y
R2 = c*c + s*s
D2 = (c+w)**2 + s*s  # squared second-largest distance d, not outer diameter
to_U = (x+w)**2 + y*y
to_A = (x-c)**2 + (y-s)**2
to_E = (x-c)**2 + (y+s)**2
assert expand(D2 - R2 - 2*c*w - w*w)==0
assert expand(to_A+to_E-2*R2-2*(norm-2*c*x))==0
assert expand(to_A+to_E-2*norm-2*(R2-2*c*x))==0
assert expand(to_U-norm-2*w*x-w*w)==0
assert expand(to_U-D2-(norm-R2)-2*w*(x-c))==0
assert expand(s*s-y*y-(R2-norm)-(x-c)*(x+c))==0
print('squared-distance identities: 6')
