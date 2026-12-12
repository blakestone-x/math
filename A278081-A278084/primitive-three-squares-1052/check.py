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
expected={2:[1,2,6,8,6,10,14,12,16,18,16,24,30,18,30,32,20,48,38,28,40,42,36,48,56,32,54,60,36,58,62,48,84,66,48,72,72,60,80,80,54,82,96,60,88,112,64,108,96,60,102,104,96,106,110,76,112,144,84,128,110,80,150,128],5:[1,2,5,6,6,12,14,10,18,20,12,22,25,18,28,32,24,30,38,28,40,42,30,46,42,36,54,60,40,60,60,36,70,66,44,72,74,50,72,80,54,82,90,56,88,84,64,100,98,72,100,102,60,106,108,76,114,110,84,108,132,80,125,126]}
for t,den,Lcoef,Scoef in [(2,12,0,2),(5,24,2,6)]:
 assert [value(t,2*j-1) for j in range(1,65)]==expected[t]
 for m in range(1,128,2):
  T=triples(t*m*m);P={v for v in T if gcd(*v)==1}
  assert len(P)==den*value(t,m)
  Q=set()
  for v in T:
   q=inverse(Lcoef*m//2,v)
   assert sum(q)==Lcoef*m and sum(z*z for z in q)==Scoef*m*m
   assert gcd(*q)==gcd(*v)
   c=Lcoef*m//2
   assert (q[0]+q[1]-c,q[0]+q[2]-c,q[0]+q[3]-c)==v
   if gcd(*v)==1:Q.add(q)
  if m<=51:assert Q==literal(Scoef*m*m,Lcoef*m)
 for u in range(1,151):
  for v in range(1,151):
   if gcd(u,v)==1:assert value(t,u*v)==value(t,u)*value(t,v)
 print('Core',t,': all64canonicalterms; triple/gcd/inverse oddm<=127; independentquads oddm<=51; multiplicativity u,v<=150 PASS')
assert value(2,3)==2
for e in range(1,15):assert value(2,3**e)==2*3**(e-1)
print('A278081 literal b(3)=3 clause refuted: b(3)=2; corrected3powers PASS')
print('ALL CHECKS PASS; primitive three-square formula is a cited classical dependency')
