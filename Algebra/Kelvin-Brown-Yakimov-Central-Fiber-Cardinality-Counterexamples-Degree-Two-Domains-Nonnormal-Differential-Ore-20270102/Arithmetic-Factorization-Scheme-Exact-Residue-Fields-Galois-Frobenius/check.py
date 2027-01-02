"""Exact finite diagnostics for coefficient extraction and monogenic local length.
The general theorems are proved in paper.tex; this is not a proof.
"""
import math,itertools,json
def vp(a,p):
 v=0
 while a%p==0:
  a//=p;v+=1
 return v
def compositions(n,k):
 if k==1:
  yield (n,);return
 for cuts in itertools.combinations(range(1,n),k-1):
  ends=(0,)+cuts+(n,)
  yield tuple(ends[i+1]-ends[i] for i in range(k))
binomial_cases=0
for p in (2,3,5,7):
 for b in range(1,129):
  r=vp(b,p);q=p**r
  assert all(math.comb(b,i)%p==0 for i in range(1,q))
  assert math.comb(b,q)%p==(b//q)%p!=0
  binomial_cases+=1
length_cases=0
for p in (2,3,5,7):
 for h in range(1,8):
  n=p**h
  if n>64:break
  for k in range(1,min(4,n)+1):
   for ns in compositions(n,k):
    d=min(vp(a,p) for a in ns);degree=p**(h-d)
    L=math.factorial(n)//math.prod(math.factorial(a) for a in ns)
    assert L%degree==0
    if k==2 and ns[0]==1: assert L//degree==1
    length_cases+=1
print(json.dumps({"binomial_lowest_coefficient_cases":binomial_cases,
                  "pure_monic_ordered_local_length_cases":length_cases,
                  "status":"PASS"},sort_keys=True))
