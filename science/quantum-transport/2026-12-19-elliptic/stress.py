"""Independent cross-check of budget.py using complete elliptic integrals.

Run with python3 -B stress.py /path/to/budget.py.
"""
import importlib.util
import pathlib
import sys
from fractions import Fraction as F
import mpmath as mp


def load(path):
    spec=importlib.util.spec_from_file_location('exactbudget',path)
    code=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(code)
    return code


def dec(v):
    return mp.mpf(v.numerator)/v.denominator


def elliptic(n):
    r=mp.sqrt(mp.mpf(n)/2)
    q0=mp.exp(-mp.pi*r)
    m=(mp.jtheta(2,0,q0)/mp.jtheta(3,0,q0))**4
    K=mp.ellipk(m)
    Kc=mp.ellipk(1-m)
    E=mp.ellipe(m)
    Ec=mp.ellipe(1-m)
    assert abs(Kc/K-r) < mp.mpf('1e-340')
    return 1-mp.pi*((K*Ec-Kc*E)/((2-m)*K*K)+(2-3*m)*Kc/((2-m)**2*K))


def main():
    code=load(pathlib.Path(sys.argv[1]))
    mp.mp.dps=520
    orders=[2,3,4,5,7,13,20,26,35,57,101,225,501,1000,2850,4500,13200]
    for n in orders:
        true=elliptic(n)
        for p in [1,5,25,100,275]:
            a,b=code.loss(n,p)
            assert 0<=a<b<1 and dec(a)<true<dec(b), (n,p)
        # Exact rational brackets straddling the true loss. The comparison
        # must refine adaptively, also at orders beyond the supplied tests.
        if n<=1000:
            a,b=code.loss(n,135)
            assert code.budget(a)==(n+1,2*n+2), n
            assert code.budget(b)==(n,2*n), n
        print('PASS order',n,'loss',mp.nstr(true,12))
    assert code.budget(F(99,100))==(2,4)
    # No width guarantee was specified at any requested guard count.
    a,b=code.loss(1<<5000,1)
    assert a==0 and b>0
    print('Extreme n, one place, coarse upper bound',mp.nstr(dec(b),10))
    a,b=code.loss(1<<5000,800)
    assert a==0 and b<F(1,10**12)
    print('Extreme n, 800 places, upper bound',mp.nstr(dec(b),10))
    for x in ('0','1','2','-1'):
        try:
            code.budget(x)
        except ValueError:
            pass
        else:
            raise AssertionError('Expected rejection of '+x)
    print('PASS coarse and extreme arguments and invalid tolerance checks')


if __name__=='__main__':
    main()
