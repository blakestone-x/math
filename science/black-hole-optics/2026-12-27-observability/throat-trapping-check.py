"""Direct symbolic checks of the warped Einstein and constraint tensor formulas."""
import sympy as s
from functools import lru_cache

def tensor(coords,g):
    n=len(coords); inv=g.inv()
    @lru_cache(None)
    def G(a,b,c):
        return s.simplify(sum(inv[a,i]*(s.diff(g[i,c],coords[b])+s.diff(g[i,b],coords[c])-s.diff(g[b,c],coords[i])) for i in range(n))/2)
    @lru_cache(None)
    def Ric(b,c):
        return s.simplify(sum(s.diff(G(a,b,c),coords[a])-s.diff(G(a,b,a),coords[c])+sum(G(a,a,d)*G(d,b,c)-G(a,c,d)*G(d,b,a) for d in range(n)) for a in range(n)))
    scal=s.simplify(sum(inv[b,c]*Ric(b,c) for b in range(n) for c in range(n)))
    return Ric,scal

t,x,th,ph=s.symbols('t x th ph',real=True)
A=s.Function('A')(t,x)
R=s.Function('R')(t,x)
g=s.diag(-1,A**2,R**2,R**2*s.sin(th)**2)
Ric,scal=tensor((t,x,th,ph),g)
lhs=Ric(1,1)/A**2-scal/2
rhs=-2*s.diff(R,t,2)/R+(-s.diff(R,t)**2+s.diff(R,x)**2/A**2-1)/R**2
assert s.simplify(lhs-rhs)==0
print("PASS direct four-dimensional normalized G_xx identity")
R0=s.Function('R0')(x)
h=s.diag(1,R0**2,R0**2*s.sin(th)**2)
_,scal3=tensor((x,th,ph),h)
rhs3=2*(1-s.diff(R0,x)**2-2*R0*s.diff(R0,x,2))/R0**2
assert s.simplify(scal3-rhs3)==0
print("PASS direct three-dimensional scalar curvature for compact extension")
