"""All 88 integral line-incidence polynomials, including irreducibility.
Run within a child of the gap package. Optional argument is the path to that
package, whose geometry.py defines the exact shifted cubic and the resultant.
"""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent))
from geometry import S, ring, v, w, subst, shifts, line_pair, resultant, algebra


def norm(pol):
    return int(sum(abs(a) for a in pol.all_coeffs()))


def main():
    assert __debug__
    algebra()
    q = S.symbols("q")
    slope = 72*v*w-96*v
    finite = line_pair(False)
    R,_,_,_,_ = ring('c,v,w,q',S.ZZ)
    T,W,Q = ring('w,q',S.ZZ)
    a,b,g = (S.Poly(f,w) for f in [2*w-1,3*w-4,2*w**3-8*w**2+14*w-9])
    top = a**6*b**3*g**6
    tall = []
    print(' d  e   h   p   w0   bits(F)   bits(H3/(a^3 b^2))')
    for triple in shifts:
        sub = subst(triple)
        C,D = [R.from_expr(L.xreplace(sub)) for L in [finite[0],finite[1]-9*slope**2*q]]
        A = resultant(C,D)
        m = A.degree(0)//2
        rem = [T.zero,T.zero]
        for (l,t,n),coef in A.items():
            rem[l%2] += coef*W**t*Q**n*(2-W**3)**(l//2)*(4-3*W)**(m-l//2)
        divisor = (3*W-4)**6*(W**3-2)**2
        U,V = [z//divisor for z in rem]
        assert U*divisor==rem[0] and V*divisor==rem[1]
        H = ((4-3*W)*U**2-(2-W**3)*V**2).primitive()[1]
        assert (H.degree(0),H.degree(1)) == (27,4)
        hs = [S.Poly(sum(int(H.get((j,i),0))*w**j for j in range(28)),w) for i in range(5)]
        assert hs[0].gcd(hs[-1]).degree()==0
        assert hs[4].exquo(top).degree()==0
        red = hs[3].exquo(a**3*b**2)
        limits = (sum(map(norm,hs)),norm(red),norm(hs[4].exquo(top)*g**6))
        tall.append(limits)
        # Specialization retaining degree four detects irreducibility over Q(w).
        assert hs[4].LC()!=0
        def test(p,k):
            coeff = [int(z.eval(k))%p for z in hs]
            return coeff[-1] and S.Poly(sum(a*q**i for i,a in enumerate(coeff)),q,modulus=p).is_irreducible
        p,k = next((p,k) for p in S.primerange(5,80) for k in range(p) if test(p,k))
        print('%2d %2d %3d %3d %4d %9d %19d'%(*triple,p,k,limits[0].bit_length(),limits[1].bit_length()))
    print("Maximum absolute coefficient sums:", tuple(map(max,zip(*tall))))
    assert all(abs(z)<2**119 for tup in tall for z in tup)
    assert len(tall)==88
    print("Bidegrees (27,4), factorizations, norms, primitivity in q and irreducibility verified.")


if __name__=='__main__':
    main()
