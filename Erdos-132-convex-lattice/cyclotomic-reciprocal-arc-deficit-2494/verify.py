"""Exact guards for the two arcs. Python 3, standard library only."""
from fractions import Fraction as F
from math import gcd

def sin_upper(x):
    assert 0 <= x <= 1
    return x-x**3/6+x**5/120

def cos_lower(x):
    assert 0 <= x <= 1
    return 1-x**2/2+x**4/24-x**6/720

pi = F(22,7)   # upper bound, not an approximation for equality
assert 4*2*F('.99')/pi > 2
assert pi/13 < F('.242') < F(1,4)
assert cos_lower(pi/26) > F('.99')
assert 2*F('.242')**2 < F(1,4)
assert 1-F(1,4)-F(1,4)**2/3 > 0

def test(q,v,L,smax,rad,threshold,k):
    """v lower, L upper for gamma, smax upper for S, rad upper at v."""
    v,L,smax,rad,threshold = map(F,(v,L,smax,rad,threshold))
    assert pi/q < L and L/2 <= smax
    assert rad**2 > v*v-1+smax*smax
    assert v-2*L*(smax+rad)>threshold
    assert threshold > 2*sin_upper(k*L)
    print(q,'VT above',threshold,'and chord',k)

assert F('1.414')**2 < 2
test(17,'1.414','.185','.093','1.005','.74',2)
assert 2*cos_lower(5*pi/26)>F('1.64')
test(13,'1.64','.242','.121','1.306','.94',2)
assert 2*cos_lower(3*pi/14)>F('1.54')
test(21,'1.54','.15','.075','1.174','1.14',4)

assert (F('3.03')/2-F('.093'))**2 > 2+F('.093')**2
assert F('1.732')**2 < 3 and F('1.415')**2 > 2
# coefficient of gamma after transposition: -3.03+5 sqrt(2)/4 < 0.
assert F('1.732')-F('1.415')>(F('3.03')-5*F('1.414')/4)*F('.185')
assert 2*pi/13<F(1,2) and (2*pi/9)**2<F(1,2)
assert 2*pi/7<1-(pi/7)**2/2
g = F('.15')
assert cos_lower(g/2)-5*g>g and F('1.732')/2-g>2*g

rows=[]
for R, upper in [(7,F(5,7)),(9,F(1,2)),(11,F(1,2))]:
    # Every odd prime power strictly below this bound.
    lim = 2/(1-upper)
    assert lim <= 7
    for G in (3,5,15):  # all squarefree products of nonempty subsets
        if any(G%p==0 and p>=lim for p in (3,5)):
            continue
        q=G*R
        if q%4!=1:
            continue
        b=(q-1)//4
        for k in range(b+1,2*b):
            if 3*k>=q or gcd(k,q)!=G:
                continue
            rows.append((q,b,k))
            if q==21:
                continue
            d = {33:7,105:11}[q]
            assert gcd(q,d)==1
            small = lambda i: min((i*d)%q,(-i*d)%q)
            assert small(k)==G and F(small(2*b),q)>upper/2
            print('excluded',q,d,small(k),small(2*b))
rows.sort()
assert rows==[(21,5,6),(33,8,9),(105,26,30)]
print('CRT residuals before direct tests',rows)
print('all guards passed')
