"""Finite algebraic checks for the clustered and joint-budget review.

No claim about analytic convergence is inferred from finite samples.
Requires Python 3.9+.
"""
from fractions import Fraction as Q
from itertools import permutations


def winding_check():
    # Integrate each affine attenuation density by its endpoint average.
    def integral(line, a, b):
        return (b-a)*(line(a)+line(b))/2
    def dense(u):
        return 2-4*u
    def sparse(u):
        return Q(3,2)-2*u
    single = integral(dense,Q(0),Q(1,2))
    assert single==Q(1,2)
    # Quadratic identity, so three distinct rational arguments suffice.
    for a in (Q(1,8),Q(1,4),Q(3,10)):
        pair_end = integral(sparse,Q(0),a)+integral(dense,a,Q(1,2))
        cost = (2*single+4*pair_end)/2
        assert cost==Q(11,8)+2*(a-Q(1,4))**2
        if a==Q(1,4):
            assert cost/4==Q(11,32)
            assert pair_end==Q(7,16)
    print('Winding coefficient 11/8, joint coefficient 11/32 in units of 1/pi^2.')


def offdiagonal_check():
    # The (i,j) entry of Q D Q with monomial Q can be nonzero only at
    # j=perm(perm(i)). Phases cannot change the support.
    count=0
    for perm in permutations(range(4)):
        if not all(perm[perm[i]]==i for i in range(4)): continue
        count+=1
        for i in range(4):
            for j in range(4):
                for k in range(4):
                    if perm[i]==k and perm[k]==j:
                        assert i==j
    assert count==10
    print(f'Diagonal preservation for all {count} four-mode involutions.')


def check_jacobians():
    # Centered derivative formula exact for cubics after Richardson correction.
    def deriv(f,x):
        def sym(h):
            return (f(x+h)-f(x-h))/(2*h)
        return (4*sym(Q(1,2))-sym(Q(1)))/3
    def j(p,b,s):
        return s*s*(p+Q(1,2))-s*b
    def e(p,b,s):
        return s**3*(p**2+p+Q(1,3))-s*s*b*(2*p+1)+s*b*b
    for k in range(1,31):
        d=Q(31+k,31)
        def comp(s,b):
            return d*j(d,d,s)+b*j(-d,b,s)
        def loss(s,b):
            return sum(e(p,t,s)-Q(2,3)*j(p,t,s) for p,t in ((d,d),(-d,b),(Q(0),Q(0))))
        assert comp(1,-d)==loss(1,-d)==0
        for p in (-d,Q(0),d):
            for fun in (j,e):
                assert deriv(lambda s:fun(p,p,s),Q(1))==p+1
                assert deriv(lambda b:fun(p,b,1),p)==-1
        a=deriv(lambda s:comp(s,-d),Q(1))
        b=deriv(lambda b:comp(1,b),-d)
        c=deriv(lambda s:loss(s,-d),Q(1))
        t=deriv(lambda b:loss(1,b),-d)
        assert (a,b,c,t)==(2*d*d,d+Q(1,2),Q(1),-Q(1,3))
        assert a*t-b*c < -2
    J,D=Q(3,2),Q(1)
    assert Q(8,9)*J**3/D**2==3
    assert Q(8,9)*3*J**2/D**2==6
    assert Q(8,9)*(-2)*J**3/D**3==-6
    print('Moment derivatives, gain gradient and 30 rational joint Jacobians verified.')


if __name__=='__main__':
    winding_check()
    offdiagonal_check()
    check_jacobians()
