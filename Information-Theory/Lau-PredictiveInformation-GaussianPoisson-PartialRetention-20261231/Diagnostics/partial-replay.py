"""Finite tilted matrices versus the claimed Gaussian–Poisson limit."""
import numpy as np
from scipy.integrate import quad
from scipy.special import xlogy,expit
from math import exp,sqrt,pi,log
# State, input -> probability of y=1. Every scenario has p_0(.5)=p_1(.5)=.5.
cases={'full':np.array([[.2,.8],[.7,.3]]),
       'disjoint':np.array([[0.,1.],[1.,0.]]),
       'mixed':np.array([[0.,1.],[.2,.8]])}
def joint(case,e):
 R=cases[case];mu=np.array([.5-e/2,.5+e/2])
 return np.stack([(1-R)*mu,R*mu],axis=2)
def tilted(case,e,a,xi,flip):
 q0=joint(case,0);q=joint(case,e);p=q.sum(axis=1);K=np.zeros((2,2),complex);phi=0j
 for s in range(2):
  for y in range(2):
   j=s^flip[y]
   K[s,j]+=(1-a)*p[s,y]*np.exp(1j*xi*np.log(p[s,y]/p[1-s,y]))
   for x in range(2):
    if q0[s,x,y]>0 and q0[1-s,x,y]>0:
     K[s,j]+=a*q[s,x,y]*np.exp(1j*xi*np.log(q[s,x,y]/q[1-s,x,y]))
     phi+=.5*q0[s,x,y]*np.exp(1j*xi*np.log(q0[s,x,y]/q0[1-s,x,y]))
 return K,phi
for case in cases:
 # derivative of p1-p0 with respect to eps, exact linear input change.
 d=(joint(case,1).sum(axis=1)[1]-joint(case,1).sum(axis=1)[0])
 J=np.sum(d*d/.5)
 for flip in [(0,1),(1,1)]:
  for eps in [1/32,1/128,1/512,1/2048]:
   L=round(1.5/eps**2);a=.7/L;u=L*eps**2;v=L*a
   err=[]
   for xi in [0.,.3,1.,2.]:
    K,phi=tilted(case,eps,a,xi,flip)
    exact=np.linalg.matrix_power(K,L)@np.ones(2)
    limit=np.exp(u*J*(1j*xi-xi*xi)/2+v*(phi-1))
    err.append(np.max(np.abs(exact-limit)))
   print(case,flip,'eps=',eps,'max char err=',format(max(err),'.6g'))
   if eps==1/2048:assert max(err)<.005
# Disjoint case entropy formula at u=0: exactly one informative retained
# label fixes phase in any finite word, no-retention probability (1-alpha)^L.
for v in [.1,.7,2.]:
 L=100000;a=v/L
 exact=(1-(1-a)**L)**2;lim=(1-np.exp(-v))**2
 print('disjoint pure Poisson v=',v,'finite=',exact,'limit=',lim)
 assert abs(exact-lim)<1e-5
