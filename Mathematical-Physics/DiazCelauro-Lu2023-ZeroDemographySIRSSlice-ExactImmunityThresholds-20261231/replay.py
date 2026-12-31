import sympy as S
r,v,u,s=S.symbols('r v u s',real=True)
a=r+v; w=v-r*r
sv=r/(r+(1+r)*v); x0=sv*v; x=x0*(1+u)
p=(1-r-v)/sv; h=a/(sv*sv*v)
F=1-x-1/(p+h*x); k=x*(p+h*x)
f=r/k+1-h/(p+h*x)**2; g=(x-r*F)/k
D=(1+u)*(1+a*u)**2
A=v+2*a*v+a*(r-1); B=v*a*(2+a); C=v*a*a; b=(1+r)*v*a/w
P=(1+2*r)*v*v+(4*r*r+2*r-2)*v+2*r**3+2*r*r-r
T=(1+5*r)*v*v+(9*r*r+r-2)*v+2*r*r+4*r**3
Ar=2*r**4+2*r**3+r*r+r+1; Br=4*r**3+2*r*r-2*r-2; Cr=2*r*r+r
Q=Ar*s*s+Br*s+Cr
s0=r/(1+r-r*r); sbt=1/(1+r+r*r)
checks=[
 f-u*(A+B*u+C*u*u)/(v*D),
 g-sv*w*u*(1+b*u)/(v*D),
 w*(B-A*b)+v*a*P,
 Q.subs(s,sv)-r*(1+r)**2*P/(r*v+r+v)**2,
 Q.subs(s,s0)-r*(r+1)**2*(r*r+3*r-1)/(r*r-r-1)**2,
 Q.subs(s,sbt)-(r+1)**3*(2*r**3+3*r*r+r-1)/(r*r+r+1)**2,
 Br**2-4*Ar*Cr+4*(r+1)**2*(2*r**3+3*r*r+r-1),
 w*(5*b-2*(1+2*a))-T,
 S.discriminant(T,v)-(r**4-38*r**3-43*r*r-4*r+4),
]
for j,e in enumerate(checks,1):
 assert S.factor(e)==0,j
print(f'{len(checks)} exact symbolic identities checked.')
print('r_A=',S.N((S.sqrt(13)-3)/2,15))
print('r_B=',S.nroots(2*r**3+3*r*r+r-1)[0])
# Exact relation to Lu et al. (2023) Eq. 2.26 on the zero-demography slice.
qL=1/r; pL=h*r/p**2; xL=p*x0/r
sigma=2*pL**2*xL**3+pL*(2*xL+3)*xL+1-qL*(pL**2*xL**3+3*pL*xL**2+2*xL+1)
assert S.factor(sigma-P/(r*r*(1-r-v)))==0
cusp=(pL-(qL**3+2*qL**2)/4).subs(v,r*r)
assert S.factor(cusp+(r*r-r-1)*(2*r**3+3*r*r+r-1)/(4*r**3*(r*r+r-1)**2))==0
print('Two additional identities map the exact antecedent focal numerator and cusp condition.')
