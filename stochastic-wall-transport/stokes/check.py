"""Symbolic splice algebra and independent clamped kernel cross-check."""
import sympy as s
import mpmath as m
r,k,u,d,Q,a=s.symbols('r k u d Q a',positive=True)
f=s.Function('f')(r)
p=f.diff(r,2)-4*f.diff(r)/r+6*f/r**2-k**2*f
def EL(L):
 return s.simplify(L.diff(f)-L.diff(f.diff(r)).diff(r)+L.diff(f.diff(r,2)).diff(r,2))
assert EL(p**2-f.diff(r,2)**2-2*k**2*f.diff(r)**2-k**4*f**2+8*k**2*f**2/r**2)==0
assert s.simplify(p.subs(f,2*k*r**2*s.exp(-k*r)).doit())==0
assert s.simplify(1/(d+a*Q)-1/a/(d+Q)-(1-1/a)*d/((d+a*Q)*(d+Q)))==0
# General constant C in A=4T+C: set u=1/T.
C=s.Symbol('C')
assert s.limit((s.sqrt(1+C*u/2)-1)/u,u,0)==C/4
assert s.simplify(-(s.log(2)+s.log(2)+s.log(16))/2+s.log(8))==0
print('Compact-support Euler identity, homogeneous profile, rescaling, and constants pass.')
m.mp.dps=100
def projected(k,x,y):
 # Compute projection in the original unit coordinates
 def I(j,t):return m.gammainc(j+1,0,2*k*t)/(2*k)**(j+1)
 def b(x):return m.matrix([x*I(j,x)-I(j+1,x) for j in range(2)])
 M=m.matrix([[I(i+j,1) for j in range(2)] for i in range(2)])
 z=min(x,y)
 free=x*y*I(0,z)-(x+y)*I(1,z)+I(2,z)
 return m.exp(k*(x+y))*(free-(b(x).T*m.lu_solve(M,b(y)))[0])
def direct(k,x,y):
 # Solve free Green function with four independent homogeneous corrections.
 fs=[lambda t:m.exp(-k*t),lambda t:t*m.exp(-k*t),lambda t:m.exp(-k*(1-t)),lambda t:(1-t)*m.exp(-k*(1-t))]
 def free(t):return (1+k*abs(t-y))*m.exp(-k*abs(t-y))/(4*k**3)
 def col(f):return [f(0),m.diff(f,0),f(1),m.diff(f,1)]
 c=m.lu_solve(m.matrix([col(f) for f in fs]).T,-m.matrix(col(free)))
 return free(x)+sum(a*f(x) for a,f in zip(c,fs))
worst=0
count=0
for k in map(m.mpf,['.001','.5','1','7','18','40','1000','100000']):
 for x in map(m.mpf,['.00001','.01','.48']):
  for y in map(m.mpf,['.000001','.017','.25','.92']):
   x1=x/max(1,k/40)
   y1=y/max(1,k/40)
   A=projected(k,x1,y1)
   B=direct(k,x1,y1)
   assert A>0 and B>0
   worst=max(worst,abs(A/B-1))
   count+=1
print(count,'kernel pairs, worst relative discrepancy',m.nstr(worst,6))
assert worst<m.mpf('1e-50')
