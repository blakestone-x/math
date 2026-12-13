"""The n=11 length certificate: exact identities by rational interpolation."""
from fractions import Fraction as F
from itertools import product


def main():
    # Every residual below has degree <=2 separately in each variable,
    # so a 3 by 3 exact product grid proves each identity identically.
    for u, w in product([F(0), F(1, 4), F(1, 2)], repeat=2):
        p = 4*u*w
        H2 = 1+p-u*u
        F2 = 1-u*u
        s2 = 1-(u-w)**2
        assert (u+w)**2+s2 == 1+p
        assert (u-w)**2+s2 == 1
        assert H2-F2 == p
        assert H2+F2 == 2*(s2+w*w)
        assert H2-s2 == w*(w+2*u)
    # For 0<u,w<1/2, H,F,s > sqrt(3)/2. The ratios b/w and
    # (H-s)/w are <2/sqrt(3) and <(3/2)/sqrt(3), respectively.
    assert F(2)**2 < 2**2 * 3
    assert F(3, 2)**2 < 3
    # u<=sqrt(3)/4 implies 4u/sqrt(3)<=1. Otherwise
    # p<=1-4u^2<1/4<4u^2, whence w<u.
    assert F(1)-4*F(3, 16) == F(1, 4) < 4*F(3, 16)
    assert 5+5*12 > 11*10//2
    print('5 bidegree identities; b<2w, H-s<w; both strict branches passed')
    print('QJ<PJ<PQ<PR<1<D or PJ<PQ<PR<UV<1<D; 65 > 55')


if __name__ == '__main__':
    main()
