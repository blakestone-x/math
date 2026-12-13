"""Line obstructions for the variable-score cubic. Python 3.10+, SymPy."""
from itertools import product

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
    print("F = 9D and normalized f integral. Jacobian identity verified.")


def line_pair(infinite):
    q = F.subs({k:v*z+b, p:c if infinite else z,
                u:z if infinite else w*z+c}).expand()
    lin = q.coeff(z, 2)
    slope = lin.coeff(b)
    assert slope == (72*v if infinite else 72*v*w-96*v)
    sub = {b:-lin.subs(b, 0)/slope}
    return [S.cancel(slope**2*q.coeff(z, j).subs(sub)).expand() for j in (1, 0)]



# The symbolic 2-by-3 resultant in the intercept c, evaluated sparsely.
aa = S.symbols("a:7")
generic = S.resultant(sum(aa[i]*c**i for i in range(3)),
                      sum(aa[i+3]*c**i for i in range(4)), c)
terms = S.Poly(generic, *aa).terms()


def resultant(C,D):
    R0,V0,W0,Q0 = ring('v,w,q', S.ZZ)
    ar = [R0.zero for i in range(7)]
    assert C.degree(0)==2 and D.degree(0)==3
    for pol,off in ((C,0),(D,3)):
        for (j,i,t,n),coeff in pol.items():
            ar[j+off] += coeff*V0**i*W0**t*Q0**n
    result = R0.zero
    for powers,h0 in terms:
        val = R0(int(h0))
        for power,elem in zip(powers,ar):
            if power:
                val *= elem**power
        result += val
    return result


def geometry():
    # q denotes the variable score D.
    q = S.symbols("q")
    slope = 72*v*w-96*v
    finite, infinite = line_pair(False),line_pair(True)
    R,_,_,_,_ = ring('c,v,w,q', S.ZZ)
    T,W,Q = ring('w,q',S.ZZ)
    intercepts = S.solve([F.coeff(k,2),F.coeff(k,1)],[p,u])
    assert intercepts=={p:(-54*d+33*h+182)/120,u:(-27*d+9*h+56)/45}
    at_O = S.expand(F.subs(intercepts)/9)
    assert not at_O.has(k)
    maxheight=0
    print(" d  e   h   denominator_O    prime   bits")
    for triple in shifts:
        sub = subst(triple)
        den = at_O.subs(sub).q
        assert den>1
        C,D = [R.from_expr(L.xreplace(sub)) for L in [finite[0], finite[1]-9*slope**2*q]]
        A = resultant(C,D)
        m = A.degree(0)//2
        rem = [T.zero,T.zero]
        for (l,t,n),coeff in A.items():
            rem[l%2] += coeff*W**t*Q**n*(2-W**3)**(l//2)*(4-3*W)**(m-l//2)
        divisor = (3*W-4)**6*(W**3-2)**2
        U,V = [z//divisor for z in rem]
        assert U*divisor==rem[0] and V*divisor==rem[1]
        pp = [S.Poly(x.as_expr(),q,w) for x in (U,V)]
        res = pp[0].resultant(pp[1]).primitive()[1]
        assert res.degree()==37
        # Certify no rational root, including the residue at infinity.
        def test(prime):
            return res.LC()%prime and all(res.eval(i)%prime for i in range(prime))
        prime = next(i for i in S.primerange(5,2000) if test(i))
        # A single line of finite rational slope. The two leading coefficient
        # polynomials have no common root in the score variable.
        H = ((4-3*W)*U**2-(2-W**3)*V**2).primitive()[1]
        assert H.degree(0)==27 and H.degree(1)==4
        top=[S.Poly(sum(int(H.get((j,h),0))*q**h for h in range(5)),q)
             for j in (26,27)]
        assert top[0].gcd(top[1]).degree()==0
        height=max(sum(abs(int(H.get((j,h),0))) for h in range(5)) for j in range(28))
        maxheight=max(maxheight,height)
        C,D = [L.xreplace(sub) for L in [infinite[0],infinite[1]-9*(72*v)**2*q]]
        A = S.resultant(C,D,c)
        rem = S.rem(A,3*v*v-1,v)
        assert S.Poly(rem.coeff(v,1),q).gcd(S.Poly(rem.coeff(v,0),q)).degree()==0
        print("%2d %2d %3d %15d %8d %6d"%(*triple,den,prime,height.bit_length()))
    print("All 88 shifts passed. Maximum row sum",maxheight)
    assert maxheight<2**119


if __name__=='__main__':
    assert __debug__
    algebra()
    geometry()
