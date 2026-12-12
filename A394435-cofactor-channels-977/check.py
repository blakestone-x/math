from math import gcd,isqrt
from array import array
def sop(N):
 s=array('I',[0])*(N+1)
 for p in range(2,N+1):
  if s[p]: continue
  for j in range(p,N+1,p):
   if not s[j]:s[j]=p
 for j in range(2,N+1):s[j]+=s[j//s[j]]
 return s
B=500000;s=sop(B)
cnt=0;best=None
for m in range(2,isqrt(B)+2):
 for n in range(1,m):
  if (m-n)%2==0 or gcd(m,n)>1:continue
  a,b=m*m-n*n,2*m*n
  if max(a,b)>B//2:continue
  diff=abs(2*a*s[2*a]-2*b*s[2*b]);cnt+=1
  if best is None or diff<best[0]:best=(diff,2*a,2*b)
assert best==(18,6,8)
print('cap',B,'unoriented possible square channels',cnt,'least absolute difference',best)
# Verify transformed equation over actual prime hits, and a nontrivial square-slope channel.
hits=[]; sq=[]
for p in range(3,B):
 if s[p]!=p or p==4:continue
 l,r=s[p-1],s[p+1];h=isqrt(l*l+r*r)
 if h*h!=l*l+r*r: continue
 hits.append(p)
 def largest(n):
  f=2;m=n
  while f*f<=m:
   if m%f==0:
    while m%f==0:m//=f
    if m==1:return f
   f+=1
  return m
 A=(p-1)//largest(p-1);C=(p+1)//largest(p+1)
 u=A*s[A]-1;v=C*s[C]+1
 D=A*A+C*C;E=C*C*u+A*A*v;H=A*C*(u-v)
 assert (D*p+E)**2-D*(A*C*h)**2==-H**2
 if isqrt(D)**2==D:sq.append((p,A,C))
print('nondegenerate hits up to',B,':',len(hits),'square-slope canonical channels',sq)
