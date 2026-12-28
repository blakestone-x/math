"""Reproducible checks for phase.md. Python 3.10+ standard library.
The exact integer count for the index-three example includes all words.
The dyadic and irrational tests are floating-point Fourier diagnostics.
"""
from fractions import Fraction as Q
from math import cos, sin, pi
from decimal import Decimal as D, localcontext

def residue(x):
    return x-round(x)

def row_exception(nmax):
    # k=(1,-1), scalar t=1/3. Each triple of nonzero symbols has total
    # phase 3 exp(+-2pi*i/3). The six nonzeros together sum to -3.
    # The two zero-producing columns have total phase 2.
    # The fair critical walk barrier is 2.5, in step units log(2)/4.
    ordinary = {0:1}
    signed = {0:1}
    print('index-three character, fair bits and barrier 2.5')
    print('n  conditional coefficient  unconditioned coefficient')
    for n in range(1,nmax+1):
        def step(a,up):
            b={}
            for t,c in a.items():
                b[t-3]=b.get(t-3,0)+2*c
                if t+1<=2.5:
                    b[t+1]=b.get(t+1,0)+up*c
            return b
        ordinary=step(ordinary,6)
        signed=step(signed,-3)
        if n in (4,8,16,32,64,128,256):
            coeff=Q(sum(signed.values()),sum(ordinary.values()))
            assert abs(coeff)<=1
            print(n,f'{float(coeff):+.8e}',f'{float(Q(-1,8)**n):+.8e}')

def packets():
    # alpha_n=1+sum c_i*8^(-i*m), n=4m.
    # r[j] is the exact signed residual of alpha_n*8^j.
    print('base 8. n, packet coefficients, energy, axial Fourier moduli k=1,2,4,8')
    for m in (3,7,14,28):
        for cs in ((1,),(1,2),(1,2,4)):
            a=1+sum(Q(c,8**(i*m)) for i,c in enumerate(cs,1))
            n=4*m
            r=[residue(a*8**j) for j in range(n)]
            def coeff(k):
                z=1.
                for v in r:
                    t=abs(residue(k*v))
                    z*=sin(pi*float(Q(1,2)-t))**2
                return z
            val=[coeff(k) for k in (1,2,4,8)]
            if len(cs)==3 and m>=14:
                assert max(val)<1e-15
            energy=float(sum(t*t for t in r))
            print(n,''.join(map(str,cs)),f'{energy:.8f}',' '.join(f'{x:.7e}' for x in val))

def fair_base(nmax):
    # For this character only the first coordinate matters. Among the six
    # nonzero columns the factor sum is 2+4*cos(2*pi*t).
    print('critical base 2^(11/4), axial character k=1')
    print('n  conditional coefficient  unconditioned coefficient  energy')
    with localcontext() as c:
        c.prec=nmax+60
        B=D(2)**(D(11)/4)
        powers=[B**j if j%4 else D(2)**(j*11//4) for j in range(nmax)]
        t=[float(residue(x)) for x in powers]
    ordinary={0:1.}
    weighted={0:1.}
    raw=1.
    energy=0.
    for n,x in enumerate(t,1):
        def step(a,up):
            b={}
            for h,z in a.items():
                b[h-3]=b.get(h-3,0)+.25*z
                if h+1<=2.5:
                    b[h+1]=b.get(h+1,0)+up*z
            return b
        a=(2+4*cos(2*pi*x))/8
        ordinary=step(ordinary,.75)
        weighted=step(weighted,a)
        raw*=cos(pi*x)**2
        energy+=x*x
        if n in (4,8,16,32,64,128,256):
            cond=sum(weighted.values())/sum(ordinary.values())
            assert abs(cond)<=1+1e-12
            print(n,f'{cond:+.8e}',f'{raw:.8e}',f'{energy:.7f}')

def resolution():
    # No survival conditioning. At integer base B=8 and head unit 1, the
    # unperturbed phases are integers.  Perturb log B over width
    # 8^(-n)/sqrt(n), keeping head unit or total span fixed. Compute the
    # squared axial characteristic by midpoint integration over the interval.
    # We use the linearized residuals at the last 22 digits.
    # The omitted absolute residual sum is O(sqrt(n)*8^-22 + n*8^-n).
    print("base 8, mean squared first axial coefficient, log width 8^-n/sqrt(n)")
    print("n  fixed head unit  fixed total span")
    for n in (64,1024,16384,262144,4194304):
        vals=[]
        for fixed_head in (True,False):
            ds=[(n-k if fixed_head else -k)/(n**.5 * 8**k) for k in range(1,23)]
            def sq(s):
                y=1.
                for d in ds:
                    y*=cos(pi*d*s)**4
                return y
            def mid(m):
                return sum(sq((i+.5)/m) for i in range(m))/m
            low=mid(2048)
            high=mid(8192)
            assert abs(high-low)<1e-6
            vals.append(high)
        print(n,' '.join(f'{x:.8f}' for x in vals))

if __name__=='__main__':
    row_exception(256)
    packets()
    fair_base(256)
    resolution()
