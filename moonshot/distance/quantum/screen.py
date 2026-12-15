"""Exact family-specific distance and dimension test over GF(2), Python 3.10+."""
from math import gcd
from scan import rem

def power_mod(a,n,f):
    v=1
    def mul(a,b):
        result=0
        while b:
            if b&1: result ^= a
            b >>= 1
            a <<= 1
        return rem(result,f)
    while n:
        if n&1: v=mul(v,a)
        n >>= 1
        a=mul(a,a)
    return v

def parameters(L,M,s=1,t=1):
    # Base periods (3L,M), cover (3sL,tM), z=x^(sL) in BOTH codes.
    if min(L,M)<4 or min(s,t)<1 or s*L%3!=1 or M%3:
        raise ValueError('Require L,M>=4, s,t>=1, sL=1 mod 3 and M=0 mod 3')
    def level(D,E):
        f=(1<<D)|1
        a,b=f,power_mod(3,E,f)^1
        while b: a,b=b,rem(a,b)
        deg=a.bit_length()-1
        return (6*D*E,4+2*deg,6 if deg else 2*min(D,E))
    return level(L,M),level(s*L,t*M)

if __name__=='__main__':
    from scan import delta
    for L in range(4,40):
        for M in range(6,120,3):
            for s in range(1,12):
                if s*L%3!=1: continue
                p,c=parameters(L,M,s,1)
                assert p[1]==4+2*delta(L,M) and c[1]==4+2*delta(s*L,M)
    print("Cross-check against linear polynomial powering passed")
    for case in ((7,6,7,1),(7,6,1,7),(4,21,7,1),(16,21,7,1),(13,273,1,3),(10,6,1,5)):
        print(case, parameters(*case))
    for j in range(5):
        N=4**j
        M=3
        while M<49*N:M*=3
        base,up=parameters(7*N,M,7,1)
        assert parameters(7*N,M,1,7)==(base,(up[0],16,6))
        assert base[1:]==(4,14*N) and up[1:]==(4,98*N)
        print("same base",base,"two covers",up,(up[0],16,6))
