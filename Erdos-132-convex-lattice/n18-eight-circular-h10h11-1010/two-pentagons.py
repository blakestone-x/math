from itertools import combinations
from sympy import Poly, symbols, QQ, CRootOf
from fractions import Fraction as Q
x,z=symbols('x z')
w=CRootOf(z**4-5*z*z+5,3) # 2 cos 18 degrees, largest positive root
K=QQ.algebraic_field(w)
P=lambda f:Poly(f,x,domain=K)
one=P(1);u=P(x);h=one+u*u
c0=P(w*w/2-1);s0=P((w**3-3*w)/2)
c=[one];s=[P(0)]
for j in range(5):
 c.append(c[-1]*c0-s[-1]*s0);s.append(s[-1]*c0+c[-2]*s0)
assert c[5]==-one and not s[5]
cu=one-u*u;su=2*u
def cosu(k,sign):return c[k]*cu-sign*s[k]*su # numerator, denominator h
d=2-2*c[4];h2=h*h
c2=cu*cu-su*su;s2=2*cu*su
def old(k,sgn):return 2*h2-2*(c[k]*c2-sgn*s[k]*s2)
V=[old(0,1),old(2,-1),(2-2*c[2])*h2,old(2,1),old(4,-1)]
zl,zh=Q(19,10),Q(191,100)
f=lambda y:y**4-5*y*y+5
assert f(zl)<0<f(zh) and 2*zl*zl>5
def mul_interval(A,B):
    pts=[a*b for a in A for b in B]
    return min(pts),max(pts)
def interval(a):
    L=R=Q(0)
    for c in K.convert(a).to_list():
        L,R=mul_interval((L,R),(zl,zh))
        q=Q(int(c.numerator),int(c.denominator))
        L+=q;R+=q
    return L,R
def sign_on(G):
    L=R=Q(0)
    for c in G.all_coeffs():
        L,R=mul_interval((L,R),(Q(0),Q(1,6)))
        a,b=interval(c)
        L+=a;R+=b
    return 1 if L>0 else -1 if R<0 else 0
for typ,seq in enumerate([[(1,-1),(1,1),(3,-1),(3,1),(5,-1)],[(0,1),(2,-1),(2,1),(4,-1),(4,1)]]):
 cj=[cosu(k,s) for k,s in seq];a=cj[-1]
 U=[2*(a-b)*h for b in cj[:-1]]
 # If q_i is old L_j, then r U_i=L_j-d² with common denominator h².
 W=[b-d*h2 for b in V]
 S=[]
 for idx in combinations(range(4),3):
  for ranks in combinations(range(5),3):
   i,j,k=idx; p,q,r=ranks
   # r=Wp/Ui; farthest squared distance is d².
   H=(1-d)*U[i]*U[i]*h+W[p]*W[p]*h-2*a*U[i]*W[p]
   G=H.gcd(U[i]*W[q]-U[j]*W[p]).gcd(U[i]*W[r]-U[k]*W[p])
   # zero tangent parameter means δ=0. h=0 has no real roots.
   while G.degree()>0:
    g=G.gcd(u*h)
    if g.degree()==0:break
    G=G.exquo(g)
   if G.degree()>0:
    assert sign_on(G),(typ,idx,ranks,G)
    S.append(G.degree())
 print('PASS type',typ,'40 assignments; nonconstant GCDs',len(S),'all one sign on [0,1/6]; no root',flush=True)
