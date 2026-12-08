#!/usr/bin/env python3
"""Independent rational replay of exp(log)=odd-block product, including q=2."""
from fractions import Fraction
from math import factorial


def v2(n):
    n=abs(n)
    return (n & -n).bit_length()-1


def residue(f,k):
    z=f.denominator
    s=z & -z
    assert f.numerator % s == 0
    modulus=1 << k
    return ((f.numerator//s)*pow(z//s,-1,modulus))%modulus


def log_residue(q,count,precision):
    N=1 << q
    return residue(sum(-Fraction(N**a,a*(2*i+1)**a)
                       for i in range(count) for a in range(1,precision+1)),precision)


def exp_residue(value,k):
    return residue(sum(Fraction(value**a,factorial(a)) for a in range(k+1)),k)


def main():
    # For L=4t^2, the q=2 weighted gain of its n-th exponential term
    # at degree 2n can stay equal to one even as n grows.
    assert all(v2(4**n)-v2(factorial(n))-n==1 for n in (1,2,4,8,16,32,64))
    cases=0
    for q in range(2,8):
        for count in range(11):
            for k in (2,5,9,14,20):
                y=log_residue(q,count,2*k+8)
                lhs=exp_residue(y,k)
                rhs=Fraction(1)
                for i in range(count):
                    rhs*=1-Fraction(1 << q,2*i+1)
                assert lhs==residue(rhs,k), (q,count,k,lhs,residue(rhs,k))
                cases+=1
    print(f"{cases} exact exponential/logarithm block-product precision cases passed.")
    print("q=2 counterexample to weighted-only Taylor gain verified at seven degrees.")


if __name__ == "__main__":
    main()
