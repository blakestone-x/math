import sympy as S
l,ct,st,cm,sm,u,r2=S.symbols('l ct st cm sm u r2')
K2=r2+l*l
# numerator of (f_mm-f_tt)/(2 sin t), times K^3
expr=K2*K2+l*(u*cm+3*ct)*K2+r2*(u*u*sm*sm-st*st)
expr=S.expand(expr.subs(u*u*sm*sm,u*u-(ct-l)**2).subs(st*st,1-ct*ct).subs(u*cm,ct-l).subs(u*u,1-r2))
assert S.expand(expr-2*l*ct*(3*r2+2*l*l))==0
# signed-height discriminant degenerate V=0 uses GF=H; factor B0
F,G,L,R=S.symbols('F G L R')
C=2*G-R;H=F*G;T=F*G+F*L+G*L;A0=T-H;D=A0*A0-4*H*L*L;B0=C*A0+2*(R*F-2*H)*L
assert S.factor(B0-L*C*(G-F))==0
assert S.factor(D-L*L*(F-G)**2)==0
print('mixed angular derivative and V=0 discriminant degeneration PASS')
