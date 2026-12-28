"""Independent exact checks of finite grid, mixing and Laguerre identities."""
from collections import Counter
from itertools import product
from math import comb, gcd
from random import Random

def read(D, x, y, u):
    m = (x+u)//D
    return (m,(x+y+u)//D-m)

def diameter(r,s):
    return max(abs(r), abs(s), abs(r+s))

def kernel(D,x,y):
    law = Counter(read(D,x,y,u) for u in range(D))
    for (m,h),w in law.items():
        assert w == D-diameter(x-m*D,y-h*D)
    assert len(law) <= 3
    return law

pairs, cases = 0, 0
for D in range(1,9):
    universe = range(-D,D+1)
    laws = {(x,y): kernel(D,x,y) for x,y in product(universe,repeat=2)}
    for (x,y),p in laws.items():
        for (z,w),q in laws.items():
            cost = sum((p-q).values())
            bound = min(D,diameter(z-x,w-y))
            assert cost <= bound
            if x%D==y%D==0:
                assert cost == bound
            pairs += 1
    expected = Counter((v-u,w-v) for u,v,w in product(range(D),repeat=3))
    for x,y in product(range(D),repeat=2):
        actual = Counter()
        for u,a,b in product(range(D),repeat=3):
            m,h = read(D,x+a,y+b,u)
            actual[(x+a-m*D,y+b-h*D)] += 1
        assert actual==expected
        cases += 1
print('Grid law pairs',pairs,'dither checks',cases)

# Histogram of the random sum, built forward. Use the exact worst event
# for the test function in smoothed_event.
seed = Random(435978)
cases = 0
for D in range(1,22):
    steps = [h for h in range(1,D+1) if gcd(h,D)==1]
    for P,Q in [(1,1),(1,3),(5,2)]:
        M = P+Q
        N = D**2
        hist = [1]+[0]*(D-1)
        for _ in range(N):
            h = seed.choice(steps)
            hist = [Q*hist[i]+P*hist[(i-h)%D] for i in range(D)]
        assert sum(hist)==M**N
        worst = sum(max(0,D*v-M**N) for v in hist)
        for k in (0,1,N//2,N):
            tail = N-k
            lhs = (D*D)**tail * P*Q*k * worst**2
            rhs = (M*M)**(k+1)*D**4*(M*M*D*D-P*Q)**tail
            assert lhs<=rhs
            cases += 1
print('Integer smoothing checks',cases)

def row(z,d,k):
    return sum(comb(k,j)*z**j*d[j] for j in range(k+1))

data = [seed.randrange(-100,101) for _ in range(65)]
out = [row(-2,data,k) for k in range(65)]
for k in range(65):
    assert row(-1,out,k) == 2**k*data[k]
    for l in range(65):
        value = sum(comb(k,i)*comb(l,j)*(-1)**(i+j)*comb(i+j,i)
                    for i in range(k+1) for j in range(l+1))
        assert value == int(k==l)
print('Gram entries',65**2,'and inverse rows',65)
