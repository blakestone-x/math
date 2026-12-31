import sympy as S
a,t,x,u,k,e,xi=S.symbols('a t x u k e xi', real=True)
a0=1/S.sqrt(2)
A=2*S.sqrt(2)/3
c=S.sqrt(2)/3
w=t+1/t
P=x**3+((1+a*a)-a**3*w)/(1-a*a)*x*x+(a**3*w-a*a*(1+a*a))/(1-a*a)*x-a*a
assert S.simplify(P.subs({a:a0,t:1/a0})-(x+1)**2*(x-S.Rational(1,2)))==0
assert S.simplify(S.diff(P,t).subs({a:a0,t:1/a0,x:-1})+1/S.sqrt(2))==0
s_t=-S.diff(P,t)/S.diff(P,x)
assert S.simplify(s_t.subs({a:a0,t:1/a0,x:S.Rational(1,2)})+1/(18*S.sqrt(2)))==0
R=a*(a+S.sqrt(a*a+4))/2
assert S.simplify(S.diff(S.log(R),a).subs(a,a0)-2*A)==0
assert S.simplify(S.diff(S.log(R),a,2).subs(a,a0)+S.Rational(56,27))==0
k0=S.log(2)/A
B=-S.Rational(14,27)*k0*k0+(A*A*k0*k0+S.pi**2)/c/(18*S.sqrt(2))
d=S.simplify(B/A)
assert S.simplify(d-(S.pi**2-6*S.log(2)**2)/(8*S.sqrt(2)))==0
print('kappa*, d =', S.N(k0,16),S.N(d,16))
for N,reported in [(24,.76),(40,.75),(64,.74),(96,.74)]:
 print(N,'predicted N deficit',float(k0+d/N),'source Table2',reported)
