import sympy as S
x,e,z,c,r,C,T,v=S.symbols('x e z c r C T v',real=True)
a,b,d,f,g,h,i=S.symbols('a b d f g h i',real=True)
# h11=0; h12=a,h21=b,h22=d,h31=f,h32=g,h41=h,h42=i
H1=S.Matrix([0,b,f,h]); H2=S.Matrix([a,d,g,i])
X=S.Matrix([1,0,0,0]); Y=S.Matrix([0,r,0,0]); E=S.Matrix([c*C,c*T,v,0])
wprime=H1*(Y.dot(E))+X*(H2.dot(E))-H2*(X.dot(E))-Y*(H1.dot(E))
wsecond=2*(H1*(H2.dot(E))-H2*(H1.dot(E)))
unit=S.Matrix([T,-C,0,0]); y=c*r
normprime=unit.dot(wprime)
normsecond=(wprime.dot(wprime)-normprime**2)/y+unit.dot(wsecond)
rhoprime2=f*f+h*h+(a*a+b*b+2*r*a*b)/(1-r*r)
Q=(x-e*y)*rhoprime2+e*normsecond+z*normprime**2
V=[a,b,d,f,g,h,i]
M=S.hessian(Q,V)/2
N=S.zeros(7)
N[0,0]=N[1,1]=(x-e*y)/(1-r*r);N[0,1]=(x*r-e*c)/(1-r*r)
N[0,3]=-e*v*T;N[1,4]=-e*v*C
N[2,2]=z*c*c;N[2,3]=v*(e+z*y)*C;N[2,4]=z*c*v*T
N[3,3]=x-e*r/c*(C*C-v*v)+z*r*r*v*v*C*C;N[4,4]=e*C*C/(c*r)+z*v*v*T*T
N[3,4]=-(e/c-z*r*v*v)*T*C
N[5,5]=x-e*y*C*C;N[5,6]=-e*c*T*C;N[6,6]=e*c*C*C/r
for k in range(7):
 for l in range(k):N[k,l]=N[l,k]
G=S.groebner([C*C+T*T-1,c*c+v*v-1],T,v,C,c,r,x,e,z)
bad=[]
for k in range(7):
 for l in range(k,7):
  num,den=S.fraction(S.together(M[k,l]-N[k,l]))
  if G.reduce(S.expand(num))[1]!=0:bad.append((k,l,S.factor(G.reduce(S.expand(num))[1])))
print('bad',bad,'checks',28)
# exact symbolic Schur complements via source matrix on first 5 directions
N5=N[:5,:5]
Sch=N5[2:,2:]-N5[2:,:2]*N5[:2,:2].inv()*N5[:2,2:]
# use scalar pivot d
Sc=Sch[1:,1:]-Sch[1:,:1]*Sch[:1,1:]/Sch[0,0]
k=(x-e*y)/(x*x-e*e*c*c)
be=e/y-e*e*(1-c*c)*k
ga=-e*(2-c*c)/c+e*e*(1-c*c)*(x*y/c-e*c)/(x*x-e*e*c*c)
al=x-e*y/(c*c)*(C*C*(1+2*v*v)-v*v)-e*e*v*v/(z*c*c)*C*C-e*e*v*v*k*(1-C*C)
Target=S.Matrix([[al,ga*T*C],[ga*T*C,be*C*C]])
bb=[]
for k in range(2):
 for l in range(k,2):
  num,den=S.fraction(S.together(Sc[k,l]-Target[k,l]))
  if G.reduce(S.expand(num))[1]!=0:bb.append((k,l))
print('schur',bb,'checks',3)

