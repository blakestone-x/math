"""Exact finite checks of the binary renewal estimate. Run with Python 3."""
from math import comb, factorial
from fractions import Fraction

def children(m,x):
    # Enumerate every possible single deletion, then ignore duplicates.
    return {(x>>(j+1)<<j) | (x & ((1<<j)-1)) for j in range(m)}

def sign(m,x):
    if (x>> (m-1)) != (x&1):
        return 0
    opposite=bin(x).count('1')
    if x&1: opposite=m-opposite
    return (-1)**opposite

def check(limit=15):
    # z0 lies in (1.278,1.279). Bound exp by its Taylor polynomial and a geometric tail.
    lo,hi=Fraction(1278,1000),Fraction(1279,1000)
    def partial(z):
        return sum(z**k/factorial(k) for k in range(12))
    assert (lo-1)*(partial(lo)+lo**12/factorial(12)/(1-lo/13))<1
    assert (hi-1)*partial(hi)>1
    assert 2/lo<Fraction(1565,1000)
    h2=Fraction(1,5)*(2-Fraction(1,5))/2
    h3=Fraction(1,25)*(3-Fraction(1,5))/6
    assert min(h2**3,h2*h3/2)>Fraction(1,1000)
    # D^j 1, (m+1)! times integral of G and m! times G_1 on each level.
    powers=[[1]]
    integrated=[1]
    residual=[[1]]
    print('length words negative_weights zero_weights negative_residuals')
    for m in range(1,limit+1):
        new_powers=[]
        new_integrated=[]
        new_residual=[]
        fac=factorial(m)
        scale_g=[(-1)**j*fac//factorial(j) for j in range(m+1)]
        scale_f=[(-1)**j*factorial(m+1)//factorial(j+1) for j in range(m+1)]
        coeff=[comb(m,k)*(k-1) for k in range(m+1)]
        for x in range(1<<m):
            ys=children(m,x)
            a=[1]+list(map(sum,zip(*(powers[y] for y in ys))))
            new_powers.append(a)
            G=sum(v*c for v,c in zip(a,scale_g))
            f=sum(v*c for v,c in zip(a,scale_f))
            assert abs(G)<=fac and abs(f)<=factorial(m+1)
            # Independent renewal convolution at time 1.
            expected=0
            for k in range(2,m+1):
                prefix=x>>(m-k)
                suffix=x & ((1<<(m-k))-1)
                expected+=coeff[k]*sign(k,prefix)*residual[m-k][suffix]
            assert G==expected
            # Verify integration and explicit repair by deleting the final position.
            cover=sum(max(integrated[y],0) for y in ys)
            assert sum(integrated[y] for y in ys)==fac-G
            assert cover+max(G,0)>=fac
            new_integrated.append(f)
            new_residual.append(G)
        assert sum(new_residual)==(m%2==0)*fac
        # Sufficient bound using a rational number slightly above z0.
        assert sum(map(abs,new_residual))*hi**m<=fac*2**m
        # If all positive residuals are added to any one child each, total mass agrees.
        cost=sum(max(0,w) for w in integrated)+sum(max(0,w) for w in new_residual)
        assert (m+1)*cost>=fac*2**m
        assert cost<=Fraction(fac*2**m,m+1)+sum(max(0,-w) for w in integrated)+sum(map(abs,new_residual))
        powers,integrated=new_powers,new_integrated
        residual.append(new_residual)
        print(m,1<<m,sum(x<0 for x in integrated),integrated.count(0),sum(x<0 for x in new_residual))
    print('Passed all checks for',(1<<(limit+1))-2,'nonempty binary words.')

if __name__=='__main__':
    check()
