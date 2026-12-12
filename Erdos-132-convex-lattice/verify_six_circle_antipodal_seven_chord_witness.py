from fractions import Fraction as Q
from itertools import combinations
# Vectors are encoded as (x,y) meaning geometric coordinates (x,y*sqrt(15)).
def square(p,q):return (p[0]-q[0])**2+15*(p[1]-q[1])**2
def orbit(x,y):return [(x,y),(-x,-y)]
A=orbit(1,0)+orbit(Q(-7,8),Q(1,8))+orbit(Q(11,16),Q(3,16))
R=orbit(Q(9,16),Q(1,16))
S=orbit(Q(3,8),Q(3,8))
assert all(square(a,(0,0))==1 for a in A)
D={square(x,y) for x,y in combinations(A,2)}
assert D=={Q(1,4),Q(5,8),Q(3,2),Q(5,2),Q(27,8),Q(15,4),Q(4)}
assert all({square(x,y) for y in A}-D=={Q(17,8)} for x in R)
assert all({square(x,y) for y in A}-D=={Q(47,8)} for x in S)
assert square(*R)==Q(3,2)
assert all(square(p,(0,0))!=1 for p in R+S)
assert {square(x,y) for x,y in combinations(A+R,2)}==D|{Q(17,8)}
print('seven old colors; 2 compatible outsiders, another local orbit uses a different new color')
