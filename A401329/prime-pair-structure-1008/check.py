#!/usr/bin/env python3
"""Exact arithmetic verifier; Python standard library only."""
from fractions import Fraction
from functools import lru_cache
from math import isqrt,prod
from collections import Counter
import csv,json
@lru_cache(None)
def prime(n):
 if n<2:return False
 if n%2==0:return n==2
 return all(n%d for d in range(3,isqrt(n)+1,2))
@lru_cache(None)
def prevprime(n):
 if n<3:return 2  # harmless relaxation when no odd prime is possible
 n=n if n%2 else n-1
 while not prime(n):n-=2
 return n

def strict_nextprime(x):
 n=max(3,x.numerator//x.denominator+1)
 if n%2==0:n+=1
 while not prime(n):n+=2
 assert n>x and all(not prime(k) for k in range(x.numerator//x.denominator+1,n))
 return n

def cap_test(m,r,s):
 # The j-th even state, counting from the minimum, is <=(3/2)^j*m.
 qs=[prevprime(isqrt((3**j*m)//(2**j)+1)) for j in range(3)]
 numerator=prod(3*q-2 for q in qs)*(r+2)*(s+2)
 denominator=32*r*s*prod(qs)
 return numerator>denominator,qs,numerator-denominator

def composite_lower(r,s):
 hi=4
 while not cap_test(hi,r,s)[0]:hi*=2
 lo=2
 while hi-lo>1:
  mid=(hi+lo)//2
  if cap_test(mid,r,s)[0]:hi=mid
  else:lo=mid
 m=hi+(hi%2)
 assert not cap_test(m-2,r,s)[0] and cap_test(m,r,s)[0]
 return m

def main():
 assert Fraction(27,8)*Fraction(25,46)**2==Fraction(16875,16928)<1
 rows=[]
 for r in [11,13,17,19]:
  for s in range(r,702):
   if not prime(s):continue
   delta=27*(r+2)*(s+2)-32*r*s
   if delta<=0:continue
   threshold=Fraction(18*(r+2)*(s+2),delta)
   p=strict_nextprime(threshold);m=composite_lower(r,s)
   rows.append({'r':r,'s':s,'delta':delta,'selector_threshold':str(threshold),'min_even_selector':p,'all_even_inputs_composite_minimum':m})
 assert len(rows)==145
 assert Counter(row['r'] for row in rows)=={11:122,13:16,17:5,19:2}
 assert [(r,max(row['s'] for row in rows if row['r']==r)) for r in [11,13,17,19]]==[(11,701),(13,73),(17,31),(19,23)]
 for r,s,m,p in [(11,701,166864897080,164503),(11,691,1340357280,14747),(13,73,51661872,2897),(17,31,189516,179),(19,23,16128,53)]:
  row=next(row for row in rows if (row['r'],row['s'])==(r,s))
  assert row['all_even_inputs_composite_minimum']==m and row['min_even_selector']==p
  # Print the fully computed selector threshold, without relying on an expected value.
  print(json.dumps(row,sort_keys=True),'CAPS',cap_test(m,r,s)[1],'GAP_PREVIOUS',cap_test(m-2,r,s)[2],'GAP_AT_BOUND',cap_test(m,r,s)[2])
 with open('finite-pairs.csv','w',newline='') as f:
  w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
 print('FINITE_PAIRS',len(rows),'COUNTS',dict(Counter(row['r'] for row in rows)))
 print('PASS: exact prime-pair classification and 145 monotone necessary height bounds; no existence or period5 uniqueness claim')
if __name__=='__main__':main()
