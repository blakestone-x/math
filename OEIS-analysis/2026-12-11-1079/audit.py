"""Independent short algebra audit of the growth and amplitude coefficients."""
from sympy import Symbol, series, exp, sqrt, expand
u,v,a=map(Symbol,'uva')
# T_1(k)=k, T_2(k)=k^2; T_3 includes one chain and one multiset of 2 leaves.
k=Symbol('k')
P={1:k,2:k**2,3:k**3+k*k*(k+1)/2}
h=expand(sum(P[n].subs(k,1/u)*u**(j*n)*v**(j*n)/j
             for n in P for j in range(2,4//n+2)))
tr=lambda g,N=4: series(g,u,0,N).removeO().expand()
h=tr(h)
# Iterate on the inverse branch g=1/v directly, rather than solving for S=H.
g=1/a
for _ in range(3):g=tr(exp(tr(h.subs(v,1/g)))/a)
assert expand(g-(1/a+a*u/2+(a**2/3+a**3/8)*u**2+(a**3/4-2*a**4/3+a**5/48)*u**3))==0
w=tr(sqrt(1+tr((v*h.diff(v)).subs(v,1/g),3)),3)
assert expand(w-(1+a*a*u/2+(a**3/2+3*a**4/8)*u*u))==0
print('PASS: independent colored-chain and multiset coefficient construction and inverse-branch iteration.')
