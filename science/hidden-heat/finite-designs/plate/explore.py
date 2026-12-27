import numpy as np
from scipy.optimize import differential_evolution,brentq
N=128
t=np.exp(2j*np.pi*np.arange(N)/N)
def max_x(s):
 # derivative at v=x² : [(s²-1)+2s+ (s(s²-1)-2s²) v]
 return np.sqrt(max(0.,(s*s-1+2*s)/(s*(1+2*s-s*s))))
def val(s,z):
 v=abs(z)**2
 return (1-v)*(1+s**2*v)/abs(1-s*z**2)**2
def calc(params,k=8,report=False):
 s,a,q=params
 p=max_x(s)
 R=(p+a)/(1+a*p)
 if R<=q:return 1.
 z=(q*t-a)/(1-a*q*t)
 u=val(s,z)/val(s,p)
 b=(k-1)/(k+1)
 n=np.arange(1,N//2)
 delta=-b*2*(np.fft.fft(u)/N)[1:N//2].real@(((q/R)**n-(q*R)**n)/(1-b*q**(2*n)))
 if report:
  lo,hi=(-q-a)/(1+a*q),(q-a)/(1-a*q)
  print('s,a,q',s,a,q,'k',k,'x*',p,'R',R,'bounds',lo,hi,'gain',delta,'axis span',lo/(1-s*lo**2),hi/(1-s*hi**2),'hot',p/(1-s*p**2),'total',1/(1-s),'old M',val(s,p)/4/(1-s*s))
 return -delta
if __name__=='__main__':
 for k in [1.2,2,4,8,20,100,1000]:
  res=differential_evolution(lambda p:calc(p,k),[(.415,.98),(0.,.99),(.01,.975)],tol=1e-9,seed=345)
  calc(res.x,k,True)
