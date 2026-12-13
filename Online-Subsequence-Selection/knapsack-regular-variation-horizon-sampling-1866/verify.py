"""Exact algebra diagnostics for the all-law sampling threshold.
The heat checks are moment identities, not estimates of remainder decay.
The size laws below are local rational fixtures; no limiting test is inferred.
"""
from fractions import Fraction as F
from math import comb, prod


def heat(c):
    # Gaussian and positive-part moments:
    # int x^(2j) E(bZ-|x|)_+ dx=E(bZ)^(2j+2)/((2j+1)(2j+2)).
    def moment(r, j):
        return (r*c)**j * prod(range(1, 2*j, 2))
    def K(j):
        return moment(1, j+1)/((2*j+1)*(2*j+2))
    def convolve(p, r):
        table = [F(0)]*len(p)
        for i, mass in enumerate(p):
            for j in range(i//2+1):
                table[i-2*j] += mass*comb(i, 2*j)*(
                    K(j) if r is None else moment(r,j))
        return table
    count = 0
    for d in range(19):
        p = [F(0)]*d+[F(1)]
        pp = [F(0)]*(d+1)
        if d >= 2: pp[d-2] = F(-d*(d-1))
        q = [F(0)]*(d+1)
        for L in range(8):
            q = [x+y for x,y in zip(q,convolve(pp,L))]
            lhs = convolve(q,None)
            rhs = [x-y for x,y in zip(p,convolve(p,L+1))]
            assert lhs == rhs
            count += 1
    return count


def pullback():
    # gamma=1/k, s*=1/m^2, v*=s*^k, v=v* u^k.
    # Price primitive bump B=(d/dx)(1-x^2)^3 on [-1,1].
    # CDF at the transported size is an integral of g over rank.
    count=0
    delta=F(1,10000)
    for k in range(2,8):
        d=k-1
        for m in (4,8,16,32,64):
            s=F(1,m*m)
            vstar=s**k
            for j in range(-24,25):
                u=1+F(j,16*k*m)
                v=vstar*u**k
                x=(v/vstar-1)*m
                if abs(x)>1: continue
                C=(1-x*x)**3
                B=-6*x*(1-x*x)**2
                q=6*(1-x*x)*(1-5*x*x)
                g=1/(s*u)+delta*m*B
                w=1/(s*vstar*k*u**(k+1))+delta*q/(vstar*s)
                A=F(k,d)*(vstar/s)*u**d+delta*vstar*C
                assert min(g,w,A)>0
                # Differentiate the polynomials in u independently.
                dx=m*k*u**d
                dv=vstar*k*u**d
                dC=(-6*x+12*x**3-6*x**5)*dx
                dB=(-6+36*x*x-30*x**4)*dx
                dA=k*(vstar/s)*u**(d-1)+delta*vstar*dC
                dg=-1/(s*u*u)+delta*m*dB
                assert dg==-w*dv and dA==g*dv
                t=1/g
                f=dA/(-dg/(g*g))
                assert f==g**3/w and t*dA==dv
                assert abs(A/(F(k,d)*t**d)-1)<=F(1,25*m)
                assert abs(t*f/A-d)<=F(1,2)
                # Pushforward Jacobian even with a different test center.
                for ratio in (F(9,10),F(1),F(11,10)):
                    for root in (F(4,5),F(7,6)):
                        h=(ratio-1)*m
                        xr=(v/(vstar*ratio)-1)*m/root
                        assert h+ratio*root*xr==x
                        jac=vstar*ratio*s*root**2
                        assert jac*w==ratio*root**2*(1/(k*u**(k+1))+delta*q)
                count+=1
    return count


def gaps():
    count=0
    for k in range(2,32):
        a=1-F(1,2*k)
        for j in range(2,52):
            # Exponents to base 2 of center, slow multiplier and witness gap.
            x=j*2**j
            y=(j+1)*2**(j+1)
            L=-F(2*x,j)
            R=-F(2*y,j+1)
            assert abs((R-L)/(y-x))<=F(6,j)
            assert x+(-F(x,k)+L)/2==x*(a-F(1,j))
            assert (1-F(1,j)<a)==(j<2*k)
            count+=1
    assert 1-F(1,2)/(1+F(1,19))==F(525,1000)
    # A direct check of the integer midpoint convention including odd gaps.
    primes=[]
    for z in range(2,10001):
        if all(z%p for p in primes if p*p<=z): primes.append(z)
    for p,q in zip(primes,primes[1:]):
        assert max(min(x-p,q-x) for x in range(p,q+1))==(q-p)//2
    return count,len(primes)-1


if __name__=='__main__':
    if not __debug__: raise SystemExit('Run with assertions enabled')
    print("finite heat-series identities:",sum(heat(c) for c in (F(3,5),F(2,3),F(5,6),F(16,17))))
    n=pullback()
    print("exact transported CDF, elasticity and moment tests:",n)
    print("recentered price and Jacobian tests:",6*n)
    r,p=gaps()
    print("boundary slope and power tests:",r)
    print("prime-gap integer midpoint tests:",p)
    print("PASS: finite diagnostics only")
