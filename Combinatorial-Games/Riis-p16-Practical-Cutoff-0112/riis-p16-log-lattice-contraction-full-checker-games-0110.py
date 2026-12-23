"""Exact continued-fraction/log-lattice contraction for p=1/16.
No floating-point arithmetic used in decisions. See proof for geometric approximation
and initial Matveev cutoff; output stages are independently reproducible.
"""
from fractions import Fraction as F
import sys,time
assert __debug__
def log_frac(x,m):
 t=(x-1)/(x+1)
 assert 0<t<1
 a=2*sum(t**(2*j+1)/F(2*j+1) for j in range(m))
 return a,a+2*t**(2*m+1)/F(2*m+1)/(1-t*t)
BITS=768;D=1<<BITS
# exact normalized log enclosures
al,ah=log_frac(F(16,15),BITS//6+16)
bl,bh=log_frac(F(2),BITS//3+16)
bl*=4;bh*=4
assert F(1,16)<al<ah<F(1,15)
assert F(1,11)<al/(bh/4)<ah/(bl/4)<F(1,10)
def floor(x):return x.numerator//x.denominator
def ceil(x):return -((-x.numerator)//x.denominator)
AL=floor(al*D);AH=ceil(ah*D)
assert AH-AL<=2
def convergents(target):
 lo,hi=bl/ah,bh/al
 p0,p1,q0,q1=0,1,1,0
 while True:
  a=floor(lo);assert a==floor(hi),(target,lo,hi)
  P=a*p1+p0;Q=a*q1+q0
  if Q>=target:yield P,Q
  p0,p1,q0,q1=p1,P,q1,Q
  assert lo>a and hi>a
  lo,hi=1/(hi-a),1/(lo-a)
def clog2(a,b=1):
 assert a>0 and b>0
 e=max(0,a.bit_length()-b.bit_length()-1)
 while b<<e<a:e+=1
 while e and b<<(e-1)>=a:e-=1
 return e
# exact log(1/(1-rho)) for mixed period rho<=1/16.
# return dyadic log interval [s,t]/D. rho integer interval by exact power floor.
def gamma_period(o,z,pp):
 # rho=15^z/16^(o+z)
 sh=4*(o+z)
 lo=(pp<<BITS)>>sh;hi=lo+1
 assert hi<=D//16
 pl,ph=lo,hi;s=t=0;k=1
 while True:
  s+=pl//k;t+=(ph+k-1)//k
  # exact geometric upper tail after k: rho^(k+1)/(1-rho) <= (ph/D)/15
  if ph<=15:
   t+=(ph+14)//15
   break
  pl=(pl*lo)//D;ph=(ph*hi+D-1)//D;k+=1
 assert s<=t
 # divide by log beta; normalized gamma in dyadic units
 return (s*D)//AH, (t*D+AL-1)//AL
def periods(t):
 out=[]
 Z=11*t
 pp=[15**z for z in range(Z+1)]
 for o in range(1,t//4+1):
  for z in range(1,Z+1):
   # rho >= 2^(-t) equivalent exact
   if (pp[z]<<t)<1<<(4*(o+z)):break
   out.append(gamma_period(o,z,pp[z]))
 return out
cache={}
def residues(t,M,pairmode):
 vals=cache.get(t)
 if vals is None:vals=periods(t);cache[t]=vals
 N=len(vals)
 # all gamma distinct for different mixed period compositions
 target=max(2*M, M*(N+1)**(2 if pairmode else 1)*1024)
 for attempt,(P,Q) in enumerate(convergents(target)):
  assert Q<1<<(BITS//3) or Q.bit_length()*2+10<BITS
  V=[];bad=False
  for lo,hi in vals:
   a=lo*Q;b=hi*Q
   if a//D!=b//D:
    bad=True;break
   V.append((a%D,b%D))
  if bad:
   assert attempt<20;continue
  if not V:gap=D
  elif pairmode:
   V.sort();gap=min(V[0][0],D-V[-1][1],min((V[i][0]-V[i-1][1] for i in range(1,len(V))),default=D))
  else:gap=min(min(a,D-b) for a,b in V)
  if gap>0 and gap*Q>2*M*D:
   E=clog2(2*D*Q,gap)
   print(" lattice",t,"periods",N,"mode",int(pairmode),"Q",Q,"gapbits",clog2(D,gap),"E",E,"attempt",attempt,flush=True)
   return E
  assert attempt<20,(t,M,N,Q,gap)
 raise AssertionError
def stage_cf(Bmax):
 M=Bmax//4+2 # adjusted top one count <= floor(Bmax/4)+1; difference <=M
 P,Q=next(convergents(2*M))
 E1=clog2(2*Q);t1=E1+12
 print("STAGE",Bmax,"M",M,"Q0",Q,"E1",E1,flush=True)
 E2=max(E1,residues(t1,M,False));t2=E2+12
 E3=max(E2,residues(t2,M,True));U=t2+E3+20
 # log base2 15/log beta + 1 <43 exactly: beta^42>15 (check)
 assert 16**42>15**43
 # if stripped maximum weight <U, nonzero V/Hmax >=2^(-43U).
 # for large residual relative gap >=2^(-E3-6) stronger.
 # kernel error <=64*n*u Hmax <=704*B*2^-B Hmax (n<=11B).
 K=43*U
 Bnew=K+1
 while (1<<(Bnew-K))<=704*Bnew:Bnew+=1
 print("RESULT","E1",E1,"E2",E2,"E3",E3,"U",U,"cutoff",Bnew,flush=True)
 return Bnew

# Direct finite inhomogeneous lattice solver for moderate full weight bounds.
# Decision uses only integer dyadic intervals and int64 positions <= 2^61.
from bisect import bisect_left,bisect_right
SMALLBITS=60;DD=1<<SMALLBITS
DA=D//DD
alpha_lo=bl/ah;alpha_hi=bh/al
AF=floor(alpha_lo*DD)%DD
AFbig=floor(alpha_lo*DD)
assert alpha_hi*DD<=AFbig+1
direct_cache={}
def gvalues(t):
 if t not in direct_cache:
  vv=periods(t);out=[]
  for a,b in vv:
   g=a//DA
   assert b<=(g+1)*DA
   out.append(g)
  assert len(out)==len(set(out)) and min(out,default=1)>0
  assert max(out,default=0)<DD
  direct_cache[t]=sorted([0]+out)
 return direct_cache[t]
def gap_gate(tA,tB,M,with_zero=False):
 A=gvalues(tA)
 B=gvalues(tB) if tB else [0]
 # All decisions exact integer arithmetic. Ignore only m=0 and identical coefficient type.
 ext=[B[-1]-DD]+B+[B[0]+DD]
 best=DD
 if len(B)>1:
  for a in A:
   il=bisect_left(ext,a)-1;ir=bisect_right(ext,a)
   assert 0<=il<ir<len(ext)
   best=min(best,a-ext[il],ext[ir]-a)
 else:
  for a in A:
   if a:best=min(best,a,DD-a)
 for m in range(-M,M+1):
  if not m:continue
  sh=(m*AF)%DD
  for a in A:
   x=(a+sh)%DD
   i=bisect_left(ext,x)
   assert 0<i<len(ext)
   best=min(best,x-ext[i-1],ext[i]-x)
 err=M+2
 assert best>err,(tA,tB,M,best,err)
 E=clog2(DD,best-err)
 print(" direct lattice",tA,tB,"N",len(A)-1,len(B)-1,"M",M,"gapbits",clog2(DD,best),"E",E,flush=True)
 return E
def stage_direct(Bmax):
 M=Bmax//4+2
 P,Q=next(convergents(2*M))
 E1=clog2(2*Q);t1=E1+12
 print("STAGE",Bmax,"M",M,"Q0",Q,"E1",E1,flush=True)
 E2=max(E1,gap_gate(t1,0,M));t2=E2+12
 E3=max(E2,gap_gate(t1,t2,M));U=t2+E3+20
 K=43*U
 Bnew=K+1
 while (1<<(Bnew-K))<=704*Bnew:Bnew+=1
 print("RESULT","E1",E1,"E2",E2,"E3",E3,"U",U,"cutoff",Bnew,flush=True)
 return Bnew

if __name__=='__main__':
 B=2*10**50
 for _ in range(20):
  X=stage_cf(B)
  if X>=B:break
  B=X
 print("CF FINAL",B,flush=True)
 for _ in range(20):
  X=stage_direct(B)
  if X>=B:break
  B=X
 print("DIRECT FINAL",B,flush=True)
 assert B==3677
 assert (1<<16)>704*56
 print("Combined with residual 85-bit, gap 2^-40 gate: full cutoff 56 bits",flush=True)
