import sympy as z
s,v,r,u,a,b,c=z.symbols('s v r u a b c')
d=(1-v*u)/2; S=(1-s*a-v*c)/2; O=(1-u*c)/2; H=r*r*b*b/4; R=r*r
F=S+O-d; G=d+O-S; L=d+S-O; T=F*G+F*L+G*L; C=2*G-R; A0=T-H
D=A0*A0-4*H*L*L; B0=C*A0+2*(R*F-2*H)*L
U=s*(c-u)-(v-u)*a; V=s*(c-u)-(v+u)*a
# direct sphere polynomial reduction, no stereographic parametrization
gb=z.groebner([s*s+v*v-1,r*r+u*u-1,a*a+b*b+c*c-1],s,r,b,v,u,a,c,domain=z.QQ)
eqs=[H-G*F+U*V/4,H*(4*d-R)-R*T+S*R**2+R*U**2/4,C+2*L-s*s-(v-u)**2,B0**2-C*C*D-R*L*U**3*V/2]
for i,e in enumerate(eqs,1):
    assert gb.reduce(z.expand(e))[1]==0
    print('sphere identity',i,'PASS')
# h=0 purely abstract Heron signs
d,S,O,H,R=z.symbols('d S O H R')
F=S+O-d;G=d+O-S;L=d+S-O;T=F*G+F*L+G*L
C=2*G-R;A0=T-H;B0=C*A0+2*(R*F-2*H)*L
assert z.expand((B0+C*A0).subs(H,0)-4*G*(T-R*S))==0
print('zero-lateral terminal identity PASS')
