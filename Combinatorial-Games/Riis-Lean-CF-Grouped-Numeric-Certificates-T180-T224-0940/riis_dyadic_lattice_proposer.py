#!/usr/bin/env python3
"""Untrusted exact integer interval proposer matching the prospective Lean
one-pass dyadic accumulation. No checker result upgrades formal proof status.
"""
from fractions import Fraction as F
from functools import lru_cache
from bisect import bisect_left,bisect_right
import sys
BITS=768;D=1<<BITS

def ceil(n,d):return (n+d-1)//d

def series(D,plo,phi,rlo,rhi,a,b,r):
 slo=shi=0
 for n in range(r):
  k=a*n+b
  slo+=plo//k;shi+=ceil(phi,k)
  plo=plo*rlo//D;phi=ceil(phi*rhi,D)
 return plo,phi,slo,shi

def atanh_interval(num,den,r):
 plo,phi,slo,shi=series(D,D*num//den,ceil(D*num,den),D*num*num//(den*den),ceil(D*num*num,den*den),2,1,r)
 return 2*slo,2*shi+4*phi

AL,AH=atanh_interval(1,31,90)
BL,BH=atanh_interval(1,3,272)
assert AL>0 and AH< D//15+10
assert F(1,16)<=F(AL,D)<=F(AH,D)<F(1,15)
print('LOG INTERVAL WIDTHS',AH-AL,BH-BL,flush=True)
alpha_lo=F(4*BL,AH);alpha_hi=F(4*BH,AL)

def gamma_interval(z,o):
 num=15**z;den=16**(z+o)
 lo=D*num//den;hi=ceil(D*num,den)
 r=BITS//(4*o+z//11)+2
 pLo,pHi,sLo,sHi=series(D,lo,hi,lo,hi,1,1,r)
 t=sHi+ceil(16*pHi,15)
 return sLo*D//AH,ceil(t*D,AL)

@lru_cache(None)
def periods(t):
 out=[]
 for o in range(1,t//4+1):
  for z in range(1,11*t+1):
   if 16**(z+o)>2**t*15**z:break
   out.append((z,o,*gamma_interval(z,o)))
 return out

def convergents(target):
 lo,hi=alpha_lo,alpha_hi
 p0,p1,q0,q1=0,1,1,0
 while True:
  a=lo.numerator//lo.denominator;assert a==hi.numerator//hi.denominator
  P=a*p1+p0;Q=a*q1+q0
  if Q>=target:yield P,Q
  p0,p1,q0,q1=p1,P,q1,Q
  assert lo>a and hi>a
  lo,hi=1/(hi-a),1/(lo-a)

def clog2(a,b=1):
 e=max(0,a.bit_length()-b.bit_length()-1)
 while b<<e<a:e+=1
 while e and b<<(e-1)>=a:e-=1
 return e

def exact_approx(P,Q):
 # Direct verification: no theorem about CF algorithm needed in eventual Lean.
 assert abs(alpha_lo-F(P,Q))<=F(1,Q*Q) and abs(alpha_hi-F(P,Q))<=F(1,Q*Q)
 from math import gcd
 assert gcd(P,Q)==1

def residues(t,M,pairmode):
 V0=periods(t);N=len(V0)
 target=max(2*M,M*(N+1)**(2 if pairmode else 1)*1024)
 for attempt,(P,Q) in enumerate(convergents(target)):
  exact_approx(P,Q)
  V=[]
  for z,o,a,b in V0:
   a*=Q;b*=Q
   if a//D!=b//D:break
   V.append((a%D,b%D))
  if len(V)!=N:continue
  if not V:gap=D
  elif pairmode:
   V.sort();gap=min(V[0][0],D-V[-1][1],min((V[i][0]-V[i-1][1] for i in range(1,N)),default=D))
  else:gap=min(min(a,D-b) for a,b in V)
  if gap>0 and gap*Q>2*M*D:
   E=clog2(2*D*Q,gap)
   print(' CF RESIDUE',t,N,int(pairmode),'Q',Q,'E',E,'ATTEMPT',attempt,flush=True)
   return E
  assert attempt<20
 raise AssertionError

def stage_cf(B):
 M=B//4+2;P,Q=next(convergents(2*M));exact_approx(P,Q)
 E1=clog2(2*Q);E2=max(E1,residues(E1+12,M,False));E3=max(E2,residues(E2+12,M,True))
 print('CF STAGE',B,E1,E2,E3,'U',E2+E3+32,flush=True)
 return E1,E2,E3

DD=1<<60;DA=D//DD
AFbig=(alpha_lo*DD).numerator//(alpha_lo*DD).denominator;AF=AFbig%DD
assert alpha_hi*DD<=AFbig+1
@lru_cache(None)
def gvalues(t):
 V=[]
 for z,o,a,b in periods(t):
  g=a//DA;assert b<=(g+1)*DA;V.append(g)
 assert len(V)==len(set(V)) and min(V,default=1)>0 and max(V,default=0)<DD
 return sorted([0]+V)

def gap_gate(tA,tB,M):
 A=gvalues(tA);B=gvalues(tB) if tB else [0]
 ext=[B[-1]-DD]+B+[B[0]+DD];best=DD
 if len(B)>1:
  for a in A:
   il=bisect_left(ext,a)-1;ir=bisect_right(ext,a)
   best=min(best,a-ext[il],ext[ir]-a)
 else:
  for a in A:
   if a:best=min(best,a,DD-a)
 for m in range(-M,M+1):
  if not m:continue
  sh=(m*AF)%DD
  for a in A:
   x=(a+sh)%DD;i=bisect_left(ext,x)
   best=min(best,x-ext[i-1],ext[i]-x)
 assert best>M+2
 E=clog2(DD,best-M-2)
 print(' DIRECT GATE',tA,tB,len(A)-1,len(B)-1,M,E,flush=True)
 return E

def stage_direct(B):
 M=B//4+2;P,Q=next(convergents(2*M));exact_approx(P,Q)
 E1=clog2(2*Q);E2=max(E1,gap_gate(E1+12,0,M));E3=max(E2,gap_gate(E1+12,E2+12,M))
 print('DIRECT STAGE',B,E1,E2,E3,'U',E2+E3+32,flush=True)
 return E1,E2,E3

if __name__=='__main__':
 assert stage_cf(2*10**50)==(168,212,241)
 assert stage_cf(20879)==(16,45,72)
 assert stage_direct(6430)==(14,23,32)
 assert stage_direct(3763)==(13,21,32)
 assert stage_direct(3677)==(13,21,32)
 print('Exact outward-angle stage reproduction passed; prospective Lean inputs only.',flush=True)
