"""Checks strip identities from a separate polynomial recurrence and exact finite graph laws."""
from fractions import Fraction as F
from math import factorial
from collections import defaultdict
import mpmath as mp

def poly(u):
    return [F((-1)**k*(u-k)**k, factorial(k)) for k in range(max(1,u))]

def mul(a,b):
    c = [0]*(len(a)+len(b)-1)
    for i,x in enumerate(a):
        for j,y in enumerate(b):
            c[i+j] += x*y
    return c

def coefficient(n,p,q):
    # Multiply by Q(-z); denominator now even. Extract even or odd indices.
    while n:
        neg = [x*(-1 if i%2 else 1) for i,x in enumerate(q)]
        p = mul(p,neg)[n%2::2]
        q = mul(q,neg)[::2]
        n //= 2
    return p[0]/q[0]

def exact_strip():
    tests=0
    for w in range(1,9):
        # Piecewise-polynomial density with the exponential weight removed.
        # On [j,j+1] use powers of y-j.
        f = [[F(1)] for j in range(w)]
        for h in range(1,13):
            values = [a[0] for a in f]+[sum(f[-1])]
            for y,v in enumerate(values):
                assert v==coefficient(h-1,poly(w-y),poly(w+1))
                tests+=1
            primitives = [[F(0)]+[a/F(i+1) for i,a in enumerate(row)] for row in f]
            new=[]
            total=F(0)
            for j,q in enumerate(primitives):
                total+=sum(q)
                new.append([total]+(primitives[j+1][1:] if j+1<w else []))
            f=new
    print(f'Exp-minus-one strip: {tests} rational one-step integration vs generating-function densities.')

def numerical_strip(w,h,dps):
    # Bostan-Mori performed on scaled series with z -> a*z.
    with mp.workdps(dps):
        a = mp.exp(mp.pi**2/(2*w*w)-1)
        def coeffs(u):
            return [a**k*p.numerator/p.denominator for k,p in enumerate(poly(u))]
        return [a*mp.exp(-y)*coefficient(h-1,coeffs(w-y),coeffs(w+1))*w**3 for y in (0,w)]

def law_of_records():
    # Compare retaining actual eligible graph parents to sequential categorical
    # rates (probabilities per vertex) on a small rational arrival grid.
    cases=0
    for numerator in (1,2,4):
        p=F(numerator,5)
        for w in (F(4,5),F(7,4),F(7,2)):
            for times in [(F(k*2,3) for k in range(1,7)),(F(k*k,6) for k in range(1,7))]:
                grid=tuple(times)
                states={(0,):F(1)}
                for t in grid:
                    new=defaultdict(F)
                    for state,prob in states.items():
                        elig=[i for i in state if 0<=t-i-1<=w]
                        direct=defaultdict(F)
                        for mask in range(1<<len(elig)):
                            m=mask.bit_count()
                            val=next((x+1 for k,x in enumerate(elig) if mask>>k&1),None)
                            direct[val]+=p**m*(1-p)**(len(elig)-m)
                        ranked=defaultdict(F)
                        for i,parent in enumerate(elig):
                            ranked[parent+1]+=p*(1-p)**i
                        ranked[None]+=(1-p)**len(elig)
                        assert direct==ranked and sum(ranked.values())==1
                        for val,chance in direct.items():
                            result=state if val is None else tuple(sorted((*state,val),reverse=True))
                            new[result]+=prob*chance
                        cases+=1
                    states=new
                    assert sum(new.values())==1
    print(f'Eligible parents: {cases} exact state/arrival tests against exhaustive edge masks.')

if __name__=='__main__':
    exact_strip()
    law_of_records()
    print('width steps   w^3 K_h(0,0)   w^3 K_h(0,w)')
    for w in [6,12,24,48]:
        for h in [w*w,w**3]:
            lower = numerical_strip(w,h,4*w+60)
            upper = numerical_strip(w,h,6*w+130)
            assert all(x>0 and abs(x/y-1)<1e-20 for x,y in zip(lower,upper))
            print(w,h,*[mp.nstr(x,10) for x in upper])
    print('Two precisions agree within 1e-20 relative. This is not interval arithmetic.')
