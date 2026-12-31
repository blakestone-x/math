"""Check the exact partial-transpose identities and high-precision values.
No numerical check is needed for the proof.
"""
import sympy as sp
import mpmath as mp
a,b,c,d,e,f,g,h,t=sp.symbols('a b c d e f g h t',real=True)
v=sp.Matrix([a,0,0,b,0,c,d,0]); w=sp.Matrix([0,e,f,0,g,0,0,h])
R=v*v.T+w*w.T
X=sp.Matrix(8,8,lambda i,j:R[(j//4)*4+i%4,(i//4)*4+j%4])
odd=[1,7,2,4]; even=[0,6,3,5]
assert X.extract(odd,even)==sp.zeros(4)
expected_odd=sp.Matrix([[e**2,b*c,e*f,a*c],[b*c,h**2,b*d,g*h],[e*f,b*d,f**2,a*d],[a*c,g*h,a*d,g**2]])
expected_even=sp.Matrix([[a**2,f*g,a*b,e*g],[f*g,d**2,f*h,c*d],[a*b,f*h,b**2,e*h],[e*g,c*d,e*h,c**2]])
assert X.extract(odd,odd)==expected_odd
assert X.extract(even,even)==expected_even
def traceB(X):
 return sp.Matrix(4,4,lambda i,j:sum(X[4*(i//2)+2*k+i%2,4*(j//2)+2*k+j%2] for k in range(2)))
AC=traceB(X)
assert AC.extract([0,3],[0,3])==sp.Matrix([[a*a+f*f,b*d+e*g],[b*d+e*g,c*c+h*h]])
assert AC.extract([0,3],[1,2])==sp.zeros(2)
L=sp.symbols('L', positive=True); r=1+1/L;x=L;da=4*L
c2=da*x*x/(r*(1+L));b2=c2+(r-1/r)*da*x*x
q1=da*x*x/r-c2;q0=q1/(r*r*x*x);tt=(r*r-r**-2)*q1/(x*x)
f2=r*r*c2/x**2;g2=b2/(r*r*x*x)
for z in [g2+q0-da/r, f2+tt+q0-r*da,c2+q1-da*x*x/r,b2+q1-r*da*x*x]:
 assert sp.simplify(z)==0
print('All symbolic parity and partial-trace block identities passed.')
mp.mp.dps=100
def neg(X):
 vals=mp.eigsy(X,eigvals_only=True);return sum(-q for q in vals if q<0)
def seq(L):
 L=mp.mpf(L);r=1+1/L;x=L;a=4*L;d=mp.mpf(1);e=a*x;h=d*x
 c=mp.sqrt(d*a*x*x/(r*(1+L))); b=-mp.sqrt(c*c+(r-1/r)*d*a*x*x);f=r*c/x;g=b/(r*x)
 V=mp.matrix([a,0,0,b,0,c,d,0]);W=mp.matrix([0,e,f,0,g,0,0,h]); R=V*V.T+W*W.T;Z=sum(R[i,i] for i in range(8))
 X=mp.matrix(8,8)
 for i in range(8):
  for j in range(8):X[i,j]=R[(j//4)*4+i%4,(i//4)*4+j%4]
 AB=mp.matrix(4,4);AC=mp.matrix(4,4)
 for i in range(4):
  for j in range(4):
   AB[i,j]=sum(X[2*i+k,2*j+k] for k in range(2))
   AC[i,j]=sum(X[4*(i//2)+2*k+i%2,4*(j//2)+2*k+j%2] for k in range(2))
 N=neg(X)/Z;B=neg(AB)/Z;C=neg(AC)/Z; D=N-B
 q1=d*a*x*x/r-c*c;q0=q1/(r*r*x*x);t=(r*r-r**-2)*q1/(x*x)
 assert C>0 and D>0 and q0>t and D<t*t/(Z*(q0-t)) 
 return [L,D,C,D/C**2,D*L**5,D*L**6,C*L**2]
print('L, Delta, N_AC, Delta/N_AC^2, Delta L^5, Delta L^6, N_AC L^2')
for L in [16,32,64,128,256,512,1024,10000,1000000]:
 print(', '.join(mp.nstr(v,12) for v in seq(L)))
