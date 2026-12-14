"""Exact occupancy rosters, Laurent switch identity, and scalar guards."""
from fractions import Fraction as Q
from itertools import combinations, product
from math import factorial


def reversal(S):
    return tuple(sorted(6-j for j in S))


def representatives(k):
    return [S for S in combinations(range(1, 6), k) if S <= reversal(S)]


fours = [S for S in representatives(4) if S not in [(1, 2, 3, 4), (2, 3, 4, 5)]]
threes = representatives(3)
twos = representatives(2)
assert fours == [(1, 2, 3, 5), (1, 2, 4, 5)]
assert reversal(fours[0]) == (1, 3, 4, 5)
assert threes == [(1, 2, 3), (1, 2, 4), (1, 2, 5), (1, 3, 4), (1, 3, 5), (2, 3, 4)]
assert twos == [(1, 2), (1, 3), (1, 4), (1, 5), (2, 3), (2, 4)]
assert [max(set(range(1, 6))-set(S)) for S in threes] == [5, 5, 4, 5, 4, 5]
assert [max(set(range(1, 6))-set(S)) for S in twos] == [5, 5, 5, 4, 5, 5]
for pair in [(0, 6), (1, 5)]:
    assert reversal(pair) == pair
assert reversal((0, 5)) == (1, 6)
assert reversal((1, 6)) == (0, 5)
rows = set()
for b, n_switch, n_close, n_ordinary in product(range(5), range(5), range(3), range(3)):
    if b + n_switch + n_close + n_ordinary < 10:
        continue
    if b == 4:
        rows.add('four')
    elif b == 3 and n_close == 2 and n_ordinary >= 1:
        rows.add('three-both')
    elif b == 3 and n_close == 1 and n_switch == 4 and n_ordinary >= 1:
        rows.add('three-one')
    else:
        assert (b, n_switch, n_close, n_ordinary) == (2, 4, 2, 2)
        rows.add('two')
assert rows == {'four', 'three-both', 'three-one', 'two'}
assert [[k for k in range(4) if h not in (k, k+1)] for h in range(5)] == [
    [1, 2, 3], [2, 3], [0, 3], [0, 1], [0, 1, 2]]
print('actual occupancy, selector reversal, late-turn and original switch rosters: pass')


def mono(a, b, c=1):
    return {(a, b): c}


def add(*args):
    z = {}
    for f in args:
        for k, v in f.items():
            z[k] = z.get(k, 0) + v
    return {k: v for k, v in z.items() if v}


def conj(f):
    return {(-a, -b): v for (a, b), v in f.items()}


def mul(f, g):
    return add(*(mono(a+c, b+d, u*v) for (a,b),u in f.items() for (c,d),v in g.items()))


v = add(mono(0,0), mono(2,0,-1), mono(2,2))
# 8 sin(a) sin(b) cos(a+b) in Z[exp(ia),exp(ib)].
negative_h = mul(mul(add(mono(1,0), mono(-1,0,-1)),
                     add(mono(0,1), mono(0,-1,-1))),
                 add(mono(1,1), mono(-1,-1)))
assert mul(v, conj(v)) == add(mono(0,0), negative_h)
print('literal three-spoke normalized squared switch identity: pass')

D = Q('1.194')
sqrt3 = Q('1.732')
assert sqrt3 ** 2 < 3
assert Q('4.898')**2 < 24
assert Q('4.898')*Q('.4058')+2*Q('.578') > Q(22,7)
cos6 = lambda t: sum((-1)**j*t**(2*j)/factorial(2*j) for j in range(4))
assert cos6(Q('.4058')) > (D+1)/(2*D)
assert cos6(Q('.578')) > 1/D
assert Q('.219')**2+sqrt3*Q('.219') > D**2-1
assert 1+sqrt3/13+Q(1,169) > Q(16,15)**2
assert sqrt3/(26*D) > Q(1,20)
assert sqrt3/32 > Q(1,20)
print('original scale and both signed tangent denominator floors: pass')

# Exact outward intervals for the central omission in selector mask 15.
from math import isqrt
def ii(x):
    return (Q(x),Q(x))
def add_i(a,b):
    return (a[0]+b[0],a[1]+b[1])
def neg_i(a):
    return (-a[1],-a[0])
def sub_i(a,b):
    return add_i(a,neg_i(b))
def mul_i(a,b):
    q=[x*y for x in a for y in b]
    return (min(q),max(q))
def inv_i(a):
    assert a[0] > 0
    return (1/a[1],1/a[0])
def root_i(q):
    R=10**10
    m=isqrt((q*R*R).numerator//(q*R*R).denominator)
    z=(Q(m,R),Q(m+1,R))
    assert z[0]**2<=q<z[1]**2
    return z
def sq_i(a):
    if a[0] <= 0 <= a[1]:
        return (Q(0),max(a[0]**2,a[1]**2))
    return (min(a[0]**2,a[1]**2),max(a[0]**2,a[1]**2))
def dist_i(A,B):
    return add_i(sq_i(sub_i(A[0],B[0])),sq_i(sub_i(A[1],B[1])))
r3,r5,r11_12=map(root_i,[Q(3),Q(5),Q(11,12)])
half=ii(Q(1,2));r=inv_i(r3);t=mul_i(half,r)
P=[(half,neg_i(r)),(neg_i(half),ii(0)),
   (mul_i(ii(Q(1,4)),sub_i(r5,ii(1))),
    mul_i(mul_i(ii(Q(1,4)),r),sub_i(ii(1),mul_i(ii(3),r5)))),
   (ii(0),t)]
P.extend([(neg_i(P[2][0]),P[2][1]),(half,ii(0)),(neg_i(half),neg_i(r))])
X=(sub_i(half,r11_12),neg_i(t));P.extend([X,(neg_i(X[0]),X[1])])
pairs=[(7,1),(0,2),(7,4),(0,5),(2,4),(7,3),(0,4),(7,8),(7,2),(0,3),(0,1)]
low=[85,97,308,333,381,542,715,836,873,999,1333]
high=[86,98,309,334,382,543,716,837,874,1001,1334]
for k,((a,b),lo,hi) in enumerate(zip(pairs,low,high)):
    x,y=dist_i(P[a],P[b])
    assert Q(lo,1000)<x<=y<Q(hi,1000)
    assert k==0 or high[k-1]<lo
assert add_i(mul_i(ii(Q(1,4)),r),mul_i(ii(Q(1,4)),root_i(Q(15))))[0]>1
print('central-omission mask 15: eleven strictly disjoint exact squared brackets')

for h in [0,1,3,4]:
    untouched={k for k in range(4) if h not in (k,k+1)}
    assert {0,1}<=untouched or {2,3}<=untouched
assert {k for k in range(4) if 2 not in (k,k+1)} == {0,3}
for n in [21,22]:
    assert 7 + 10*(n+1) > n*(n-1)//2
print('outer-selector split and original n=21,22 ten-palette budgets: pass')
