import numpy as np
from scipy.special import gammaln,logsumexp
from scipy.linalg import null_space
from scipy.optimize import brentq
rng=np.random.default_rng(20261225)
m=3;p=m-1
a=lambda s:2/(s+np.sqrt(s*s-4*p))
J0=lambda s:m/2*np.log1p((s/m)**2)
J1=lambda s:m/2*np.log1p(a(s)**2)-np.log(a(s))
s0=brentq(lambda s:J0(s)-J1(s),2*np.sqrt(p)+1e-10,m)
J=J0(s0)
T=null_space(np.ones((1,m)))
N=np.ones(m)/np.sqrt(m)
def phi2(q):return (1-q*q)/(1+q*q)**2
def modes(s):
 aa=a(s);v0=np.full(m,s/m);v1=np.full(m,aa)
 vs=[v0]+[np.array([1/aa if i==j else aa for i in range(m)]) for j in range(m)]
 lam=[(s/m)/(1+(s/m)**2)]+[aa/(1+aa*aa)]*m
 H=[T.T@np.diag(phi2(v))@T for v in vs]
 C=[np.exp(-.5*np.log1p(v*v).sum())/(np.sqrt(2*np.pi*m)*l*np.sqrt(np.linalg.det(h))) for v,l,h in zip(vs,lam,H)]
 return vs,np.array(lam),H,np.array(C)
_,l0,_,C0=modes(s0)
print("s*, J*, slopes, prefactors",s0,J,l0[:2],C0[0],C0[1:].sum())
def sim(nu,z,cnt=250000):
 s=s0+z/nu
 vs,lam,H,C=modes(s)
 idx=rng.integers(0,len(vs),cnt);u=np.empty((cnt,m))
 for i,(v,l,h) in enumerate(zip(vs,lam,H)):
  mask=idx==i;n=mask.sum()
  y=rng.exponential(1/(nu*np.sqrt(m)*l),n)
  w=rng.multivariate_normal(np.zeros(m-1),np.linalg.inv(h)/nu,n)
  u[mask]=v+w@T.T+y[:,None]*N
 y=(u.sum(axis=1)-s)/np.sqrt(m)
 lps=[]
 for v,l,h in zip(vs,lam,H):
  w=(u-v)@T
  lp=(m-1)/2*np.log(nu/(2*np.pi))+.5*np.linalg.slogdet(h)[1]-.5*nu*np.einsum('ni,ij,nj->n',w,h,w)+np.log(nu*l*np.sqrt(m))-nu*l*np.sqrt(m)*y
  lps.append(lp)
 logprop=logsumexp(lps,axis=0)-np.log(len(vs))
 logcn=gammaln((nu+1)/2)-gammaln(nu/2)-.5*np.log(np.pi*nu)
 logw=m/2*np.log(nu)+m*logcn-(nu+1)/2*np.log1p(u*u).sum(axis=1)-logprop+.5*np.log(nu)+nu*J
 W=np.exp(logw)
 pred=np.sum(C0*np.exp(-l0*z))
 print(nu,z,"est",W.mean(),"pred",pred,"ratio",W.mean()/pred,"mcse",W.std(ddof=1)/np.sqrt(cnt))
for nu in [1000,5000,20000]:
 for z in [-3,0,3]:sim(nu,z)
