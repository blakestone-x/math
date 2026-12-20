"""Exact algebra checks for the reciprocal rational family. Requires SymPy."""
import sympy as s
from fractions import Fraction as Q
if not __debug__:raise RuntimeError('enable assertions')
z=s.Symbol('z',real=True)
swaps=[(0,1),(0,1),(0,3),(1,3),(1,2),(1,2),(2,3)]
I=s.eye(4)
for n in (4,6,8,12):
    q=1+z**n
    assert s.Poly(q*q+1,z).count_roots(-s.oo,s.oo)==0
    assert s.degree(s.gcd(q*q+1,s.diff(q*q+1,z)),z)==0
    x=I.copy()
    x.row_swap(0,1)
    assert s.expand((q*I+s.I*x).det()-(q+s.I)**3*(q-s.I))==0
print("Four exact stage determinant and root checks passed")
for j,active in enumerate(swaps):
    x=I.copy()
    x.row_swap(*active)
    assert ((I+s.I*x)**2-2*s.I*x).is_zero_matrix
for u in (Q(0),Q(1,10),Q(9,10),Q(1),Q(11,10),Q(2)):
    A=I
    d=1
    for j,pair in enumerate(swaps):
        x=I.copy()
        x.row_swap(*pair)
        q=1+(u+Q(j,17))**4
        A=((q*I+s.I*x)*A).expand()
        d*=q*q+1
    B=(A.T*A).expand()
    assert B==B.T and (B.H*B-d*d*I).expand().is_zero_matrix
print("Six seven-stage products symmetric and unitary after scalar normalization")
# Upper bounds on the weighted spectral errors only.
x,p,a,y,w1,w2,wa,wh,wy=map(Q,"11.63716255 4.94734489 5.565449505 11.70074541 7.688517052e-7 1.548423805e-9 7.582219497e-9 5.462084841e-5 .004".split())
first=[(x,w1),(p,w2),(a,wa),(y,wy)]+[(x+j*(2*w1+wh)/4,wh/2) for j in (-1,1)]
for e,w in [('3.60862386','.001'),('4.00878415','4.5e-6')]:
    bands=first+[(Q(e),Q(w))]
    for n in (4,64,1024,10**8):
        def bound(c,r):
            return 48*r*((1+abs(c))*(Q(1,n+1)+Q(1,n-1))+r*(Q(1,n+2)+Q(1,n-2)))
        total=sum(bound(c,v/2) for c,v in bands)
        assert total<4/Q(n)
        print("center",e,"order",n,"distance upper bound in trillionths", -((-total*10**12)//1))
