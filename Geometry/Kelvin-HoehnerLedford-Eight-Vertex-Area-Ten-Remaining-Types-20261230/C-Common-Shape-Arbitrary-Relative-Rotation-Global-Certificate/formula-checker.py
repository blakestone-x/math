import sympy as S
w,x,y,z,s,v,r,u=S.symbols('w x y z s v r u',real=True)
N=w*w+x*x+y*y+z*z
R=S.Matrix([[N-2*(y*y+z*z),2*(x*y-w*z),2*(x*z+w*y)],[2*(x*y+w*z),N-2*(x*x+z*z),2*(y*z-w*x)],[2*(x*z-w*y),2*(y*z+w*x),N-2*(x*x+y*y)]])/N
# independent expansion from actual eight mixed triangle d values
d=(1-u*v)/2
P=[S.Matrix(t) for t in [(r,0,-u),(s,0,v),(-s,0,v),(-r,0,-u),(0,-r,u),(0,-s,-v),(0,s,-v),(0,r,u)]]
Pr=[R*p if i in {0,3,5,6} else p for i,p in enumerate(P)]
# only cross-block d's need R: dot exactly, internal d fixed formula from unit geometry
def hd(i,j):
 if (i in {0,3,5,6})==(j in {0,3,5,6}): return (1-P[i].dot(P[j]))/2
 return (1-Pr[i].dot(Pr[j]))/2
T=lambda S0,O0:2*d*(S0+O0)-d*d-(S0-O0)**2
mx=(1-s*r*R[0,0]+u*v*R[2,2])/2
my=(1-s*r*R[1,1]+u*v*R[2,2])/2
ar=(s*u*R[0,2]-v*r*R[2,0])/2
ac=(r*v*R[1,2]-u*s*R[2,1])/2
mo=(1+u*u*R[2,2])/2
orr=-r*u*R[2,0]/2;oc=r*u*R[1,2]/2;orc=-r*r*R[1,0]/2
for a,i,j in [(1,0,1),(-1,3,2)]:
 assert S.cancel(hd(i,j)-(mx+a*ar))==0
for b,i,j in [(-1,4,5),(1,7,6)]:
 assert S.cancel(hd(i,j)-(my+b*ac))==0
for a,i in [(1,0),(-1,3)]:
 for b,j in [(-1,4),(1,7)]:
  assert S.cancel(hd(i,j)-(mo+a*orr+b*oc+a*b*orc))==0
# use independent polynomial numerator by enumerating eight mixed face values
actual=[]
for a in [-1,1]:
 for b in [-1,1]:
  O=mo+a*orr+b*oc+a*b*orc
  actual += [T(mx+a*ar,O),T(my+b*ac,O)]
# compute directly N² times mean, avoid expensive cancel
mean_num=sum(S.cancel(N*N*f) for f in actual)/8
S0=(1-s*r+u*v)/2;O0=(1+u*u)/2
B_S=d+O0-S0;B_O=d+S0-O0
b0=s*r;c0=u*u;a0=(s*r-2*u*v)/2
P0=s*u+r*(u-v);Q0=s*u-r*(u-v)
L_U=2*(B_S*a0-B_O*c0);L_Z=2*B_S*b0
U=x*x+y*y;Z=z*z;W=w*w
cU2=L_U-(a0+c0)**2-b0*b0/4
cUZ=L_U+L_Z-2*(a0+c0)*b0-(P0*P0+r*r*u*u)/2
cUW=L_U-(Q0*Q0+r*r*u*u)/2
cZ2=L_Z-b0*b0;cZW=L_Z-r**4;cXY=b0*b0-r**4;cWX=-2*(P0*Q0-r*r*u*u+r**4)
expected=N*N*T(S0,O0)+cU2*U*U+cUZ*U*Z+cUW*U*W+cZ2*Z*Z+cZW*Z*W+cXY*x*x*y*y+cWX*w*x*y*z
assert S.expand(mean_num-expected)==0
print('direct geometry 8 mixed-edge identities and exact quartic mean numerator PASS')
# generic Walsh coefficient check, completely independent symbols
m,a,b,om,c,e,f,dc=S.symbols('m a b om c e f dc')
vals={(i,j):2*dc*(m+i*a+j*b+om+i*c+j*e+i*j*f)-dc**2-(m+i*a+j*b-(om+i*c+j*e+i*j*f))**2 for i in [-1,1] for j in [-1,1]}
coeff=[S.expand(sum((i**k)*(j**l)*V for (i,j),V in vals.items())/4) for k,l in [(0,0),(1,0),(0,1),(1,1)]]
D0=m-om;Da=a-c;Db=b-e;Dab=-f
for actual,expected in zip(coeff,[2*dc*(m+om)-dc**2-(D0**2+Da**2+Db**2+Dab**2),2*(dc*(a+c)-(D0*Da+Db*Dab)),2*(dc*(b+e)-(D0*Db+Da*Dab)),2*(dc*f-(D0*Dab+Da*Db))]):
 assert S.expand(actual-expected)==0
assert S.expand(sum((V-coeff[0])**2 for V in vals.values())/4-sum(c*c for c in coeff[1:]))==0
print('independent generic Walsh variance and coefficients PASS')
F={tuple(sorted(f)) for f in [(0,1,4),(0,1,7),(0,4,5),(0,5,6),(0,6,7),(1,2,4),(1,2,7),(2,3,4),(2,3,7),(3,4,5),(3,5,6),(3,6,7)]}
for swaps in [[(1,2),(4,7),(0,3),(5,6)],[(4,7),(5,6)],[(1,2),(0,3)],[(1,6),(2,5),(4,3),(7,0)]]:
 p=list(range(8))
 for i,j in swaps:p[i],p[j]=p[j],p[i]
 assert {tuple(sorted(p[i] for i in f)) for f in F}==F
print('4 graph automorphisms PASS')
