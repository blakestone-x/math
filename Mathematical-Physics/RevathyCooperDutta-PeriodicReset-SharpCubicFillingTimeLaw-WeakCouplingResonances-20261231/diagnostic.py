import numpy as np
from scipy.linalg import eigh_tridiagonal, solve_discrete_lyapunov, null_space
import math
rng=np.random.default_rng(123)
for M in range(2,15):
 for _ in range(4):
  w=rng.exponential(size=M);w/=w.sum()
  theta=rng.uniform(-np.pi,np.pi,M)
  d=np.sqrt(w);V=null_space(d[None,:]);U=np.diag(np.exp(1j*theta));B=V.conj().T@U@V
  X=solve_discrete_lyapunov(B.conj().T,np.eye(M-1))
  D=(theta[None,:]-theta[:,None])/2
  C=np.zeros_like(D);mask=~np.eye(M,dtype=bool);C[mask]=1/np.tan(D[mask])
  T=C@w; Q=C.sum(axis=1)
  pred=(sum(1/w)+M*(M-2)+sum((T+w*Q)**2/w))/4
  assert abs(np.trace(X)-pred)<1e-5*pred
print('52 random Lyapunov checks PASS')
for a in [1,math.sqrt(2),2]:
 tau=np.pi/(2*a)
 for M in [20,40,80]:
  v=np.ones(M-1);v[0]=a
  E,V=eigh_tridiagonal(np.zeros(M),v)
  w=V[0]**2; phase=-tau*E; phasegap=(phase[None,:]-phase[:,None])/2
  C=np.zeros_like(phasegap);mask=~np.eye(M,dtype=bool);C[mask]=1/np.tan(phasegap[mask])
  T=C@w; Q=C.sum(axis=1)
  meantrace=(sum(1/w)+M*(M-2)+sum((T+w*Q)**2/w))/4/M**3
  if a==1: kappa=8*np.pi**2
  elif a==math.sqrt(2): kappa=4*tau**2*np.pi**2
  else:
   j=M-2 # highest bulk
   b=(2-a*a)/(a*a); wstar=2*np.pi**2/(a*a*b*b)
   kappa=4*wstar/(1+T[j]**2)
  U=(V*np.exp(-1j*tau*E))@V.T
  B=U[1:,1:]
  n=round(M**3/kappa)
  BB=np.linalg.matrix_power(B,n)
  ss=np.linalg.svd(BB,compute_uv=False)
  p=np.prod(1-ss**2)
  target=np.prod(1-np.exp(-np.arange(1,80)**2))**2
  print(f'a={a:.8g}, M={M}, trace scaled={meantrace:.6g}, trace target={np.pi**2/(3*kappa):.6g}, p={p:.6g}, target={target:.6g}, kappa={kappa:.5g}')
