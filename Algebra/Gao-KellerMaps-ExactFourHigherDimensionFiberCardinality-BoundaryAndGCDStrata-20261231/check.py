import sympy as S
from sympy import Rational as Q
g,s,a,b,u,v,w,x = S.symbols('g s a b u v w x')
Y,Z,W,K=S.symbols('Y Z W K')
z=S.symbols('z1:5')
def E(X,D,scales):
    out=[]
    for i,(f,d) in enumerate(zip(X,D),1):
        P=S.Poly(S.expand((f+g*d).subs(scales, simultaneous=True)),g)
        assert all(k[0]>=i for k,c in P.terms())
        out.append(S.expand(P.as_expr()/g**i).cancel().expand())
    return S.Matrix(out)
def check_boundary(E,stage,expected,M):
    assert E.subs(g,0)==S.Matrix(expected)
    # differentiate first, substitute stage base to avoid high degree blowup
    J=E.jacobian([g,u,v,w][:len(stage)]).subs(dict(zip([g,u,v,w], [p.subs(dict.fromkeys(z,0)) for p in stage]))) * S.Matrix(stage).jacobian(z[:len(stage)]).subs(dict.fromkeys(z,0))
    assert J==S.Matrix(M),J
    # Exact weighted-divisibility check using finite Taylor jet at v=0.
    q=S.symbols('h1:5')[:len(stage)]
    xs=S.symbols('X')
    subz=dict(zip(z,[xs**(i+1)*z[i] for i in range(4)]))
    stagebase=[p.subs(dict.fromkeys(z,0)) for p in stage]
    delt=[S.expand(p.subs(subz)-base) for p,base in zip(stage,stagebase)]
    args=[g,u,v,w][:len(stage)]
    for i,poly in enumerate(E,1):
        jet=S.Poly(S.expand(poly.subs(dict(zip(args,[base+h for base,h in zip(stagebase,q)])),simultaneous=True)),*q)
        out=0
        for exps,coeff in jet.terms():
            if sum(exps)>=i: continue
            term=coeff
            for ep,d in zip(exps,delt):
                term*=d**ep
            out+=S.expand(term)
        assert all(S.expand(out).coeff(xs,j)==0 for j in range(i))
    print('E0=',list(E.subs(g,0)), 'matrix=',J.tolist(),'weighted divisibility PASS')
q1=(160*s**3-60*s**2-240*s*a+51*s+60*a)/29
q2=(60*s**4-20*s**3-120*a**2+51*a)/29
q3=(-48*s**5+15*s**4+240*s**3*a-17*s**3-60*s**2*a-240*s*a**2+51*s*a+30*a**2)/29
f=S.expand(29*(q2+(Y-q1)*s-Z))
h=S.expand(29*(q3+(Y-q1)*a-W))
A=Q(51,29)
p=240*s**2-60*s+51; q=29*Y*s-29*Z-100*s**4+40*s**3-51*s**2
B=116*Y+320*s**3-240*s**2+60*s-51
C=-29*Y*s+29*Z-116*W-192*s**5+160*s**4-108*s**3+51*s**2
G1=240*s-60; G0=29*Y-160*s**3+60*s**2-51*s
assert S.expand(f+120*a*a-p*a-q)==0 and S.expand(4*h-f-B*a-C)==0
assert S.expand(29*(Y-q1)-G1*a-G0)==0
T=S.Poly(-120*C*C-p*C*B+q*B*B,s)
assert T.degree()==10 and T.LC()==81920
print('F5 nonzero: T degree, leading coefficient=',T.degree(),T.LC())
check_boundary(E([q1,q2,q3],[1,s,a],{s:g*u,a:g*g*v}),[1+Q(20,29)*z[0],1-Q(49,29)*z[0]+8*z[1],1-Q(69,29)*z[0]+9*z[1]+z[2]+Q(4197,1682)*z[0]**2],[1+A*u,u+A*v,v-A*u**3/3+A*u*v],[[1,-Q(252,29),-Q(180,29)],[0,-1,-Q(189,29)],[0,0,-Q(160,29)]])
def sweep(P,D):
    X1=-S.det(S.Matrix(P).jacobian([s,a,b]))
    return [X1]+[P[i]+D[i+1]*X1 for i in range(3)]
P2=a+s*b+s*s-s**3
P3=2*s*P2+a; P4=b-P2**2+2*s**4-2*s**5
D=[1,s,s*s,a]
E6=E(sweep([P2,P3,P4],D),D,{s:g*u,a:g**3*v,b:g**4*w})
check_boundary(E6,[1-29*z[0]+999*z[0]**2+355*z[0]*z[1]-41553*z[0]**3+z[3],1+27*z[0]-5*z[1],z[0]-12*z[1]+Q(2128,5)*z[0]**2+z[2],-4*z[0]-10*z[1]],[1-2*u,u-u*u,u*u+v,u**4-2*u*v+v+w],[[1,46,2,-15],[0,29,3,-16],[0,0,5,-17],[0,0,0,-2]])
P2=a*a+a+s*b+s**3
P3=2*s*P2+a+s**3+s*s*b
P4=3*s*s*P2+b+s**4
D=[1,s,s*s,s**3]
E7=E(sweep([P2,P3,P4],D),D,{s:g*u,a:g**3*v,b:g**4*w})
check_boundary(E7,[1-61*z[0]+9012*z[0]**2+Q(238,19)*z[0]*z[1]-Q(35823670,19)*z[0]**3+8*z[2]+z[3],1+59*z[0]+z[1]-5178*z[0]**2+19*z[2],-7*z[0]-27*z[1],-1-234*z[0]-5*z[1]],[1,u,u**3+u*u+v,u**4+u**3+w],[[1,91,-142,-13],[0,61,-120,-15],[0,0,-103,-20],[0,0,0,-19]])
A4=S.Matrix([s/3-4*s*s/3,2*s*s/3-8*s**3/9,2*s+7*s**3/9-2*s**4/3])
B4=S.Matrix([s*s-1,s**3,s**4+s*s+2]); D4=S.Matrix([1,s,s*s])
S4=A4+a*B4+g*D4
E4=S.Matrix([S.cancel(P.subs({s:g*u,a:g*v},simultaneous=True)/g**e).expand() for P,e in zip(S4,[1,2,1])])
assert E4.subs(g,0)==S.Matrix([u/3-v+1,2*u*u/3+u,2*(u+v)])
zz,tt,yy=S.symbols('zz tt yy')
stage4={g:1+x*yy+x*x*tt,u:1+x*zz,v:-Q(7,9)+Q(22,9)*x*yy+Q(8,3)*x*zz}
F4=[S.cancel(P.subs(stage4,simultaneous=True)/x**e).expand() for P,e in zip(E4,[1,2,1])]
assert S.Matrix(F4).subs(x,0)==S.Matrix([-Q(26,9)*yy-Q(35,9)*zz,Q(37,9)*yy*yy+Q(16,3)*yy*zz+Q(11,3)*zz*zz-Q(22,9)*tt,Q(20,3)*yy+Q(29,3)*zz])
print('F4 E0 and boundary x=0 PASS')
print('PASS all compact sweep coefficients and boundary matrices')
