import numpy as np
from scipy.linalg import eigh
from fractions import Fraction as F
from math import lcm,ceil,isqrt
n=128; S=10**12
j=np.arange(1,n+1.); E=np.eye(n); J=np.diag(j); K=np.diag(1/j)
T3=3*E+np.eye(n,k=1)+np.eye(n,k=-1)
T4=4*E-np.eye(n,k=1)-np.eye(n,k=-1)
As=[K@T3@K,E,J@T4@J]
def fun(A,f):
 d,U=eigh(A);return (U*f(d))@U.T
X=(12**(1/3))*E
for it in range(150):
 P=fun(X,np.sqrt); R=fun(X,lambda x:1/np.sqrt(x))
 C=sum(fun(R@A@R,np.log) for A in As)/3
 if np.linalg.norm(C,'fro')<1e-10:break
 X=P@fun(C*.2,np.exp)@P; X=(X+X.T)/2
R=fun(X,lambda x:1/np.sqrt(x))
def ints(A): return np.array([[int(round(float(x)*S)) for x in row] for row in A],dtype=object)
Ri=ints(R); I=np.eye(n,dtype=int).astype(object)
L=lcm(*range(1,n+1)); Ld=np.diag([L//i for i in range(1,n+1)]).astype(object)
Ji=np.diag(np.arange(1,n+1,dtype=int)).astype(object)
A1=Ld@(3*I+np.eye(n,k=1,dtype=int).astype(object)+np.eye(n,k=-1,dtype=int).astype(object))@Ld
A3=Ji@(4*I-np.eye(n,k=1,dtype=int).astype(object)-np.eye(n,k=-1,dtype=int).astype(object))@Ji
Bs=[(Ri@A1@Ri.T,S*S*L*L),(Ri@Ri.T,S*S),(Ri@A3@Ri.T,S*S)]
def rows(A):return max(sum(abs(int(x)) for x in row) for row in A)
def eigcert(N,b):
 d,Q=eigh(np.asarray(N,dtype=float)/float(b))
 Di=np.array([int(round(float(x)*S)) for x in d],dtype=object)
 Qi=ints(Q)
 de=F(rows(Qi.T@Qi-S*S*I),S*S)
 assert de<F(1,2)
 P=(Qi*Di)@Qi.T
 r=F(rows(S**3*N-b*P),b*S**3)
 ma=F(max(abs(x) for x in Di),S)
 e=r+3*de*ma
 lo=F(min(Di),S)-e
 assert lo>0
 return Di,Qi,de,e,lo
def logboundgui(x):
 e=0
 while x>=2:x/=2;e+=1
 while x<1:x*=2;e-=1
 def series(z):
  p=z; v=F(0)
  for i in range(32):
   v+=p/(2*i+1);p*=z*z
  return 2*v
 y=series((x-1)/(x+1))+e*series(F(1,3))
 # Each omitted series tail < 3^(-64); after scaling and |e|<100, <1e-25.
 assert abs(e)<100
 return int(round(y*S))
logs=[]; err=F(0)
for N,b in Bs:
 D,Q,de,e,lo=eigcert(N,b)
 li=np.array([logboundgui(F(x,S)) for x in D],dtype=object)
 lmax=F(max(abs(int(x)) for x in li),S)
 # approximation scalar log error <= 1/S (round and omitted tail)
 err+=e/lo+3*de*lmax+(1+de)/S
 logs.append((Q*li)@Q.T)
 print('individual log bound',float(err),flush=True)
res=F(rows(sum(logs)),3*S**3)+err/3
eta=(isqrt(n)+1)*res
assert 0<=eta<F(345,10**7)
print('Karcher Frobenius residual bound',float(eta),flush=True)
# X candidate=(R.T R)^-1 and target J X J; inverse C
D,Q,de,e,lo=eigcert(Ld@Ri.T@Ri@Ld,S*S*L*L)
mx=F(max(D),S)
lm=(1/(mx+e),1/(mx-e))
print('candidate lambda bracket',*[float(x) for x in lm],flush=True)
# exp +/-eta bounded by 1/(1-eta) and 1-eta. IMS (1+δ)^(-2/3) >= 1-(2/3)δ.
delta=F(5,2*n*n)
interval=(lm[0]*(1-eta)*(1-F(2,3)*delta),lm[1]/(1-eta))
print('exact final bracket',*[float(x) for x in interval],flush=True)
assert interval[0]>F(22265,10000) and interval[1]<F(22275,10000)
print('CERTIFIED 2.2265 < c < 2.2275')
