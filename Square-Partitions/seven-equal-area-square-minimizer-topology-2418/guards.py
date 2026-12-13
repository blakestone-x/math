#!/usr/bin/env python3
"""Rational scalar estimates for the penalty, discarded masses and pressure cuts."""
from eight import BASE,D,N,A,T,PI
from upper import F,I,pi
from scalars import root
from math import comb

def main():
 if not __debug__:raise RuntimeError('Enable assertions')
 a=F(1,7);T0=F('3.2808')
 E=F('.002');tube=F('.00175');gate=F(1,700)
 d=F('.045');b=F('.097');h=F('.006')
 assert T0==F(T,D) and a==F(A,N)
 assert [v*N for v in (E,gate,d,h,d-h,a/2)]==[14,10,315,42,273,500]
 assert 0<gate<tube<E and 16*81*gate<pi.lo
 u=F(29,50)
 s=sum(F(comb(2*n,n),4**n*(2*n+1))*u**(2*n+1) for n in range(30))
 arcsin=I(s,s+u**61/(1-u*u))
 w=2*root(pi/2+arcsin+u*root(1-u*u))
 c=2*root(pi/4+arcsin+u*root(1-u*u)+u*u)
 assert 2*u*u<1 and c.hi<w.lo and w.hi<2*root(pi).lo
 assert ((1-u*root(2))*root(pi)).lo>(w-c).hi
 assert (root(2)*(1-a-E)).lo>1 and 1+u>(w*root(a+E)).hi
 assert 18-(w-c).hi/(2*root(a).lo)>5*w.hi
 D0=F('.2095')
 assert 2*T0+4*u<((4*c+3*w)*root(a)+w*D0).lo
 print('PASS: weight 29/50, D < .2095.')
 beta=F('2.17')
 assert 2*(root(2).lo-1)>beta*root(a+E).hi
 assert b*beta>D0 and b+E<a and 5*2*root(a-b-E).lo>1
 assert 0<h<d/2 and d<b and pi.hi*b<1
 for z in (d,b):
  low=root(a-z)-root(a)
  assert (low+root(2*z)).lo>D0
  assert (low+root(z-h)+root(h)).lo>D0
  assert (low+root(z)).lo>F('.1469')
 V=2*root(d-h)+root(a-h-E)
 assert ((2*root(pi)-w)*V).lo>w.hi*(D0-F('.1469'))
 assert 0<E+h<d-h<a/2 and pi.hi*2*a<1
 print('PASS: z < .097; for z >= .045, discard < .006 and at most two retained off-wall.')
 r1=root(pi*(a-E)).lo
 r2=root(pi*(2*a-E)).lo
 assert pi.hi*(2*a-E)<1<pi.lo*(3*a-E)
 coeff=F(1,3)/(root(2).lo*r1)+F(2,3)/r2+F(2,3)+F(1,2)+F(1,3)/r2+F(1,6)/r1
 assert pi.hi*coeff<F('8.894')<9
 print('PASS: pressure span < 8.894; absorption rate > 9 throughout gate.')

if __name__=='__main__':main()
