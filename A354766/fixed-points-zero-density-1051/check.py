from math import isqrt,gcd,prod

def factors(n):
 F=[];p=2
 while p*p<=n:
  e=0
  while n%p==0:n//=p;e+=1
  if e:F.append((p,e))
  p+=1
 if n>1:F.append((n,1))
 return F

def local(p,e):
 if p==2:return 2
 if p==3:return (3**(e+1)-1)//2
 if p%3==1:return p**e
 return p**e+2*(p**e-1)//(p-1)
def total(n):return prod(local(p,e) for p,e in factors(n))
def fixed(n):return all((p==2 and e==1) or p%3==1 for p,e in factors(n))
def literal(n):
 S=n*n;ans=0
 for a in range(-n,n+1):
  for b in range(-isqrt(S-a*a),isqrt(S-a*a)+1):
   r=n-a-b;s=S-a*a-b*b;D=2*s-r*r
   if D<0:continue
   h=isqrt(D)
   if h*h==D and (r+h)%2==0:ans+=1 if h==0 else 2
 return ans
expected=[1,2,4,2,7,8,7,2,13,14,13,8,13,14,28,2,19,26,19,14,28,26,25,8,37,26,40,14,31,56,31,2,52,38,49,26,37,38,52,14,43,56,43,26,91,50,49,8,49,74,76,26,55,80,91,14,76,62,61,56,61,62,91,2,91,104,67,38,100,98,73,26,73,74,148,38,91,104,79,14,121,86,85,56]
assert [total(n) for n in range(1,85)]==expected
for n in range(1,151):assert literal(n)==4*total(n)
print('All84canonicalterms and literalquadruplecounts n<=150 PASS')
for n in range(1,100001):
 t=total(n)
 assert (t==n)==fixed(n)
 assert t%3!=0
 if n%3:
  assert (t&1)==(n&1)
  if n%2==0:assert t%4==2
print('Exact fixed-point classification and mod3/parity controls n<=100000 PASS')
print('Fixed points <=100:',[n for n in range(1,101) if fixed(n)])
print('ALL CHECKS PASS; density zero follows from proof, not numerical testing')
