"""Continue the exact Eulerian weighted-fiber check beyond row 20.

Place next to the stability lift's verify.py. No nonstandard libraries.
"""
from fractions import Fraction
from math import prod
from verify import (euler, fiber, disc_poly, digest, certify_positive,
                    sturm_count, sturm_variations, discriminant)

def main():
    f = list(map(Fraction, [-3,-2]))
    f += [Fraction(-1,2),Fraction(-1,3)]
    g = [Fraction(-13,6),Fraction(-1),Fraction(-6,13)]
    u = [prod(x-y for y in g)/prod(x-y for j,y in enumerate(f) if j!=i)
         for i,x in enumerate(f)]
    derivative = -2*sum((u[i]-u[j])/(x-y) for i,x in enumerate(f) for j,y in enumerate(f[:i]))
    if derivative != Fraction(-643,4680):
        raise ArithmeticError("generic derivative counterexample mismatch")
    print("palindromic interlacing, log discriminant derivative",derivative)
    A = euler(24)
    a=fiber(A,13,-128)
    st=sturm_variations(a)
    disc=discriminant(a)
    if st!=(11,1) or disc>=0:
        raise ArithmeticError("negative fiber counterexample mismatch")
    print("negative fiber",13,-128,len(a)-1,*st,"disc sign -1",digest([disc]))
    expected = {
        21:([29],2,1),
        22:([29,31],6,5),
        23:([31,33],8,7),
        24:([31,33,35],9,8),
    }
    for n in range(21,25):
        d=n-1
        make=lambda v:fiber(A,n,v)
        c=disc_poly(make,d)
        if c[0]<=0 or c[0]!=c[-1] or c[0]!=discriminant(make(0)) or sturm_count(make(0))!=d:
            raise ArithmeticError((n,"end discriminant or initial roots"))
        bad=[i for i,v in enumerate(c) if v<=0]
        if any(c[i]>=0 for i in bad):
            raise ArithmeticError((n,"zero instead of negative coefficient"))
        # Coefficients in the unnormalized Bernstein basis of
        # (1-s)^D Disc(W_{n,s/(1-s)}) are exactly c.
        leaves,depth=certify_positive(c,max_depth=20)
        if (bad,leaves,depth)!=expected[n]:
            raise ArithmeticError((n,bad,leaves,depth))
        print("negative coefficient indices",n,bad,flush=True)
        print("positive compactified fiber",n,d*(d-1),len(c),leaves,depth,digest(c),flush=True)

if __name__=="__main__":
    main()
