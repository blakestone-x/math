"""Symbolic identities in the smooth cyclic note. Requires SymPy."""
from itertools import product
from math import factorial
import sympy as S

x,y,z,t,p=S.symbols('x y z t p')
g=S.Function('g')
def check(q):
    assert S.cancel(q)==0,q

def gauge(fan):
    # Compute cross ratios from finite punctures, then send the last to infinity.
    N=len(fan)+3
    end=S.Symbol("L")
    pts=[None,0]+[S.prod(fan[i:]) for i in range(len(fan))]+[1,end]
    def diff(i,j):
        return pts[1+(i-1)%N]-pts[1+(j-1)%N]
    def u(i,j):
        rat=S.cancel(diff(i-1,j)*diff(i,j-1)/(diff(i,j)*diff(i-1,j-1)))
        return S.cancel(S.limit(rat,end,S.oo))
    for i,X in enumerate(fan,1):
        check(u(1,i+2)-X)
    w=[0]+fan+[0]
    weight=1
    for i in range(1,N-2):
        for j in range(i,N-2):
            Y=S.prod(w[i:j+1])
            a=u(i+1,j+3)
            check(a-(1-w[i-1]*Y*w[j+1])*(1-Y)/((1-w[i-1]*Y)*(1-Y*w[j+1])))
            weight*=a**(j-i+1)
    check(weight-S.prod(1-X for X in fan))
    jac=S.Matrix(pts[2:N-1]).jacobian(fan).det()
    den=pts[2]*S.prod(pts[i+2]-pts[i+1] for i in range(1,N-2))
    check(jac/den-1/S.prod(X*(1-X) for X in fan))
    return [u(k,k+2) for k in range(1,N+1)]

P4=gauge([x])
P5=gauge([x,y])
P6=gauge([x,y,z])
assert sum(g(r) for r in P4)==2*g(x)+2*g(1-x)
assert sum(g(S.cancel(r.subs(x,0))) for r in P5).subs({g(1):0,g(0):0})==g(y)+g(1-y)
terms=[(S.cancel(u.subs(x,0)),S.cancel(S.diff(u,x).subs(x,0))) for u in P5]
assert terms==[(0,1),(1,y-1),(1-y,y-y*y),(y,0),(1,-y)]
P6face=sum(g(S.cancel(r.subs(x,0))) for r in P6).subs({g(1):0,g(0):0})
P5child=sum(g(S.cancel(r.subs({x:y,y:z},simultaneous=True))) for r in P5)
assert S.expand(P5child-P6face-g(y)-g(1-y*z))==0
assert S.diff(y*(1-y),y)==1-2*y
print("PASS: gauge, cross ratios, measure, 5-point derivatives and 6-to-5 face.")

# Independent polynomial interpolation of [X^l](1-X)^(-t) by repeated
# convolution of geometric series at positive integer t.
K=6
C=[S.Poly(S.rf(t,l)/factorial(l),t) for l in range(K+1)]
for f in C:
    assert all(v>=0 for v in f.all_coeffs())
row=[1]+[0]*K
for i in range(K+1):
    assert row==[int(f.eval(i)) for f in C]
    row=[sum(row[:j+1]) for j in range(K+1)]
for n in range(K+1):
    check(sum(f.as_expr() for f in C[:n+1])-S.rf(t+1,n)/factorial(n))
print("PASS: transfer polynomials by interpolation and diagonal specialization through level 6.")

# Mixed non-diagonal Hermitian compression at sparse levels.
levels=(0,1,3)
v=S.Matrix([1,2+S.I,-1])
rho=v*v.H
sigma=S.Matrix([[2,-S.I,1],[S.I,-3,2],[1,2,0]])
assert sigma==sigma.H
mom=[]
for m in range(1,6):
    bucket=[0]*4
    for path in product(range(3),repeat=m):
        c=rho[path[-1],path[0]]*S.prod(sigma[i,j] for i,j in zip(path,path[1:]))
        bucket[min(levels[i] for i in path)]+=c
    compressed=[]
    for l in range(4):
        ind=[i for i,k in enumerate(levels) if k>=l]
        val=(rho.extract(ind,ind)*sigma.extract(ind,ind)**(m-1)).trace().expand()
        check(val-sum(bucket[l:]))
        compressed.append(val)
    mom.append(sum(b*C[l].as_expr() for l,b in enumerate(compressed)))
for r in range(5):
    D=[S.diff(f,t,r).subs(t,S.Rational(2,3)) for f in mom]
    H=S.Matrix(3,3,lambda i,j:D[i+j])
    for mask in range(1,8):
        ids=[i for i in range(3) if mask&(1<<i)]
        assert H.extract(ids,ids).det()>=0
print("PASS: 20 compressed traces and 35 fixed-order principal minors with complex weights.")
