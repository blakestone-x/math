"""Exact checks for the two-slope construction of many.md, Sections 1 and 8.
This tests the finite-N equations before the continuation in h and epsilon.
"""
from fractions import Fraction as Q

if not __debug__:
    raise RuntimeError('Do not disable assertions')


def check(n):
    s = Q(3,2)
    eta = Q(1, 1000*n*n)
    rad = eta/100
    delta = 10*n*eta
    N = 10**6*n*n*(n+1).bit_length()
    assert s*(1+delta)<2 and s*(1-delta)>1

    def b(x):
        return 2/(x+eta)

    c0 = 1/(1-eta) + (b(2)+4)/2
    def c(x):
        return c0 - (x-1)*(b(x)+4)/x

    prev = None
    for j in range(1,n+1):
        x = 2+4*j*eta
        w = (b(x)+4)/x
        assert 2<x<3 and 0<w<3
        assert b(x)==-4+w*x and c(x)==c0-w*(x-1)
        assert abs(1+1/c(x)-(x-eta))<eta/4
        if prev:
            assert prev[0]-b(x)>eta
            assert prev[1]-c(x)>eta
        prev = b(x),c(x)
        for r,v in [(0,b(x)),(1,c(x))]:
            for t in (v-rad,v+rad):
                assert 1<s/t<2 and abs(r+(2-r)/t-2)<delta
                # Check signed arguments divided by N at this and the two
                # neighboring samples. All other samples follow by monotonicity.
                y = r-2+t*(x-r)
                assert y-4*t*eta < -eta/2 and y+4*t*eta>eta/2
                assert y < -eta/2 if r==0 else y>eta/2

    # Residual and row-sum derivative errors bounded with w<3 and x<3.
    # A wrong-side logistic tail and its logit derivative are at most exp(-N eta/2).
    exponent = (N*eta/2)//1
    tail = Q(1,2**exponent)
    assert 20*n*tail < rad/2
    assert 60*n*N*tail < Q(1,4)
    print('targets',n,'N',N,'bias',2*s*N*delta,
          'tail at most 2^(-%d)'%exponent)


if __name__=='__main__':
    for n in (2,5,10,100,1000):
        check(n)
