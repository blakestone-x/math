#!/usr/bin/env python3
"""Exact finite replay. Python3 standard library; no data/network dependencies."""
def D(k,j):return ((4*j+12)*16**k+j-12)//5
def U(k,j):return ((16*j+48)*16**k-j-8)//5
def greedy(N):
 a=[];bad=set();v=1
 while len(a)<N:
  if v not in bad:
   a.append(v)
   if len(a)>=4:bad.add(sum(a[-4:]))
  v+=1
 return a
N=200000
a=greedy(N)
source=[1,2,3,4,5,6,7,8,9,11,12,13,15,16,17,19,20,21,23,24,25,27,28,29,31,32,33,34,36,37,38,39,41,42,43,44,46,47,48,49,50,52,53,54,55,57,58,59,60,62,63,64,65,66,68,69,70,71,73,74,75,76,78,79,80,81,82,84,85,86,87,89,90,91,92,94,95,96,97,98]
assert a[:80]==source
slow=[]
for i in range(700):
 v=slow[-1]+1 if slow else 1
 while any(v==sum(slow[k:k+4]) for k in range(len(slow)-3)):v+=1
 slow.append(v)
assert slow==a[:700]
print('PASS canonical80 and independent literal prefix700')
b=[sum(a[i:i+4]) for i in range(N-3)]
c=[v-5*i for i,v in enumerate(b)]
events={};k=0
while D(k,0)<len(c):
 for j in range(5):
  for pos,sgn in ((D(k,j),-1),(U(k,j),1)):
   assert pos not in events
   events[pos]=sgn
 k+=1
z=10
for i in range(len(c)):
 assert c[i]==z
 z+=events.get(i,0)
print('PASS exact offset and event classification',len(c))
for i in range(N):
 rhs=i+1+i//4
 assert a[i]<=rhs
 if i>=4:
  j,r=divmod(i,4)
  assert (a[i]==rhs)==(c[j-1]<=5+r)
print('PASS equality criterion and bound',N)
runs=[];start=None
for n,v in enumerate(a,1):
 equal=v==(5*n-1)//4
 if equal and start is None:start=n
 if not equal and start is not None:
  if n-start>=4:runs.append((start,n-1,n-start))
  start=None
expected=[(1,4,4)]
k=0
while (192*16**k+8)//5<N:
 s=(112*16**k-2)//5;e=(192*16**k+8)//5
 expected.append((s,e,e-s+1));k+=1
assert runs==expected
for run in runs:print('LONG RUN',*run)
for n in (617,9833,157289):
 assert a[n-1]!=(5*n-1)//4
 print('SOURCE ENDPOINT FAILURE',n,'actual',a[n-1],'comparison',(5*n-1)//4)
for k in range(100):
 for j in range(5):
  assert ((4*j+12)*16**k+j-12)%5==0
  assert ((16*j+48)*16**k-j-8)%5==0
  assert 4*D(k,j)+8-j==U(k,j)
  assert 4*U(k,j)+4+j==D(k+1,j)
 assert U(k,0)-D(k,4)==4*16**k
 assert D(k+1,0)-U(k,4)==16*16**k
print('PASS exact event identities and separation through k99')
print('ALL CHECKS PASSED')
