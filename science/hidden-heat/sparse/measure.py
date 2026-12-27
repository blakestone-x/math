"""Direct moment equality checks with no use of the conjugation matrix.
Python 3.10+. Includes unit uniform sources, terminal actuation and
independent power injections on all eight fixed sites of the 14-site pair.
"""
from fractions import Fraction as F
from finite import build, solve, identity

def matvec(A,v):
    return [sum(a*b for a,b in zip(row,v) if a and b) for row in A]

def dot(a,b):
    return sum(x*y for x,y in zip(a,b))

def main():
    if not __debug__:raise RuntimeError('Enable assertions')
    L,_,b=build(3,True)
    K,_,a=build(3,False)
    n=len(b)
    assert a==b and n==14
    fixed=list(range(6,n))
    columns=[[1]*n,b]+identity(n)[6:]
    count=0
    for f in columns:
        x=y=f
        for i in range(2*n):
            assert [x[j] for j in fixed]==[y[j] for j in fixed]
            assert dot(b,x)==dot(b,y)
            count+=len(fixed)+1
            x,y=matvec(L,x),matvec(K,y)
    print(count,'exact scalar Markov parameter comparisons matched.')
    print('10 inputs, 9 outputs, orders 0 through 27.')
    hot=solve(L,[1]*n)
    cold=solve(K,[1]*n)
    assert hot[6:]==cold[6:]
    assert max(hot)/max(cold)==F(13,12)
    print('Hot/cool steady site rises')
    for j,(x,y) in enumerate(zip(hot,cold)):
        print(('%2d'%j),str(x).rjust(8),str(y).rjust(8),
              'accessible' if j in fixed else 'hidden')
    print('Exact peak ratio',max(hot)/max(cold))

if __name__=='__main__':main()

