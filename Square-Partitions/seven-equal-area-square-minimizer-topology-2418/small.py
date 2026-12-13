#!/usr/bin/env python3
"""Seven cores with all admissible error transfers, coupled when there are six groups."""
from eight import BASE,N,A,D,T,rad,product,json,HERE,pi
from check import TYPES,path,key,cases,hull,special
from math import isqrt

Z=315;E=14;GATE=10
CORNERS=((0,0),(Z,0),(0,E),(Z,E))
CUT=((GATE,0),(0,GATE),(Z,0),(0,E),(Z,E))
FLOORS={3:(110,109),4:(165,162),5:(220,215)}

def score_skeleton(ms,z,e):
 x=z+e
 charge=rad(z)//7+9*e*D//N
 for m in ms:
  if m==2:charge+=rad(A-x)
  else:
   a,b=FLOORS[m]
   charge+=10000*(a*(Z+E-x)+b*x)//(Z+E)
 return charge

def scalar_cases():
 assert pi.hi*A*D**2<(rad(A)+1)**2*N
 assert 4*rad(A-Z-E)>3*rad(A)+3
 assert 2*rad(A)>=1100000 and 2*rad(A-Z-E)>=1090000
 scores=[]
 for z,e in CORNERS:
  scores.append(4*rad(A)+rad(A-z-e)+rad(z)//7+9*e*D//N)
  for ms in [(3,5),(4,4),(2,2,5),(2,3,4),(3,3,3)]:
   scores.append(score_skeleton(ms,z,e))
 assert min(scores)>=T
 print('PASS: coarse and uncoupled component endpoint bounds, minimum',min(scores))

def divisor(case):
 c,G,p=case
 return max(4,1+max(sum(i in edge for edge in G) for i in range(len(c)))) if len(p)==7 else 7

def guard(case,bodies):
 c,G,p=case
 n=len(p)
 assert len(bodies)==n and sum(p)==7 and sum(c)==4
 B=[hull(P) for P in bodies]
 for i,j in G:
  assert all((x-u)**2+(y-v)**2<=D**2 for x,y in B[i] for u,v in B[j])
 wall=[[] for _ in range(4)]; start=0
 for i,h in enumerate(c):
  for j in range(start,start+h+1):
   wall[j%4].extend((-y,x,y,-x)[j%4] for x,y in B[i])
  start+=h
 cost=sum(max(s) for s in wall)
 C=[sum(x*v-y*u for (x,y),(u,v) in zip(P,P[1:]+P[:1])) for P in B]
 assert min(C)>=0
 def bound(x):
  vals=[]
  for i,j in product(range(n),repeat=2):
   b=[A*v-x*(k==i)+x*(k==j) for k,v in enumerate(p)]
   val=sum(isqrt(2*u*v//N) for u,v in zip(C,b))-cost
   if n==6:
    assert p.count(2)==1
    val+=rad(A-x if p[i]==2 else A)
   vals.append(val)
  return min(vals)
 if n<=5:
  return min(bound(x)-10000*f for x,f in zip((0,Z+E),FLOORS[n]))
 div=divisor(case)
 return min(bound(z+e)+rad(z)//div+9*e*D//N-T for z,e in (CUT if special(case) else CORNERS))

def records(m,h):
 ls=cases(m,h)
 for i,case in enumerate(ls):
  if i%200==0:
   lines=path(m,h,i).read_text().splitlines()
   assert len(lines)==min(200,len(ls)-i)
  tag,body=json.loads(lines[i%200])
  assert tag==key(case)
  yield case,body

def main():
 if not __debug__:raise RuntimeError('Enable assertions')
 scalar_cases()
 updates=iter((HERE/'small.jsonl').read_text().splitlines())
 count=0;extra=0
 for m,h in TYPES:
  stats=[]
  for case,body in records(m,h):
   gap=guard(case,body)
   if gap<0:
    tag,new=json.loads(next(updates))
    assert tag==key(case)
    gap=guard(case,new);extra+=1
   assert gap>=0,(m,h,case,gap)
   stats.append(gap)
  print('groups',m,'interior',h,'orbits',len(stats),'least margin',min(stats))
  count+=len(stats)
 assert next(updates,None) is None
 print('PASS:',count,'orbits;',extra,'additional lists.')
if __name__=='__main__':main()
