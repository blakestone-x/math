"""Exact tests for the tree-tie height bound. Python 3.10+, SymPy.
The geometry elimination reuses and combines the earlier effective and
window checks. All estimates are integer or rational comparisons.
"""
from fractions import Fraction as Fr
from itertools import product
from math import comb, factorial, prod

import sympy as S
from sympy.polys.rings import ring

k, p, u, e, d, h = S.symbols('k p u e d h')
v, b, c, z, w = S.symbols('v b c z w')
x, y, t, X, Y, R, T = S.symbols('x y t X Y R T')
F = (12*(-4*k*k*p + 3*k*k*u + 2*p**3 - u**3)
     + (6*h+28)*k*k + 8*k*p + 24*k*u - 128*p*p + 96*p*u
     + (18*d-7*h-42)*k + (18*e+8*h+144)*p - (9*d+12*h+132)*u
     + h*h+6*h-27*e)
f = S.expand(F.subs({k:1/(6*t), p:x/(6*t), u:y/(6*t)})*18*t**3)
special = {(0, 0, -2): (2, 0), (0, 0, 2): (1, 0),
           (1, 0, -2): (2, -S.Rational(1, 2))}
shifts = [(D,E,H) for D,E in product(range(2), repeat=2)
          for H in range(-18-D,3+D)]
assert len(shifts) == 88


def subst(triple):
    return dict(zip((d,e,h),triple))


def algebra():
    n = 2*k*k+(-5*k-12*u+16*p+h)/3
    D3 = (3*n*n+(3*k-6*k*k+6+12*u-24*p)*n+4*k**3-6*k**2
          + (6*d-4)*k-9*e+12*u*k**2-4*u**3-(20+3*d)*u
          + 8*p**3+(16+6*e)*p)
    assert S.expand(3*D3-F) == 0
    assert all(a.is_Integer for a in S.Poly(f).coeffs())
    r, s = S.sqrt(2), S.sqrt(3)
    A, B = S.symbols("A B")
    g0 = A*(x*x-2)+B*(y*y-3)
    J = S.Matrix([f.subs(t,0),g0]).jacobian([x,y]).subs({x:r,y:s})
    delta = 2*(4*s*B+3*r*A)
    assert S.expand(J.det()-2*delta) == 0
    assert S.expand((delta*delta.subs(r,-r)).subs({A:-2,B:1})) == -96
    print("F = 9D and normalized f integral. Jacobian = 2 Delta. Special norm = -96.")


def line_pair(infinite):
    q = F.subs({k:v*z+b, p:c if infinite else z,
                u:z if infinite else w*z+c}).expand()
    lin = q.coeff(z, 2)
    slope = lin.coeff(b)
    assert slope == (72*v if infinite else 72*v*w-96*v)
    sub = {b:-lin.subs(b, 0)/slope}
    return [S.cancel(slope**2*q.coeff(z, j).subs(sub)).expand() for j in (1, 0)]


def geometry():
    intercepts = S.solve([F.coeff(k, 2), F.coeff(k, 1)], [p, u])
    at_O = F.coeff(k, 0).subs(intercepts).expand()
    finite, infinite = line_pair(False), line_pair(True)
    rr, _, _, _ = ring('c,v,w', S.ZZ)
    tt, W = ring('w', S.ZZ)
    expected = (3*W-4)**6*(W**3-2)**2
    counts = {}
    primes = {}
    for triple in shifts:
        sub = subst(triple)
        assert at_O.xreplace(sub) != 0
        g = F.xreplace(sub)
        eq = [g] + [g.diff(j) for j in (k,p,u)]
        prime = next(q for q in (7,11,13,17,19,23,29,31,37,41)
                     if S.groebner(eq,k,p,u,modulus=q).polys[0].is_one)
        primes[prime] = primes.get(prime,0)+1
        C,D = [rr.from_expr(L.xreplace(sub)) for L in finite]
        assert C.degree(0) == 2 and D.degree(0) == 3
        P = C.resultant(D)
        rem = [tt.zero, tt.zero]
        m = P.degree(0)//2
        for (l, j), coeff in P.items():
            rem[l%2] += coeff*W**j*(2-W**3)**(l//2)*(4-3*W)**(m-l//2)
        assert rem[0].gcd(rem[1]).primitive()[1] == expected
        N = rem[0]**2*(4-3*W) - rem[1]**2*(2-W**3)
        U, rest = divmod(N,expected**2)
        assert rest == 0 and U.degree() == 27
        assert U.gcd((3*W-4)*(W**3-2)).degree() == 0
        factors = S.factor_list(U.as_expr())[1]
        degrees = tuple(sorted(int(S.degree(a)) for a,_ in factors))
        assert all(exp == 1 for _,exp in factors)
        if triple in special:
            assert degrees == (1,10,16)
            b0,c0 = special[triple]
            assert g.subs({k:-z+b0,p:z,u:z+c0}).expand() == 0
        else:
            assert degrees == (27,)
        counts[degrees] = counts.get(degrees,0)+1
        C,D = [L.xreplace(sub) for L in infinite]
        assert S.resultant(S.resultant(C,D,c),3*v**2-1,v) != 0
    print("All 88 shifts: no O line, no opposite pair, no infinite slope.")
    print("Smooth reduction prime counts:",primes)
    print("Squarefree slope factor counts:",counts)


def mons(m, cap=None):
    return [(i,j,a) for i in range(m+1) for j in range(m-i+1)
            for a in range(m-i-j+1) if cap is None or j<=cap]


def powers(r,s,idx):
    return idx ^ (r+2*s), (2 if idx&r else 1)*(3 if idx&2*s else 1)


def coords(expr):
    # Return coefficients in X,Y,t and (1,R,T,RT), reducing R^2=2,T^2=3.
    out = {}
    for (i,j,a,m,n),v0 in S.Poly(expr,X,Y,t,R,T).terms():
        key = (i,j,a,(m%2)+2*(n%2))
        out[key] = out.get(key,0)+v0*2**(m//2)*3**(n//2)
    return {key:v0 for key,v0 in out.items() if v0}


def times_basis(P,idx):
    out = {}
    for (i,j,a,m),v0 in P.items():
        key, scale = powers(m%2,m//2,idx)
        out[i,j,a,key] = scale*v0
    return out


def normsq(P):
    assert all(v0.is_Integer for v0 in P.values())
    return sum(Fr(int(v0),64**a)**2 for (i,j,a,m),v0 in P.items())


def bounds():
    assert (len(mons(6))*4,len(mons(5))*4,len(mons(5,0))*4) == (336,224,84)
    assert len(mons(6,2)) == 64 and len(mons(4,2)) == 31
    totals = [sum(a for i,j,a in col) for col in
              (mons(6),mons(5),mons(5,0),mons(4,2),mons(6,2))]
    assert totals == [126,70,35,34,111]
    assert 4*126-(4*70+4*35-34+111-21) == 28
    assert sum(sorted(a for i,j,a in mons(6,2))[-4:]) == 21
    assert 4*comb(9,3)+1 == 224+53+60
    print("Sextic 337 rows. Selected 224 f / 53 g / 60 global columns.")
    FF = coords(f.subs({x:X+R,y:Y+T}))
    maxf = max(normsq(times_basis({key:v0.xreplace(subst(triple)) for
               key,v0 in FF.items()},idx)) for idx in range(4) for triple in shifts)
    assert maxf == Fr(410902187233,2**30) < 20**2
    # For fixed H, g-column norm is convex in each of the six coefficients.
    maxg = Fr(0)
    for A,B,a1,a2,a3,a4 in product((-1,1),repeat=6):
        g = A*(x*x-2) + B*(y*y-3) + 3*t*(a1+a2*x+a3*y)+9*t*t*a4
        GG = coords(g.subs({x:X+R,y:Y+T}))
        maxg = max(maxg,*(normsq(times_basis(GG,j)) for j in range(4)))
    assert maxg == Fr(906559569,2**24) < 8**2
    glob = prod(normsq(coords((X+R)**i*(Y+T)**j)) for i,j,a in mons(6,2))
    assert glob < 2**274
    print("Largest weighted squared norms, f and g/H:",maxf,maxg)
    print("Global column norm product < 2^137. Net t-weight cost <= 2^168.")
    # After estimating a last-row entry by Cauchy-Schwarz on <= 4*165
    # terms, each radical basis element has modulus < 3.
    assert len(mons(8)) == 165 and 4*165*9 < 2**14
    assert 20**224*8**53*2**(137+168)*277*2**7*22**7*3**6 < 2**1500
    assert 6*6==2*4-1+4*7+1 and 8*5==2*2-1+4*9+1
    assert 6*6+1-4==33 and 8*5+1-2==39
    # Fixed direction A/B = -2, scaled parameter u=t/B.
    rho, rad = Fr(1,2**10),Fr(1,2**26)
    assert 2*(6*S.sqrt(2)-4*S.sqrt(3)) > 3
    assert 3*(16*rho**2+2**10*rad)<rho
    assert 3*(32*rho+2**10*rad)<1
    assert 96**2 < 2**14
    # Uniform analytic estimates for f in the fixed direction.
    def majorant(pol):
        return sum(abs(v0)*2**(i+j) for (i,j),v0 in S.Poly(pol,x,y).terms())
    for triple in shifts:
        for a,(c0,c1) in enumerate(((551,464),(4677,2049),(9036,0)),1):
            g = f.coeff(t,a).xreplace(subst(triple))
            assert majorant(g)<=c0
            assert majorant(g.diff(x))+majorant(g.diff(y))<=c1
    assert 551+4677*rad+9036*rad**2 < 2**10 and 464+2049*rad < 2**10
    assert 6*S.sqrt(2)+3*S.sqrt(3)+3*rho < 16
    assert 12*S.sqrt(2)+6*S.sqrt(3)+9*rho < 32
    assert 9+8+8+7==32
    assert 7+8*3+9-(0+1+2+3+4)==30
    assert factorial(37)*4**37*2*2**(40*30) < 2**1500
    print("Exceptional direction: 37 rows, net power <= 30.")
    assert 1500+53*280 < 16384 and Fr(1500,16384)+Fr(53,59) < 1
    assert 1500+30*496 < 16384 and Fr(1500,16384)+Fr(30,34) < 1
    print("Both K bounds checked. Census corollaries 280 / 59 and 496 / 34.")


if __name__ == '__main__':
    assert __debug__
    algebra()
    geometry()
    bounds()
