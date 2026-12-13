"""Non-author exact branch checks for 2420; run with python3 -IB."""
from fractions import Fraction as Q
from math import isqrt
from itertools import permutations, product

assert __debug__
assert (3-Q('.172'))**2 < 8
assert 2*Q('.96')/11+Q(1,121)>Q('.172')
assert 2*Q('.86')/11+Q(1,121)>Q('.16')
assert 8*(Q('.4')-Q('.4')**3/3)+Q('.5')/Q('1.1') > Q(22,7)
assert Q('.86')**2 < Q(3,4)
assert Q('.96')**2 < Q(15,16)
assert Q('.14')**2*27 < 1
assert Q('.4')-1/(Q('3.2')*11**2)>Q('.39')
assert (Q('.72')+1/(Q('1.6')*11))**2<Q(39,64)
assert 3000**2 * (1<<32) < (1<<63)
assert 81*37514 + 8597284 == 4004998 + 5337599 + 1791278 + 502043
# Crossing diameters among three upper/lower choices reverse flank ranks
# when both lists are read from U.  In cyclic order, the lower list is
# reversed relative to its reading order, so crossing requires anti-sorting.
assert [p for p in permutations(range(3))
        if all(p[i]>p[j] for i in range(3) for j in range(i+1,3))]==[(2,1,0)]

grid=1<<16
signed=allowed=clipping=0
def floor(x):
    return x.numerator//x.denominator
def ceil(x):
    return -floor(-x)
for M,t,v,w in product((12,16,20,25), (Q(1,8),Q(1,5),Q(1,4)),
                      (Q(4,3),Q(3),Q(6),Q(15),Q(26),Q(39)),
                      (Q(1,9),Q(1,3),Q(2,3),Q(3,4),Q(9,10),Q(1))):
    X=4*t*M/(1+t*t)
    f=(1-t*t)*M/(1+t*t)
    H=1+f
    DS=M*M+2*f+1
    assert DS==H*H+X*X/4 and f*f==M*M-X*X/4
    assert 10<H<27 and (M+Q('.86'))**2 < DS < (M+1)**2
    d=2*w/(1+w*w)
    u=(v+1/v)/2
    r,s=(u+d)/2,(u-d)/2
    a=(1+u*d)/2
    b=(v-1/v)*(1-w*w)/(4*(1+w*w))
    assert a*a+b*b==r*r and (a-1)**2+b*b==s*s
    assert 4*b*b==(u*u-1)*(1-d*d)
    if r>M: continue
    for sign in (-1,1):
        L=(a-H)**2+(sign*b-X/2)**2
        R=(a-H)**2+(sign*b+X/2)**2
        assert min(L,R)==DS+r*r-2*H*a-X*b
        assert max(L,R)==DS+r*r-2*H*a+X*b
        assert R-L==2*sign*b*X
        signed += 1
        if max(L,R)<=M*M:
            assert r>=1 and a>=1+(r*r-1+X*b)/(2*H)
            allowed+=1
    # Monotone interval branch after clipping a, with a direct
    # comparison against exact true b on rational inputs.
    hi=ceil(r*grid); lo=floor(a*grid)
    diff=(hi*hi+grid-1)//grid - (lo*lo)//grid
    assert diff>=0
    top=isqrt(diff*grid)+1
    assert grid*b<=top
    if b>0 and (b*grid).denominator!=1:
        assert isqrt(floor(b*b*grid*grid)) < b*grid
        clipping+=1
    # Exact minimization identity used for the Y-radius increment.
    lower=(r+Q('.86'))**2-r*r-2*(r+Q('.86'))+2+(r*r-1)/H
    assert lower==(r-Q('.14')*H)**2/H+(H-1)*(1/H-Q('.14')**2)>0
print('signed contact tests, M-eligible tests, nonintegral ordinates:',signed,allowed,clipping)
print('strict scalar bounds, reversed flank matching, minima and tree counts OK')
