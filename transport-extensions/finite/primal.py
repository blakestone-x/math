import numpy as np, scipy.optimize as so
import sys
B=int(sys.argv[1])
b=B**2/2
N=120
grid=np.expm1(np.linspace(0,np.log1p(B**1.7),N+1))/(2*B**1.7)
x=(grid[1:]+grid[:-1])/2
wt=2*np.diff(grid)
k=np.unique(np.round(np.exp(np.arange(0,np.log(b),.03))))[:,None,None]
def G(x,y):
 t=k*(x-y)
 return (1+abs(t))*np.exp(-abs(t))
def H(x,y):
 t=k*(x-y)
 return t*np.exp(-abs(t))
def C(x):
 return np.concatenate([G(x,0),H(x,0),G(x,1),H(x,1)],-1)
def tr(x):
 return x.swapaxes(-1,-2)
c=C(x[:,None])
r=np.exp(-k[:,0,0]); t=k[:,0,0]
A=np.zeros((len(t),4,4));A[:]=np.eye(4)
A[:,0,2]=A[:,2,0]=(1+t)*r
A[:,0,3]=A[:,3,0]=-t*r
A[:,1,2]=A[:,2,1]=t*r
A[:,1,3]=A[:,3,1]=(1-t)*r
K=(G(x[:,None],x)+G(x[:,None],1-x)-c@np.linalg.inv(A)@tr(c+C(1-x[:,None])))/(8*k)
u=np.ones((len(t),N,1))
Q=[]; data=[]
p=np.zeros(0)
q=np.zeros(N)
for it in range(150):
 f=1/(1+q)
 s=(np.sqrt(wt)*f)[None,:,None]
 for j in range(25 if it==0 else 6):
  v=K@(s*u)
  e=np.linalg.norm(v*s,axis=1,keepdims=True)
  u=v*s/e
 lam=e.ravel()
 lo=1/(wt@f)
 hi=lo**2*(wt@f**2+b*max(lam))
 print(it,lo,hi,t[lam.argmax()],flush=True)
 if hi-lo<1.e-7*lo or it==149:
  break
 idx=np.where((lam>=np.roll(lam,1))&(lam>=np.roll(lam,-1))&(lam>=.965*max(lam)))[0]
 Q.extend((b*v**2/e)[idx,:,0])
 data.extend(zip(idx,((s*u/e**.5)[idx,:,0])))
 p=np.r_[p,np.zeros(len(idx))]
 if not p.sum():p[0]=1
 M=np.array(Q)
 def fun(p):
  s=p.sum()
  if not s:return 1.e6,-np.ones_like(p)
  f=1/(1+(p@M)/s)
  d=-M@(wt*f**2)
  return (wt@f)*lo,(d-p@d/s)*lo/s
 res=so.minimize(fun,p,bounds=[(0,None)]*len(p),method='L-BFGS-B',jac=True,options=dict(ftol=1.e-15,gtol=1.e-10,maxiter=300))
 p=res.x/res.x.sum()
 data=[row for row,keep in zip(data,p>1e-10) if keep]
 Q=list(M[p>1e-10]);p=p[p>1e-10];q=p@Q
print('p', [(t[i],a) for a,(i,_) in zip(p,data)])
z=np.expm1(np.linspace(0,np.log1p(B**1.7),501))/(2*B**1.7)
out=[z]
ks=[]
def dC(x):
 return np.concatenate([-H(x,0),(1-abs(k*x))*np.exp(-abs(k*x)),-H(x,1),(1-abs(k*(x-1)))*np.exp(-abs(k*(x-1)))],-1)
kk=k.copy()
for a,(i,d) in zip(p,data):
 k=kk[i:i+1]
 ks.append(int(k.item()))
 r=(np.linalg.inv(A[i])@tr(c[i:i+1]+C(1-x[:,None]))@d).reshape(4)
 for der in [0,1]:
  U=G if der==0 else lambda x,y:-H(x,y)
  L=C if der==0 else dC
  val=((U(z[:,None],x)+U(z[:,None],1-x))@d-L(z[:,None])@r)*np.sqrt(a)/(8*k.item()**(1-der))
  val=val.ravel();val[0]=0
  if der:val[-1]=0
  out.append(val)
X=np.array(out[1:]).reshape(-1,2,len(z))
Y=[z]
for radius in sorted(set(ks)):
 weights=np.sqrt(p)*(np.array(ks)==radius)
 Y.extend(np.einsum('i,ijk->jk',weights/np.linalg.norm(weights),X))
np.savetxt('seed'+str(B)+'.dat',np.array(Y).T,header=' '.join(map(str,sorted(set(ks)))))
from scipy.interpolate import CubicHermiteSpline
w=CubicHermiteSpline(z,np.array(Y[1::2]).T,np.array(Y[2::2]).T)
h=np.array(sorted(set(ks)))
E=R=0
for a,wt in zip(*np.polynomial.legendre.leggauss(8)):
 l=np.diff(z); x=z[:-1]+l*(1+a)/2
 E+=wt*l@np.sum((w(x)*h)**2+2*w(x,1)**2+(w(x,2)/h)**2,axis=1)
 R+=wt*l@(1/(1+b*np.sum(w(x)**2,axis=1)))
print('estimates',E,1/R)
