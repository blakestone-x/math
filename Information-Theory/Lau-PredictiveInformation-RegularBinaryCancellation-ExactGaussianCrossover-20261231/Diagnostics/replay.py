"""Gaussian crossover root and exact finite-record alternating-phase comparison."""
import numpy as np
from scipy.integrate import quad
from scipy.optimize import brentq
from scipy.stats import binom
from scipy.signal import fftconvolve
from scipy.special import expit,xlogy
from math import sqrt,pi,log
def F(u):
 if u==0:return 0.
 def f(t):
  z=u/2+sqrt(u)*t
  return np.logaddexp(0,-z)*np.exp(-t*t/2)/sqrt(2*pi)/log(2.)
 return 1-quad(f,-14,14,epsabs=1e-12)[0]
def psi(u):return 2*F(u)-F(2*u)
for e in [.1,.5,.9,.99]:
 root=brentq(lambda u:psi(u)-e,0,1000)
 print('target',e,'u*',format(root,'.12f'))
# Deterministic alternation, equal initial phases, p0=(1-eps)/2, p1=(1+eps)/2.
# For even L, true-phase log likelihood is difference of two independent
# binomial counts multiplied by a constant; fft convolution gives exact
# finite-distribution evaluation up to numerical roundoff.
def b(L,eps):
 assert L%2==0
 n=L//2; p0=(1-eps)/2;p1=(1+eps)/2;k=np.arange(n+1)
 dist=fftconvolve(binom.pmf(k,n,p0),binom.pmf(k,n,p1)[::-1]);dist=np.maximum(dist,0);dist/=dist.sum()
 llr=np.arange(-n,n+1)*log(p0*(1-p1)/(p1*(1-p0)))
 t=expit(llr)
 h=-(xlogy(t,t)+xlogy(1-t,1-t))/log(2)
 return np.dot(dist,h)
U=brentq(lambda u:psi(u)-.9,0,1000)
for eps in [1/8,1/16,1/32,1/64,1/128]:
 L=2*round(U/(8*eps**2))
 e=1-2*b(L,eps)+b(2*L,eps);u=4*L*eps**2
 print('eps',eps,'L',L,'u',format(u,'.9f'),'finiteE',format(e,'.12f'),'limitE',format(psi(u),'.12f'),'absErr',format(abs(e-psi(u)),'.3g'))
