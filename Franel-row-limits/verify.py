"""Exact initial data and separate tests for normalized odd Franel differences.
Python 3.9+, standard library. Use python3 verify.py, without -O.
"""
from fractions import Fraction
from math import comb, factorial
from itertools import combinations


def v(a):
    if not a:
        return float("inf")
    b, c = a.numerator, a.denominator
    return (b & -b).bit_length() - (c & -c).bit_length()


def residue(x, modulus):
    return (x.numerator * pow(x.denominator, -1, modulus)) % modulus


def coeffs(q, i):
    # Coefficients on the basis (z-1)...(z-i+1). Row 31 is padded
    # by zero weights when compared to row 63.
    n = 2**q-1
    w = [comb(n,k) * (comb(n,k)**2-1)**i for k in range(n+1)]
    a = 2 * factorial(i)
    values = []
    signed = [(-1)**k * x for k,x in enumerate(w)]
    for j in range(64):
        values.append(Fraction(sum(signed),a*2**(2*q-3)))
        signed = [k*x for k,x in enumerate(signed)]
    return values, Fraction(sum(w),a*2**(3*q-3))


def proof_table():
    print(' i  min v(d5)  d5[1]%16 d5[3]%4 d5[4]%4   min v(e6)  e6[3]/8 mod4   (C6-C5)/16 mod2')
    for i in range(1,10):
        a,c = coeffs(5,i)
        b,d = coeffs(6,i)
        e = [y-x for x,y in zip(a,b)]
        assert v(c)==0 if i==1 else v(c)>=1
        assert min(map(v,a)) >= 0 and min(map(v,e)) >= 3
        rest = [residue(a[1],16),residue(a[3],4),residue(a[4],4),
                residue(e[3]/8,4),residue((d-c)/16,2)]
        assert rest=={1:[2,1,0,1,1],2:[0,0,0,2,0]}.get(i,[0]*5)
        print(f'{i:2} {min(map(v,a)):8} {rest[0]:10} {rest[1]:7} {rest[2]:7} {min(map(v,e)):12} {rest[3]:12} {rest[4]:16}')
    print('The tail i >= 10 is zero at every displayed residue precision.')


def direct():
    # Generate the row modulo 2^144 by removing the power of 2 from
    # each quotient before inversion. These tests do not use the proof.
    bits=144
    mod=2**bits
    exps=sorted(set(list(range(1,32,2))+[3+(1<<i) for i in (5,12,26,50,72)]))
    history={}
    checks=0
    for q in range(5,15):
        n=2**q-1
        row=[1]
        for j in range(1,2**(q-1)):
            a=v(j)
            row.append((row[-1]*((2**(q-a))*pow(j>>a,-1,mod)-1))%mod)
        if q<=10:
            assert all(comb(n,j)%mod==b for j,b in enumerate(row))
        F={r:2*sum(pow(x,r,mod) for x in row)%mod for r in exps}
        now={}
        for r,t in combinations(exps,2):
            den=2**(3*q-3)*(r-t)
            b=Fraction(F[r]-F[t],den)
            assert bits-v(den)>=q and v(b)==0
            assert residue(b,8)==3*(r+t-1)%8
            for p,old in history.items():
                assert v(b-old[r,t])==p-1
                checks+=1
            now[r,t]=b
        history[q]=now
        print(f'q={q:2}, normalized (1,3) mod 2^14 = {residue(now[1,3],2**14):5}')
    print(f'Passed {checks} cross-row comparisons of odd-exponent pairs.')


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError('Enable assertions.')
    proof_table()
    direct()
