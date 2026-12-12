"""Exact checks of sharpness and of the iteration; Python 3, no packages."""
from collections import Counter
from itertools import combinations

# Each point encodes (a*c+b,d*s); s^2=1-c^2 and 0<s<=sqrt(2-sqrt(3))/2.
R = [(0,0,0),(1,0,1),(2,0,0),(1,0,-1)]
R += [(-a,-1-b,d) for a,b,d in R]
pairs = Counter()
for i,j in combinations(range(8),2):
    a,b,d = (x-y for x,y in zip(R[i],R[j]))
    squared = a*a-d*d, 2*a*b, b*b+d*d  # descending powers of c
    if i//4 == j//4 or (i,j) == (0,4):
        pairs[squared] += 1
    else:
        assert a>=1 and b==1  # horizontal separation >= 1+c > 2c
        pairs['long'] += 1
assert pairs == {(0,0,1):9, (-4,0,4):2, (4,0,0):2, 'long':15}
print('rhombi: delta 2, unit 9, next 2, larger 15')

# Coordinates ((a+b*sqrt(3))/2, d/2); count 4 times squared distances.
T = [(0,0,0),(2,0,0),(0,-1,1),(0,-1,-1),(2,1,1),(2,1,-1)]
pairs = Counter()
for p,q in combinations(T,2):
    a,b,d = (x-y for x,y in zip(p,q))
    pairs[a*a+3*b*b+d*d, 2*a*b] += 1
assert pairs == {(4,0):7, (8,4):4, (16,8):2, (20,8):2}
assert 3*pairs[4,0] > 3*len(T)+2
assert all(0<=a<=2 and abs(b)<=1 for a,b,d in T)
assert 10-2-1>2   # x in (-1,2) within each group relative to its origin
print('triangle bridge: unit 7, next 4, larger 4; replicated: >=21 units on 20 sites')

# Ranks: pairs (a,b) represent (a+b*sqrt(3))/3.
x = (6,3)
for k in range(2,10):
    p = 4**(k-2)
    assert x == (5*p+1,3*p)
    a,b = x
    # 4*x-1 >= (2+sqrt(3))*x coefficientwise, equality at k=2.
    assert 4*a-3>=2*a+3*b and 4*b>=a+2*b
    if k==7:
        assert a==5121 and b==3072 and 3*59**2-a==5322
        assert 5322**2 > 3*3072**2
    x = (4*a-3,4*b)
print('rank formula checked k=2..9; rank 7 < 59 times the minimum')
