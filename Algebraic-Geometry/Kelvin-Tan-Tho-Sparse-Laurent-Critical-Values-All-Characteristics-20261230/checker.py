import sympy as S
x,t,a,b,c=S.symbols('x t a b c')
# Exact generic resultant numerator for explicit positive characteristic formerly
# inseparable critical equations. F(s)=c*s^j at critical points.
cases=[
 (2,1,9,2,b**2*t**8+a**2*c**8,(b*t**4+a*c**4)**2),
 (2,1,13,2,b**2*t**12+a**2*c**12,(b*t**6+a*c**6)**2),
 (3,1,7,6,b**6*t**6-a**3*b**3*c**3*t**3+a**6*c**6,(b*t+a*c)**6),
 (3,1,10,3,b**3*t**9+a**3*c**9,(b*t**3+a*c**3)**3),
 (5,1,11,5,b**5*t**10+a**5*c**10,(b*t**2+a*c**2)**5)]
for p,e0,e1,j,expected,power in cases:
 g=e0*a+e1*b*x**(e1-e0)
 r=S.resultant(g,t-c*x**j,x)
 assert S.Poly(r-expected,t,a,b,c,modulus=p).is_zero
 assert S.Poly(r-power,t,a,b,c,modulus=p).is_zero
 print('PASS',p,e0,e1,j)
