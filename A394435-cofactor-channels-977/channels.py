from math import gcd,isqrt
def factorint(n):
 out={}; p=2
 while p*p<=n:
  while n%p==0:n//=p;out[p]=out.get(p,0)+1
  p=3 if p==2 else p+2
 if n>1:out[n]=1
 return out
def squaredivs(h):
 ds=[1]
 for p,k in factorint(h).items():
  ds=[d*p**j for d in ds for j in range(2*k+1)]
 return sorted(ds)
def prime(n):
 if n<2:return False
 if n in (2,3):return True
 if n%2==0:return False
 return all(n%i for i in range(3,isqrt(n)+1,2))
def sop(n):return sum(p*v for p,v in factorint(n).items())
bound=1000
hits=[]; channels=0; polys=0;big=0
for m in range(2,isqrt(bound)+2):
 for n in range(1,m):
  if (m-n)%2==0 or gcd(m,n)!=1:continue
  a,b=2*(m*m-n*n),4*m*n
  if max(a,b)>bound:continue
  for A,B in ((a,b),(b,a)):
   channels+=1
   u=A*sop(A)-1;v=B*sop(B)+1;D=A*A+B*B;E=B*B*u+A*A*v;H=A*B*abs(u-v);c=isqrt(D)
   assert c*c==D and H
   for L in squaredivs(H):
    if L>=H:break
    R=H**2//L
    if (R-L-2*E)%(2*D) or (R+L)%(2*c*A*B):continue
    p=(R-L-2*E)//(2*D)
    if p<3 or (p-1)%A or (p+1)%B:continue
    r=(p-1)//A;s=(p+1)//B
    polys+=1;big=max(big,p); print("candidate",A,B,p,r,s)
    if prime(r) and prime(s) and prime(p): hits.append((p,A,B))
print('ordered square channels',channels,'cap',bound,'integer candidates',polys,'largest',big,'all prime hits',hits)
