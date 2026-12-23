#!/usr/bin/env python3
"""Exact integer regression for the uniform theorem; the manuscript has an unbounded analytic proof."""
def value(a,k,n):
 B=2*k*a
 q,r=divmod(n,B)
 b,r=divmod(r,2*a)
 e,j=divmod(r,a)
 m=a-q
 if q<a and q>=2 and q%2==0 and b==0 and e==0 and j==q-1:return 2
 if q<a and j>=q:return e+2*(q%2)
 return n%2
def mex(v):
 x=0
 while v>>x&1:x+=1
 return x
def actual(S,N):
 g=bytearray()
 for n in range(N):
  v=0
  for s in S:
   if s>n:break
   v|=1<<g[n-s]
  g.append(mex(v))
 return g
def bitmasks(g):
 L=(len(g)+7)//8
 out=[bytearray(L) for _ in range(max(g)+1)]
 for n,v in enumerate(g):out[v][n//8]|=1<<(n%8)
 return [int.from_bytes(o,"little") for o in out]
cases=entries=expchecks=equiv=0
for a in range(3,62,2):
 for k in range(1,21):
  B=2*k*a;A=B+1;M=B+a;n0=(a-1)*(B+1)
  S=[a,A,M];N=n0+M+4
  g=actual(S,N)
  assert all(x==value(a,k,n) for n,x in enumerate(g)),(a,k)
  assert g[n0-1]==2 and all(g[n]==n%2 for n in range(n0,N))
  # Tail recurrence is certified by N >= n0+M.
  bits=bitmasks(g)
  E=[s for s in range(1,M+1) if not any((v>>s)&v for v in bits)]
  expect=sorted({(2*j+1)*a for j in range(k+1)}|{A})
  assert E==expect,(a,k,E,expect)
  # Largest-move and mandatory-option witnesses.
  n=n0-1
  assert g[n-M]==1 and g[n-A]==0
  assert {s for s in E if s<=n and g[n-s]==1}=={M}
  assert {s for s in E if s<=B+1 and g[B+1-s]==0}=={A}
  assert {s for s in E if s<=a}=={a}
  assert g[n-M]==1 and (n-M)%2==0
  if a<=11 and k<=8:
   extra=sorted(set(E)-set(S))
   for mask in range(1<<len(extra)):
    T=sorted(set(S)|{x for j,x in enumerate(extra) if mask>>j&1})
    assert actual(T,N)==g
    equiv+=1
  cases+=1;entries+=N;expchecks+=M
print("parameters",cases,"exact nim entries",entries,"expansion candidates",expchecks,"equivalent rulesets independently replayed",equiv)
print("HO REFLECTED PLUS TWO-PARAMETER EXPANSION REGRESSION PASS")

