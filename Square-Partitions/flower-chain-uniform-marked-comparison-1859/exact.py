"""Physical coordinates, rational normals, exact inverse short-profile tests.
No topology or near-equilibrium assumption is inferred from these identities."""
from fractions import Fraction as F
from itertools import product

def sp(x,y): return sum(a*b for a,b in zip(x,y))
def det(x,y): return x[0]*y[1]-x[1]*y[0]
def J(x): return (-x[1],x[0])
def mul(a,x): return tuple(a*b for b in x)
def add(x,y): return tuple(a+b for a,b in zip(x,y))
def sub(x,y): return add(x,mul(-1,y))
def vel(d,o,X): return add(d,mul(o,J(X)))
def U(t): return (2*t/(1+t*t),(1-t*t)/(1+t*t))
def polyint(a): return sum(x/F(i+1) for i,x in enumerate(a))
def polyd(a): return tuple(i*x for i,x in enumerate(a) if i)

ct=0
for j,k,l in product(range(-5,6),range(-2,3),range(-2,3)):
    n=U(F(j,8))
    tau=J(n)
    d=(F(1+k),F(j-1))
    e=(F(j+k),F(2-l))
    om=F(k-2*l,3); w=F(k+1,5)
    X=(F(3+k,7),F(j-l,4))
    K=F(j+1,5)
    R=vel(d,om,X); S=vel(e,w,X)
    u=sp(n,R); v=sp(n,S); a=sp(tau,R); b=sp(tau,S)
    ur=K*a-om; vs=K*b-w
    assert sp(mul(om,J(tau)),n)+sp(R,mul(K,tau))==ur
    assert det(d,tau)-om*sp(X,tau)==u
    assert ur*v-K*(u*b+v*a)/2==-K*det(R,S)/2-om*v
    assert ur*v-vs*u==-K*det(d,e)+sp(sub(mul(w,d),mul(om,e)),sub(n,mul(K,X)))
    ct+=1
print("physical primitive derivative, polar endpoints and skew flux:",ct)

ct=0
for j,sg,zeta,s in product(range(-4,5),(-1,1),(-1,1),(3,8,25,127)):
    h=F(1,s); ell=h*h
    n=mul(sg,U(F(j,31))); tau=J(n)
    D=(F(j+5,7),F(5-j,13))
    z=(F(3,j+10),F(sg*(j+2),6),F(zeta,7),F(j-2,4))
    residual=(sg*D[1],)+tuple(h*x/F(i+1) for i,x in enumerate(z))
    # residual measured along s from artificial midpoint to tip
    V=add(D,mul(sum(residual)-sp(D,n),n))
    assert sp(V,n)==sum(residual) and sp(V,tau)==sp(D,tau)
    dq=zeta*ell*polyint(residual)  # sqrt(3) times primitive difference
    assert dq==zeta*ell*(sg*D[1]+h*(polyint(z)-polyint((0,)+z)))
    dy=sg*residual[0]
    dx=(sp(V,tau)-dy*tau[1])/tau[0]
    assert (dx,dy)==D and mul(1/h,polyd(residual))==z
    assert sum(x*y/(i+k+1) for i,x in enumerate(polyd(residual)) for k,y in enumerate(polyd(residual)))==ell*sum(x*y/(i+k+1) for i,x in enumerate(z) for k,y in enumerate(z))
    ct+=1
print("short-half profile recovery, primitive, tangent and derivative norm:",ct)
