#!/usr/bin/env python3
"""Scalar guards auxiliary to the seven-area square proof."""
from upper import I,F,pi,z3,sqrt_bound
from check import LIMITS,D
from itertools import combinations_with_replacement

def root(t):
 if not isinstance(t,I):t=I(t)
 return I(sqrt_bound(t.lo).lo,sqrt_bound(t.hi).hi)

def main():
 if not __debug__:raise RuntimeError('Do not disable assertions')
 a=F(1,7);d=F(7,125)
 B=F('3.18');T=F('3.2808');E=F(1,100000)
 c=2*root(5*pi/12+z3/4+F(1,4))
 w=2*root(2*pi/3+z3/4)
 assert c.hi<w.lo and w.hi<2*root(pi).lo
 assert (w*root(a+E)).hi<F(3,2)
 assert (root(2)*(1-a-E)).lo>1
 assert ((1-root(F(1,2)))*root(pi)).lo>(w-c).hi
 assert 0<E<d<(a-E)/2 and (pi*d).hi<1
 h=root(a-E-(d-E))+root(d-E)-root(a-E)
 assert (7*w*root(a-E)-4*(w-c)*root(a+E)+w*h).lo>2*B+2
 print('PASS: weighted corner bound and satellite cutoff.')
 p=root(a*pi);q=root((a-d)*pi);saving=root(pi*d)/6
 assert root(pi*E).hi/6<F('.001')
 B+=F('.001')
 assert 10*p.lo>2*T
 assert (7*p+3*q+2*saving).lo>2*B
 assert 2*p.lo>F(LIMITS[3][0],D) and 2*q.lo>F(LIMITS[3][1],D)
 print('PASS: coarse component count and three-group interior bound.')
 def charge(m,e):
  if m==2:return [p,q][e].lo
  return F(LIMITS[m][e],D)
 assert F(LIMITS[7][1],D)+saving.lo>B
 assert F(3273500,D)>B
 for count in (2,3):
  for ms in combinations_with_replacement(range(2,7),count):
   if sum(ms)!=6+count:continue
   v=sum(charge(m,0) for m in ms)
   u=sum(charge(m,1) for m in ms)+saving.lo
   assert v>T and u>B
   print('components',ms,'nominal and repaired floors in millionths',int(D*v),int(D*u))
 print('PASS: all length thresholds.')

if __name__=='__main__':main()
