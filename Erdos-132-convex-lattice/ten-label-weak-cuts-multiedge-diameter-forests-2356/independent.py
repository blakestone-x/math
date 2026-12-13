from fractions import Fraction as Q
from itertools import product
from math import comb
xs = [Q(76,100), Q(52,100), Q(36,100)]
sqrt3_upper = Q(1733,1000)
assert sqrt3_upper**2 > 3
bounds = [5*sqrt3_upper/12, sqrt3_upper/2, (2+sqrt3_upper)/4]
for x,b in zip(xs,bounds):
    lo=1-x*x/2+x**4/24-x**6/720
    assert 0<x<1 and lo>b
assert sum(xs)>Q(11,7)
for n in (21,22):
    budget=comb(n,2)-2
    assert budget<10*(n+1)
    print(n,budget,10*(n+1))
board=[(j,b) for j,b in product(range(3),repeat=2) if (j,b)!=(2,0)]
assert all(j-b<=1 for j,b in board)
pairs=0
for h in range(1,7):
    for q in range(1,h+1):
        for word in product(board,repeat=h-q):
            a=3*h+5
            j=sum(x[0] for x in word)
            b=sum(x[1] for x in word)
            for g in (q,q+1):
                for u,k,f,i in product((0,1),repeat=4):
                    c=2*g+2
                    E=max(j,2)+i
                    n=a+c+E+i
                    unit=a-3*h-u-k+2*(h-q)-b+4*q-f+c-g+E+j
                    debit=-sum(1-x+y for x,y in word)-(g-q)-u-k-f-i
                    assert unit-n==debit<=0
                    pairs+=1
print('exact cosine gates', len(xs), 'ledger instances', pairs)
