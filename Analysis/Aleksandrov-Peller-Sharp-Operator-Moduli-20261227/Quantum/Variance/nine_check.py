"""Exact Hessian and scalar compression for an explicit nine-dimensional triple.

The coordinates are C^3 + C^6, with metric diag(I_3,G).  Quadratic form
matrices in these coordinates are [[rho*K_j,R_j],[R_j^*,D_j]].
In ordinary orthonormal coordinates conjugate by diag(I_3,G^(-1/2)).
"""
import sympy as S

I, i, Q = S.eye, S.I, S.Rational
K = [S.Matrix([[0,1,0],[1,0,0],[0,0,0]]),
     S.Matrix([[0,i,0],[-i,0,0],[0,0,0]]), S.diag(1,-2,1)]
u, r, w, s, c, d = [I(6)[j,:] for j in range(6)]
R = [(I(6)[:3,:]+I(6)[3:,:])/2, (I(6)[:3,:]-I(6)[3:,:])/(2*i),
     (-r).col_join(s/2).col_join(S.zeros(1,6))]
G = S.diag(2,6,2,3,2,2)/4
D = [Q(3,4)*(s.H*r+r.H*s), Q(3,4)/i*(s.H*r-r.H*s),
     -G-c.H*c/4+4*d.H*d-2*r.H*r]
assert all(M.H==M and M.trace()==0 for M in K)
assert all(M.H==M for M in D)
assert sum((a*b for a,b in zip(K,R)),S.zeros(3,6)) == S.zeros(3,6)
assert sum((a.H*a for a in R),S.zeros(6)) == G
U = I(6)[:,[0,2,3]]
assert all(U.H*M*U == z*U.H*G*U for M,z in zip(D,[0,0,-1]))
print("Stationary top plane.  Bottom plane U has scalar values 0,0,-1.")

def separator(P):
    return sum((a*P*b*P.H).trace() for a,b in zip(D,K))

def abs2(z):
    return z*z.conjugate()

t,a,x,y,z,h = S.symbols("t a x y z h", complex=True)
b = S.Symbol("b",real=True)
L = S.Matrix([[t+2*h,a,x],[2*i*b,-h,0],[0,y,z]])
M = t.conjugate()*I(3)-L.H
P = L.col_join(M)
for B in R:
    C = B*P
    W = (C+C.H).expand()
    assert W==W[0,0]*I(3)
squares = ((abs2(a)+abs2(y))/4 + 3*abs2(x)+4*b**2+3*abs2(z-7*t/6)
          +Q(7,2)*abs2(h+t/7)+Q(29,84)*abs2(t))
assert (separator(P)-squares).expand()==0
print("Exact six-term square decomposition verified.")
q = S.symbols('q:36', real=True)
P = S.Matrix(6,3,q[:18])+i*S.Matrix(6,3,q[18:])
f0, f2 = 0, 0
for a,Rj in zip(K,R):
    C = Rj*P
    W = C+C.H
    f0 += (W**2).trace()-W.trace()**2/3
    f2 += (a*a*P.H*G*P).trace()
H0,H1,H2 = [S.hessian(f.expand(), q)/2 for f in (f0,separator(P),f2)]
assert H0.rank()==23
print("Real first-order kernel dimension 13.")
rho = Q(1,32)
H = H0 + 2*rho*H1 - 2*rho**2*H2
assert H==H.T and all(t.is_rational for t in H)
# Every eigenvalue is real.  det(xI+H)>0 for x>=0 excludes all
# nonpositive eigenvalues of H.  At this point the Hessian is 2H.
assert all(t>0 for t in (-H).charpoly().all_coeffs())
print("Positive definite Hessian for rho =",rho)
