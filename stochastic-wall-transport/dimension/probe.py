import numpy as np, scipy.linalg as sl,scipy.special as sp
x,w=sp.roots_legendre(150);w=w/2
n=24
def d(j):
 return np.array([np.zeros_like(x) if i<j else sp.eval_jacobi(i-j,4+j,4+j,x)*sp.poch(i+9,j)/2**j for i in range(0,n,2)]).T
V=(1-x*x)**2
D=-4*x*(1-x*x)
H=12*x*x-4
P=V[:,None]*d(0)
Q=2*(D[:,None]*d(0)+V[:,None]*d(1))
R=4*(H[:,None]*d(0)+2*D[:,None]*d(1)+V[:,None]*d(2))
G=lambda P:P.T@(w[:,None]*P)
def e(t):return G(P)*t+2*G(Q)+G(R)/t
def ev(t,y):
 a,b=sl.eigh(P.T@((w*y)[:,None]*P),e(t))
 return a[-1],(P@b[:,-1])**2
def solve(B,t=25):
 q=ev(t,np.ones_like(w))[1]
 for i in range(300):
  y=(1+B*B*q/2)**-2
  a,g=ev(t,y)
  if np.max(abs(g-q))<1e-14:break
  q=(q+g)/2
 return y
if __name__=='__main__':
 for B in [0,.5,1,2,3,4,5,6,8,10,12,15,20,25,30,40,50,100]:
  y=solve(B)
  print(B, sorted([(round(1/ev(t,y)[0],6),t) for t in [1,2,4,5,8,9,10,13,16,17,18,20,25,26,29,32,34,36,37,40,41,45,49,50,52,53,58,61,64,65]])[:5])
