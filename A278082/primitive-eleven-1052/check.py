from math import gcd,isqrt,prod

def factors(n):
 F=[];p=2
 while p*p<=n:
  e=0
  while n%p==0:n//=p;e+=1
  if e:F.append((p,e))
  p+=1
 if n>1:F.append((n,1))
 return F

def chi(t,p):
 v=pow(-t%p,(p-1)//2,p)
 return -1 if v==p-1 else v

def value(t,m):
 if m%2==0:return 0
 return prod(p**(e-1)*(p-chi(t,p)) for p,e in factors(m))
def triples(N):
 out=set();R=isqrt(N)
 for x in range(-R,R+1):
  T=N-x*x
  for y in range(-isqrt(T),isqrt(T)+1):
   z=isqrt(T-y*y)
   if z*z==T-y*y:out.add((x,y,z));out.add((x,y,-z))
 return out

def inverse(c,t):
 x,y,z=t;nums=[c+x+y+z,c+x-y-z,c-x+y-z,c-x-y+z]
 assert all(v%2==0 for v in nums)
 return tuple(v//2 for v in nums)
def literal(S,L):
 R=isqrt(S);out=set()
 for a in range(-R,R+1):
  T=S-a*a
  for b in range(-isqrt(T),isqrt(T)+1):
   r=L-a-b;d=2*(T-b*b)-r*r
   if d<0:continue
   h=isqrt(d)
   if h*h==d and (r+h)%2==0:
    for c,e in [((r+h)//2,(r-h)//2),((r-h)//2,(r+h)//2)]:
     if gcd(a,b,c,e)==1:out.add((a,b,c,e))
 return out

def answer(n):
 if n%4==0:return 0
 m=n if n%2 else n//2
 return value(11,m)
for n in range(1,81):
 Q=literal(3*n*n,n)
 assert len(Q)==12*answer(n)
 if n%4==0:
  assert not Q
  continue
 m=n if n%2 else n//2
 T={v for v in triples(11*m*m) if gcd(*v)==1}
 good=set();bad=0
 for x,y,z in T:
  assert x%2 and y%2 and z%2
  nums=[m+x+y+z,m+x-y-z,m-x+y-z,m-x-y+z]
  if n%2:
   assert len({a%4 for a in nums})==1
   if nums[0]%4:bad+=1;continue
   q=tuple(a//4 for a in nums)
  else:
   assert all(a%2==0 for a in nums)
   q=tuple(a//2 for a in nums)
   assert len({a%2 for a in q})==1
   if q[0]%2==0:bad+=1;continue
  assert gcd(*q)==1
  good.add(q)
 assert good==Q and len(good)==bad
 assert len(T)==24*value(11,m)
print('Literal primitive quadruples and Hadamard parity/gcd bijection n<=80 PASS')
print('First80 derived values:',[answer(n) for n in range(1,81)])
expected=[1,1,2,0,4,2,8,0,6,4,11,0,14,8,8,0,18,6,20,0,16,11,22,0,20,14,18,0,30,8,30,0,22,18,32,0,36,20,28,0,42,16,44,0,24,22,46,0,56,20,36,0,52,18,44,0,40,30,58,0,62,30,48,0,56,22,66,0,44,32,70,0,74,36,40,0,88,28,80,0,54,42,84,0,72,44,60,0,88,24,112,0,60,46,80,0,96,56,66,0]
assert [answer(n) for n in range(1,101)]==expected
print('All100 canonicalterms PASS; ALL CHECKS PASS')
