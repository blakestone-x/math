"""Exact base certificate for the binary Franel proof, plus independent checks.
Python 3.9+, standard library. Use python3 verify.py. Do not disable assertions.
"""
from math import comb, factorial
from fractions import Fraction
from itertools import combinations

def v2(a):
    if a==0: return float('inf')
    return (abs(a)&-abs(a)).bit_length()-1

def residue(x,mod):
    assert x.denominator%2==1, x
    return (x.numerator*pow(x.denominator,-1,mod))%mod

def base():
    # Coefficient indexed by i multiplies (z-1)...(z-i+1).
    # Its terms have 2-adic order at least 2*i before normalization.
    for q in (2,3,4,5):
        n=2**q-1
        u=[(-1)**k*comb(n,k) for k in range(n+1)]
        fr=[];mom=[]
        for i in range(1,8):
            w=[b*(b*b-1)**i for b in u]
            d=2*factorial(i)
            # Exact integer divisibility before passing to the 2-adic units.
            S=sum((-1)**k*x for k,x in enumerate(w))
            fr.append(residue(Fraction(S,d*2**(3*q-3)),8))
            if q==5:
                M=[sum(x*k**j for k,x in enumerate(w)) for j in range(32)]
                val=min(v2(x) for x in M)-v2(d)
                V=[residue(Fraction(M[j],d*128),mod)
                   for j,mod in ((1,16),(3,4),(4,2))]
                assert val>=7 and M[0]==0
                mom.append((val,*V))
        assert fr=={2:[3,4],3:[3,2],4:[1,6],5:[1,6]}[q]+[0]*5
        print(f'q={q}   Franel coefficients mod 8:',fr)
        if q==5:
            assert [v[1:] for v in mom]==[(2,1,0)]+[(0,0,0)]*6
            print('i   minimum v2(moment)    d1 mod 16  d3 mod 4  d4 mod 2')
            for i,row in enumerate(mom,1):print('%d   %6d                %3d       %3d       %3d'%(i,*row))

def direct():
    # Compute the row with literal binomials, independently of the proof.
    differences=ties=values=0
    for q in range(4,13):
        n=2**q-1; h=3*q-3
        b=[comb(n,k) for k in range((n+1)//2)]
        exps=list(range(1,40,2))+[65,129,257,513,1025,65537,1+2**30]
        mod=2**(h+36)
        F={r:2*sum(pow(a,r,mod) for a in b)%mod for r in exps}
        for e in (2,4,6,8,10,16,32,126,1024):
            assert v2(2*sum(pow(a,e,mod) for a in b)%mod)==q
        for r,t in combinations(exps,2):
            # Check the stronger divided difference mod 8.
            d=(F[t]-F[r])
            assert v2(d)==h+v2(t-r)
            assert residue(Fraction(d,2**h*(t-r)),8)==(3*(r+t-1))%8
            differences+=1
        for m in range(1,31):
            target=n+2 if n==h+m else min(n,h+m)
            if target+1>=h+36: continue
            s=2*sum(pow(a,1+2**m,mod) for a in b)%mod
            assert v2(s)==target
            values+=1
        # A separate, wider modulus at the transition, including large exponents.
        if q<=10:
            m=n-h
            for delta in (-1,0,1):
                x=m+delta; big=2**(n+3)
                s=2*sum(pow(a,1+2**x,big) for a in b)%big
                assert v2(s)==n+{-1:-1,0:2,1:0}[delta]
                ties+=delta==0
            print(f'q={q:2}: m={m:4} at equality, valuation {n+2}')
    print('Checked 81 even powers.')
    print(f'Checked {differences} distinct exponent pairs, {values} dyadic tests and {ties} transition triples.')
if __name__=='__main__':
    if not __debug__: raise RuntimeError('Run with assertions enabled.')
    base()
    direct()
