#!/usr/bin/env python3
"""Exact verification of graph-dependent polygon certificates."""
from graphs import cases, graphs
from pathlib import Path
from math import isqrt
import json

D=10**6
# Floors for this component, first at nominal volumes then at mass error 7/125.
LIMITS={3:(1100000,1040000),4:(1650000,1560000),5:(2200000,2130000),
        6:(2620000,2590000),7:(3280800,3120000)}
TYPES=((3,0),(4,0),(4,1),(5,0),(5,1),(6,0),(6,1),(7,0),(7,1),(7,2))
def special(case):
 c,G,p=case
 return c==(0,1,1,0,1,1) and len(p)==7 and all((i,6) in G for i in range(6))

def thresholds(case):
 a,b=LIMITS[len(case[2])]
 return (3273500 if special(case) else a),b

def cross(p,q,r):
 return (q[0]-p[0])*(r[1]-p[1])-(q[1]-p[1])*(r[0]-p[0])

def hull(points):
 s=sorted(set(map(tuple,points)))
 assert s and all(len(p)==2 and all(type(x) is int for x in p) for p in s)
 if len(s)==1:return s
 def chain(seq):
  a=[]
  for v in seq:
   while len(a)>=2 and cross(a[-2],a[-1],v)<=0:a.pop()
   a.append(v)
  return a
 return chain(s)[:-1]+chain(reversed(s))[:-1]

def evaluate(case,bodies):
 c,G,p=case
 n=len(p)
 assert len(bodies)==n and sum(p)==7 and sum(c)==4
 B=[hull(P) for P in bodies]
 for i,j in G:
  for x,y in B[i]:
   for u,v in B[j]:
    assert (x-u)**2+(y-v)**2<=D**2
 wall=[[] for _ in range(4)]; start=0
 for i,h in enumerate(c):
  for t in range(start,start+h+1):
   j=t%4
   wall[j].extend((-y,x,y,-x)[j] for x,y in B[i])
  start+=h
 charge=sum(max(s) for s in wall)
 R=[sum(x*v-y*u for (x,y),(u,v) in zip(P,P[1:]+P[:1])) for P in B]
 assert min(R)>=0
 # p_i/7 = 125 p_i /875; 7/125 = 49/875.
 def value(i,j):
  return sum(isqrt((2*r*(125*a+49*(k==i)-49*(k==j)))//875)
             for k,(r,a) in enumerate(zip(R,p)))-charge
 return value(0,0),min(value(i,j) for i in range(n) for j in range(n))

def key(case):
 c,G,p=case
 return ''.join(map(str,c))+':'+''.join(str(i)+str(j) for i,j in G)+':'+''.join(map(str,p))

def path(m,h,i):
 return Path(__file__).with_name('cert-%d-%d-%02d.jsonl'%(m,h,i//200))

def main():
 if not __debug__:raise RuntimeError('Do not disable assertions')
 count=0; pairs=0; wheel=[]
 for m,h in TYPES:
  ls=cases(m,h)
  scores=[]
  for start in range(0,len(ls),200):
   block=ls[start:start+200]
   data=path(m,h,start).read_text().splitlines()
   assert len(data)==len(block)
   for case,row in zip(block,data):
    k,bodies=json.loads(row)
    assert k==key(case)
    a,b=evaluate(case,bodies)
    l,u=thresholds(case)
    assert a>=l and b>=u,(k,a,b)
    if special(case):wheel.append(a)
    else:scores.append((a,b))
    count+=1; pairs+=m*m
  print('groups',m,'interior',h,'triangulations',len(graphs(m-h,h)),
        'orbits',len(ls),'minima excluding special',min(a for a,b in scores),min(b for a,b in scores))
 assert len(wheel)==1
 print('special wheel nominal lower bound in millionths',wheel[0])
 print('PASS: graph orbits',count,'directed mass tests',pairs)

if __name__=='__main__':main()
