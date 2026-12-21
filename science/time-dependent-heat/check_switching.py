"""Diagnostics for switching.md. Python 3.10+, standard library only.

The algebra checks use small, finite instances. They do not establish the
continuum estimates, solve the heat equation, or prove the theorem.
"""
import itertools as it
import math as m
from fractions import Fraction as Q

def require(test, label):
    if not test:
        raise AssertionError(label)

def sign_algebra(n):
    # Direct differences on the hypercube, independent of the spectral formula.
    size = 1 << n
    rates = [Q(3+i, 5+2*i) for i in range(n)]
    char = [[1 if (a & s).bit_count() % 2 == 0 else -1
             for s in range(size)] for a in range(size)]
    for a in range(size):
        for b in range(a + 1):
            prod = sum(v*w for v, w in zip(char[a], char[b]))
            require(prod == (size if a == b else 0), 'orthogonality')
        lam = 2*sum(r for i, r in enumerate(rates) if (a >> i) & 1)
        for s in range(size):
            v = char[a]
            direct = sum(r*(v[s]-v[s^(1<<i)]) for i,r in enumerate(rates))
            require(direct == lam*v[s], 'eigenvalue')
            if a == 1:
                require(direct != rates[0]*v[s], 'missing factor two control')
    print(f'EXACT  {size} states, {size} characters, {size*size} generator entries, full Gram matrix')
    # Verify the adjoint jump identity for unnormalized, sign-dependent data.
    y = [Q((s*s+3*s+7)%37, 37) for s in range(size)]
    q = [Q((11*s+2)%43, 43) for s in range(size)]
    weak = sum(r*y[s]*(q[s^(1<<i)]-q[s]) for s in range(size)
               for i,r in enumerate(rates))
    strong = -sum((2*sum(r for i,r in enumerate(rates) if (a>>i)&1))*
                  sum(v*t for v,t in zip(y,row))*sum(v*t for v,t in zip(q,row))
                  for a,row in enumerate(char))/size
    require(weak == strong and strong != 0, 'conditional jump pairing')
    print('EXACT  weak jump pairing for correlated data, missing factor two rejected')

def step(q):
    # A C^2 test step suffices to test the first derivative identities.
    if q <= 1:
        return 0., 0.
    if q >= 2:
        return m.pi/2, 0.
    x = q-1
    return (m.pi/2)*x**3*(10-15*x+6*x*x), 15*m.pi*x*x*(1-x)**2

def mode(q):
    if q <= .5 or q >= 2:
        return 0., 0.
    a,da = step(2*q)
    b,db = step(q)
    return m.sin(a)*m.cos(b), 2*da*m.cos(a)*m.cos(b)-db*m.sin(a)*m.sin(b)

def rolls():
    count, tests, err, wrong = 0, 0, 0., 0.
    for height, width in [(8.,8.),(17., 8.5),(64., 1024.),(129.,43.),(4096.,512.)]:
        scales = [2**i for i in range(int(m.log2(height))+1)]
        k = {s:2*m.pi/width*m.ceil(width/(2*m.pi*s)) for s in scales}
        for s,t in it.product(scales, repeat=2):
            if t/4<=s<=4*t:
                require(.25-1e-13<=k[s]/k[t]<=4+1e-13, 'wave number ratio')
                tests+=1
        for j in range(513):
            z = height*(j/512)**2
            r,dr = z*(height-z)/height,1-2*z/height
            a,da = step(2*r)
            exact,deriv = m.sin(a)**2,4*dr*da*m.sin(a)*m.cos(a)
            for x in [0.,.1123*width,.771*width]:
                diagonal, flux, reversed_horizontal = 0.,0.,0.
                terms=[]
                for s in scales:
                    f,df=mode(r/s)
                    if f == df == 0:
                        continue
                    df*=dr/s
                    u=s**.25
                    sin,cos=m.sin(k[s]*x),m.cos(k[s]*x)
                    for h,hp in [(sin,cos),(cos,-sin)]:
                        vx,w=u*df*hp/k[s], u*f*h
                        test,gx,gz=f*h/u, k[s]*f*hp/u, df*h/u
                        terms.append((vx,w,test,gx,gz))
                        flux+=w*test
                        diagonal+=vx*gx+w*gz
                        reversed_horizontal+=-vx*gx+w*gz
                # Reconstruct the averages by summing all active sign choices.
                expected1,expected2=0.,0.
                for signs in it.product([-1,1],repeat=len(terms)):
                    vx,w,test,gx,gz=[sum(sig*t[i] for sig,t in zip(signs,terms))
                                     for i in range(5)]
                    expected1+=w*test
                    expected2+=vx*gx+w*gz
                err=max(err,abs(flux-exact),abs(diagonal-deriv),
                        abs(expected1/2**len(terms)-exact),abs(expected2/2**len(terms)-deriv))
                wrong=max(wrong,abs(reversed_horizontal-deriv))
                count+=1
    require(err<1e-11 and wrong>1., 'quadrature and reversed velocity control')
    print(f'FLOAT  {count} space samples with sign averaging, {tests} overlapping wave number pairs')
    print('PASS   flux and advective diagonal errors < 1e-11, reversed horizontal velocity rejected')

def dyadic():
    r = Q(27,32)
    require(r**4 > Q(1,2) and 1/(1-r)==Q(32,5), 'geometric majorant')
    # Exponents in s, before summing over the dyadic scales.
    a,b=Q(1,4),Q(-3,4)
    require((1+2*a-2,1-2*a-2,1-2*a+b,-1-b) ==
            (Q(-1,2),Q(-3,2),Q(-1,4),Q(-1,4)), 'exponents')
    print('EXACT  scale exponents -1/2, -3/2, -1/4, -1/4 and geometric majorant 32/5')

if __name__ == '__main__':
    sign_algebra(8)
    rolls()
    dyadic()
