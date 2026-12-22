from functools import lru_cache
from array import array
import numpy as np
import sys,time
from fractions import Fraction
L=int(sys.argv[1]); assert L>=12; M=1<<(L-1); MASK=M-1; P=3**(L-1)
comp=lambda w:min(w,w^MASK)
pals=[]
for w in range(2*M):
 st=f'{w:0{L}b}'
 pals.append(tuple(i-1 for i in range(1,L+1) if st[-i:]==st[-i:][::-1]))
@lru_cache(None)
def delta_cum(d):
 cs=[0];x=0
 for i in range(L-1):
  x+=d%3-1;d//=3;cs.append(x)
 return tuple(cs)
@lru_cache(None)
def dtran(d,ps):
 cs=delta_cum(d); v=1-max(cs[i] for i in ps)
 assert -1<=v<=1
 return ((3*d+v+1)%P,v)
states=[]; ids={}; e0=array('I'); e1=array('I'); rewards=array('b')
def push(z):
 if z not in ids: ids[z]=len(states);states.append(z)
 return ids[z]
for w in range(M//2):
 st=f'{w:0{L-1}b}';D=[0]
 for i in range(1,L):
  D.append(1+min(D[j] for j in range(i) if st[j:i]==st[j:i][::-1]))
 d=0
 for i in range(1,L): d=3*d+1+D[i]-D[i-1]
 push(d*M+w)
start=time.time(); c=0
for z in states:
 d,w=divmod(z,M)
 ww=2*w; nd,v=dtran(d,pals[ww]); e0.append(push(nd*M+comp(ww&MASK))); rew=v
 ww+=1; nd,v=dtran(d,pals[ww]); e1.append(push(nd*M+comp(ww&MASK))); rew+=v
 rewards.append(rew);c+=1
 if c%1000000==0: print('BFS',c,len(states),time.time()-start,flush=True)
print('BFS DONE',len(states),time.time()-start,flush=True)
assert len(states)==len(e0)==len(e1)==len(rewards)
ids.clear();states.clear();delta_cum.cache_clear();dtran.cache_clear()
A=np.frombuffer(e0,dtype=np.uint32); B=np.frombuffer(e1,dtype=np.uint32)
r=np.frombuffer(rewards,dtype=np.int8).astype(np.int64)*(1<<39)
for t in range(1,76):
 r=(r[A]+r[B])//2
 if t in (25,50,75):print('bounds',t,int(r.min()),int(r.max())+t,float(r.min())/(1<<40),(float(r.max())+t)/(1<<40),flush=True)

# Maximal-center correction bound, capped prefix PL exact up to k=12
S=Fraction(0)
for k in range(1,13):
 s=0
 for a in range(1<<k):
  w=f'{a:0{k}b}';D=[0]
  for i in range(1,k+1):
   D.append(1+min(D[j] for j in range(i) if w[j:i]==w[j:i][::-1]))
  s+=max(D)
 S+=Fraction(s,1<<(2*k))
S+=Fraction(14,4096)
cb=(Fraction(1,2**((L-1)//2))+Fraction(1,2**(L//2)))*S
lb=Fraction(int(r.min()),1<<40)-cb
ub=Fraction(int(r.max())+75,1<<40)
print('rigorous bounds',str(lb),str(ub),float(lb),float(ub))
if L==15:
 assert len(e0)==12895687
 assert int(r.min())==172263463495 and int(r.max())+75==172265059639
 assert lb>Fraction(135634,1000000) and ub<Fraction(156675,1000000)
else:
 assert lb<=ub

