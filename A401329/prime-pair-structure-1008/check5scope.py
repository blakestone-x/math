#!/usr/bin/env python3
from fractions import Fraction as F
from math import prod,isqrt,lcm,gcd
from array import array
from collections import Counter
import json
def nextp(n):
 n+=2
 while not (n>=2 and all(n%d for d in range(2,isqrt(n)+1))): n+=2
 return n
CUTOFF=1000000

def partition(word):
 stack=[[(3,False)]*len(word)];high=[];states=leaves=0;worst=F(0)
 while stack:
  box=stack.pop();states+=1;ints=[]
  for t,(p,f) in zip(word,box):
   a=F(3,2)-F(1,p) if t=='E' else F(1,2)+F(1,p)
   ints.append((a,a) if f else ((a,F(3,2)) if t=='E' else (F(1,2),a)))
  lo=prod(a for a,b in ints);hi=prod(b for a,b in ints)
  if hi<1:leaves+=1;continue
  if lo>1 and (F(3,2)**len(word)-1)/(lo-1)<=CUTOFF:
   worst=max(worst,(F(3,2)**len(word)-1)/(lo-1));leaves+=1;continue
  if sum(not f for p,f in box)<=1:
   high.append(box);leaves+=1;continue
  i=max((i for i,(p,f) in enumerate(box) if not f),key=lambda i:ints[i][1]-ints[i][0]);p=box[i][0]
  b=box[:];b[i]=(p,True);stack.append(b);b=box[:];b[i]=(nextp(p),False);stack.append(b)
 return high,{'word':word,'states':states,'leaves':leaves,'bound':str(worst),'high_boxes':len(high),'high_tails':dict(Counter(sum(not f for p,f in box) for box in high))}

def compose(word,box,tail_recip=F(0)):
 A,B=F(1),F(0)
 for t,(p,f) in zip(word,box):
  r=F(1,p) if f else tail_recip
  a,b=(F(3,2)-r,r) if t=='E' else (F(1,2)+r,F(1,2))
  A,B=a*A,a*B+b
 return A,B

def divisors(n):
 assert n>0
 out=[1];p=2
 while p*p<=n:
  e=0
  while n%p==0:n//=p;e+=1
  if e:out=[d*p**j for d in out for j in range(e+1)]
  p=3 if p==2 else p+2
 if n>1:out += [d*n for d in out]
 return out

def candidates(word,box,stats):
 tails=sum(not f for p,f in box);assert tails<=1
 A0,B0=compose(word,box)
 if tails==0:
  assert A0>1
  x=B0/(A0-1)
  return [int(x)] if x.denominator==1 and x>=2 else []
 A,B=compose(word,box,F(1));A1,B1=A-A0,B-B0
 vals=[B0,B1,A0-1,A1];den=lcm(*(v.denominator for v in vals));u,v,w,z=[int(v*den) for v in vals]
 g=gcd(gcd(abs(u),abs(v)),gcd(abs(w),abs(z)));u,v,w,z=[t//g for t in (u,v,w,z)]
 assert w!=0
 K=w*v-u*z;stats['max_abs_K']=max(stats['max_abs_K'],abs(K))
 if K==0:
  stats['constant_boxes']+=1;x=F(u,w)
  return [int(x)] if x.denominator==1 and x>=2 else []
 lower=next(p for p,f in box if not f);out=[]
 for d in divisors(abs(K)):
  for W in [d,-d]:
   stats['signed_divisors']+=1
   if (W-z)%w:continue
   q=(W-z)//w
   if q<lower:continue
   if (u*q+v)%W:continue
   x=(u*q+v)//W
   if x>=2:out.append(x)
 return out

def spf_trial(n):
 if n%2==0:return 2
 d=3
 while d*d<=n:
  if n%d==0:return d
  d+=2
 return n

def Tslow(n):return n+n//spf_trial(n)-(n+1)//spf_trial(n+1)
def box_cycle(x,word,box):
 z=[];a=x
 for t,(p,f) in zip(word,box):
  if a<2 or (a%2==0)!=(t=='E'):return None
  q=spf_trial(a+1 if t=='E' else a)
  if (f and q!=p) or (not f and q<p):return None
  z.append(a);a=Tslow(a)
 if a!=x or len(set(z))!=len(word):return None
 z=tuple(z);return min(z[i:]+z[:i] for i in range(len(z)))

if __name__=='__main__':
 words=['EEEEO','EEOOO','EOEOO','EOOOO']
 cycles=set();stats={'signed_divisors':0,'max_abs_K':0,'constant_boxes':0,'candidate_instances':0,'large_candidate_instances':0}
 for w in words:
  high,row=partition(w)
  for box in high:
   for x in candidates(w,box,stats):
    stats['candidate_instances']+=1
    if x>CUTOFF:stats['large_candidate_instances']+=1
    z=box_cycle(x,w,box)
    if z:cycles.add(z)
  print(json.dumps(row),flush=True)
 print('ARITHMETIC',stats,'ALGEBRAIC_CYCLES',sorted(cycles),flush=True)
 N=(81*CUTOFF)//16+2;spf=array('I',[0])*(N+1)
 for p in range(2,N+1):
  if not spf[p]:
   spf[p]=p
   if p<=isqrt(N):
    for j in range(p*p,N+1,p):
     if not spf[j]:spf[j]=p
 def T(n):return n+n//spf[n]-(n+1)//spf[n+1]
 allcycles=set()
 for a in range(4,CUTOFF+1,2):
  z=[a]
  for j in range(4):z.append(T(z[-1]))
  if T(z[-1])==a and len(set(z))==5:
   z=tuple(z);z=min(z[i:]+z[:i] for i in range(5));allcycles.add(z)
   if sum(v%2==0 for v in z)!=3:cycles.add(z)
 print('BOUNDED_ALL_PERIOD5',sorted(allcycles),flush=True)
 print('NON_THREE_EVEN_PERIOD5',sorted(cycles),flush=True)
 assert not cycles
 print('PASS: every exact period-five cycle has exactly three even states and two odd states; full period-five classification remains open')
