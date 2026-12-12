"""Exact finite checks of the tilted Newton criterion; standard library only."""
from fractions import Fraction as F
from itertools import combinations, permutations
from math import factorial, prod

def newton(rows, order):
    powers = [sum(w*x**j for w,x in rows) for j in range(order+1)]
    e = [F(1)]
    for k in range(1,order+1):
        e.append(sum((-1)**(j-1)*powers[j]*e[k-j] for j in range(1,k+1))/k)
    return e

xs = [F(1,i) for i in [2,2,2,3,4,4,7,13,15]]
e = newton([(1,x) for x in xs],14)
for k in range(15):
    assert e[k] == sum(prod(c) for c in combinations(xs,k))
# Two half masses with coincident, then separated, projected weights.
for j in range(1,21):
    x,y=F(1,2),F(1,j+1)
    vals=newton([(F(1,2),x),(F(1,2),y)],2)
    assert vals[2]==-(x-y)**2/8
print("PASS: exact product and Newton recursion; collision and every tested split.")

# Fractional powers: first negative coefficient and alternating tail.
for n in range(15):
    t=F(n)+F(1,7)
    vals=newton([(t,F(1,3))],50)
    for k in range(1,51):
        assert vals[k]==vals[k-1]*(t-k+1)/(3*k)
        assert (vals[k]<0)==(k>=n+2 and (k-n)%2==0)
print("PASS: 750 generalized binomial coefficients and defect signs.")

def partitions(n):
    if not n:
        yield ()
        return
    for pp in partitions(n-1):
        yield pp+((n-1,),)
        for i in range(len(pp)):
            yield pp[:i]+(pp[i]+(n-1,),)+pp[i+1:]
points = [1,1,2,3,4,5,5]
windows = [(1,3),(2,5),(3,4),(1,2),(2,4),(3,5),(1,5)]
def fits(i,x):return windows[i][0]<=x<=windows[i][1]
for k in range(1,8):
    def term(bl):
        mass=sum(all(fits(i,x) for i in bl) for x in points)
        return (-1)**(len(bl)-1)*factorial(len(bl)-1)*mass
    lhs=sum(prod(term(bl) for bl in pp) for pp in partitions(k))
    rhs=sum(all(fits(i,x) for i,x in enumerate(copies))
            for copies in permutations(points,k))
    assert lhs==rhs
print("PASS: overlapping windows through seven slots, including repeated levels.")
