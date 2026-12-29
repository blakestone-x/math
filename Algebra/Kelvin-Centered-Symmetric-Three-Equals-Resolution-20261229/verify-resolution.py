import sympy as s
x,a,b,c,d,e=s.symbols('x a b c d e')
F=[12*a**3*e-3*a**2*b*d+a**2*c**2-126*a*c*e+75*a*d**2+81*b**2*e-45*b*c*d+12*c**3+405*e**2,
96*a**2*c*e-135*a**2*d**2-27*a*b**2*e+111*a*b*c*d-32*a*c**3-864*a*e**2-27*b**3*d+9*b**2*c**2-135*b*d*e+288*c**2*e-75*c*d**2,
384*a**2*d*e-288*a*b*c*e-15*a*b*d**2+32*a*c**2*d+81*b**3*e-9*b**2*c*d+2592*b*e**2-1440*c*d*e+375*d**3,
36*a**2*b**2*e+1152*a**2*e**2-9*a*b**3*d+3*a*b**2*c**2-1260*a*b*d*e-768*a*c**2*e+675*a*c*d**2+729*b**2*c*e+225*b**2*d**2-540*b*c**2*d+128*c**4+1125*d**2*e]
M=s.Matrix([[160*a*d-96*b*c,-3*a*b+75*d,-5*a*a+15*c,9*b],
[-3*a*b*b-96*a*e-15*b*d+32*c*c,5*a*c-45*e,3*a*b,a*a-3*c],
[160*a*a*d-96*a*b*c+27*b**3+864*b*e-480*c*d,-3*a*a*b+75*a*d-36*b*c,-5*a**3+30*a*c-27*b*b-135*e,45*d],
[-3*b*b*c+25*d*d,-12*a*e+4*c*c,-5*a*d+3*b*c,a*c-9*e]]).T
h=s.Matrix([a**3-6*a*c+27*e,-9*a*b+45*d,-a*a+3*c,27*b])
phi={c:3*b*x-6*a*x*x-15*x**4,d:3*b*x*x-8*a*x**3-24*x**5,e:b*x**3-3*a*x**4-10*x**6}
assert all(s.expand(f.subs(phi,simultaneous=True))==0 for f in F)
assert all(s.expand(q)==0 for q in s.Matrix([F])*M)
assert all(s.expand(q)==0 for q in M*h)
Adj=M.adjugate().applyfunc(s.expand)
ratio=s.cancel(Adj[0,0]/(h[0]*F[0]))
assert ratio.is_Rational and ratio!=0
assert all(s.expand(q)==0 for q in Adj-ratio*h*s.Matrix([F]))
print('adjugate scalar',ratio,flush=True)
J=s.groebner(F,a,b,c,d,e,order='grevlex',method='f5b',domain=s.QQ)
print('J GB size',len(J.polys),flush=True)
# Elimination by x-first block order.
order=lambda m:(m[0],sum(m[1:]),tuple(-i for i in m[:0:-1]))
G=s.groebner([z-w for z,w in phi.items()],x,a,b,c,d,e,order=order,method='f5b',domain=s.QQ)
E=[p.as_expr() for p in G.polys if not p.as_expr().has(x)]
print('elimination GB',len(G.polys),'x-free',len(E),flush=True)
assert all(J.reduce(g)[1]==0 for g in E)
print('J=kernel verified',flush=True)
print('J leading', [j.LM(order=J.order).exponents for j in J.polys],flush=True)
from itertools import combinations
lm=[tuple(j.LM(order=J.order).exponents) for j in J.polys];t=s.symbols('t');num=0
for k in range(len(lm)+1):
 for I in combinations(lm,k):
  mon=tuple(max((v[i] for v in I),default=0) for i in range(5));num+=(-1)**k*t**sum(w*j for w,j in zip((2,3,4,5,6),mon))
num=s.expand(num)
assert num==1-t**12-t**14-t**15-t**16+t**19+t**20+t**21+t**22-t**25
print('Hilbert numerator',num)


