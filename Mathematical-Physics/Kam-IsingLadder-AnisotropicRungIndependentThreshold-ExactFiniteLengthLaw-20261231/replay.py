import sympy as S,itertools
a,b,z,l,t,x,b0,q,qp=S.symbols('a b z l t x b0 q qp')
r0=1/S.sqrt(2)
states=list(itertools.product(range(2),repeat=2))
T=S.Matrix(4,4,lambda i,j:a**sum(v==w for v,w in zip(states[i],states[j]))*b**int(states[j][0]==states[j][1])*z**sum(states[j]))
C=S.factor(T.charpoly(l).as_expr()/(l-(a*a-1)*z))
p=(1-a*a)*t
w=t+1/t
P=x**3+((1+a*a)-a*a*b*w)/(1-a*a)*x*x+(a*a*b*w-b*b*(1+a*a))/(1-a*a)*x-b*b
assert S.simplify(C.subs({z:-t,l:p*x})/p**3-P)==0
D=a*a*(1-b*b)/(1-a*a)
assert S.simplify(P.subs(t,1/b)-(x+1)*(x*x+D*x-b*b))==0
assert S.simplify(P.subs(x,-1)-2*a*a*(1+b*b-b*w)/(1-a*a))==0
assert S.simplify(P.subs(x,1)-2*(1-b*b)/(1-a*a))==0
assert S.simplify(S.diff(P,t).subs({a:r0,t:1/b,x:-1})+2*b*(1-b*b))==0
s_t=(-S.diff(P,t)/S.diff(P,x)).subs({a:r0,t:1/b,x:b*b})
assert S.simplify(s_t+b**3*(1-b*b)**2/(1+b*b)**2)==0
A=2*S.sqrt(2)*(1-q)/(1+q)
c=2*b0*(1-q)/(1+q)
H=(1-q)/(1+q)*(40-4*A*A)-16*S.sqrt(2)*qp/(1+q)**2
E=b0*(1-q)**2/(2*(1+q)**2)
k=S.log(2)/A
d=(H*k*k/4+E*(A*A*k*k+S.pi**2)/c)/A
iso={q:S.Rational(1,2),b0:r0,qp:S.sqrt(2)}
assert S.simplify(A.subs(iso)-2*S.sqrt(2)/3)==0
assert S.simplify(c.subs(iso)-S.sqrt(2)/3)==0
assert S.simplify(H.subs(iso)+S.Rational(56,27))==0
assert S.simplify(d.subs(iso)-(S.pi**2-6*S.log(2)**2)/(8*S.sqrt(2)))==0
print('Anisotropic determinant, t0 factorization, signs, derivatives, isotropic reduction PASS.')
for gamma in [S.Rational(1,2),S.Integer(1),S.Integer(2),S.Integer(4)]:
 q0=2**(-gamma); g={q:q0,b0:S.sqrt(q0),qp:2*S.sqrt(2)*gamma*q0}
 print('rung/leg',gamma,'kappa',S.N(k.subs(g),12),'d',S.N(d.subs(g),12))
