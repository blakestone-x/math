import json,math,sys
from fractions import Fraction as F
if not __debug__: raise RuntimeError("Verification requires assertions")
Z=10**12
Y=10**20
G=10**8
P=10**25
# Hermite matrices, multiplied by 420
M0=[[156,22,54,-13],[22,4,13,-3],[54,13,156,-22],[-13,-3,-22,4]]
M1=[[504,42,-504,42],[42,56,-42,-14],[-504,-42,504,-42],[42,-14,-42,56]]
M2=[[5040,2520,-5040,2520],[2520,1680,-2520,840],[-5040,-2520,5040,-2520],[2520,840,-2520,1680]]
def quad(m,u):
 return sum(a*b*c for a,row in zip(u,m) for b,c in zip(u,row))
def build(B,N,shrink,dim):
 prefix={0:"all",2:"",3:"dim3-",4:"dim4-"}[dim]
 assert B in (100,1000) and all(type(x) is int and x>0 for x in (B,N,shrink))
 with open(prefix+str(B)+'.json') as source: z,ks,scale,w=json.load(source)
 assert type(scale) is int and scale>0
 if dim==2:
  assert all(type(k)==int for k in ks)
  ks=[10**6*k*k for k in ks]
 if dim in (3,4):
  assert all(len(v)<dim and all(type(a)==int for a in v) for v in ks)
  ks=[10**6*sum(a*a for a in v) for v in ks]
 assert all(type(a)==int for a in z+ks+[scale]+[a for row in w for a in row])
 assert z[0]==0 and z[-1]*2==Z and len(w)==len(ks)
 assert all(k>=1 for k in ks)
 assert all(len(r)==2*len(z) and r[:2]==[0,0] and r[-1]==0 for r in w)
 b=B*B//2
 E=R=0
 C=[]
 for i in range(len(z)-1):
  d=z[i+1]-z[i]
  assert d>0
  cubics=[]
  for k,r in zip(ks,w):
   a,u,c,v=r[2*i:2*i+4]
   a,u,c,v=q=[Z*a,d*u,Z*c,d*v]
   t=(quad(M0,q)*k**2*d**4+2*quad(M1,q)*k*10**6*d*d*Z*Z+quad(M2,q)*Z**4*10**12)
   E+=-((-2*P*t)//(420*Y**2*Z**3*d**3*k*10**6))
   cubics.append((a,u,3*(c-a)-2*u-v,2*(a-c)+u+v))
  for j in range(N):
   Q=[0]*7
   for a,u,c,v in cubics:
    x=a*N**3+u*j*N*N+c*j*j*N+v*j**3
    y=u*N*N+2*c*j*N+3*v*j*j
    s=c*N+3*v*j
    for l,t in enumerate((x*x,2*x*y,2*x*s+y*y,2*x*v+2*y*s,s*s+2*y*v,2*s*v,v*v)):
     Q[l]+=t
   C.append((d,Q))
 assert E>0
 I=J=0
 cells=[]
 for d,Q in C:
  base=E*(Z*Y*N**3)**2
  q=[t*b*P for t in Q]
  q[0]+=base
  # positivity, reciprocal upper bound by expansion at mean
  m=sum(F(x,i+1) for i,x in enumerate(q))
  lo=min(sum(F(q[j]*math.comb(i,j),math.comb(6,j)) for j in range(i+1)) for i in range(7))
  assert lo>0
  v=sum(F(x*y,i+j+1) for i,x in enumerate(q) for j,y in enumerate(q))-m*m
  R+=math.ceil(2*d*base*P*(1/m+v/(lo*m*m))/(Z*N))
  g=int(scale*base*shrink/(m*10**6))
  cells.append((d,g))
  I+=2*d*g
  J+=2*d*g*g
 assert I>0
 upper=F((J+b*Z*N*G**2)*Z*N,I*I)
 if dim:
  print('lower',dim,B,P*10**6//R,'micro',flush=True)
 if dim in (0,2):
  print('upper',dim or 'all',B,math.ceil(10**6*upper),'micro',flush=True)
 return cells
T=1
H=10**24
def check(cells,N,t,F1,F2):
 D=Z*N
 last=max((j for j,(d,g) in enumerate(cells) if F1*t*G**2<F2*T*g*g),default=-1)
 if last<0:return True
 for j,(d,g) in enumerate(cells):
  a=min(H,H*t*d*d//(T*D**2))
  c=min(H,H*t*(F1*t*G**2-F2*T*g*g)*d**4//(F2*T*T*G*G*D**4))
  r=81*H+min(c,0)
  assert r>0
  l=(c*r-2*c*c)*P//(r*d**3)
  m=2*a*P//d**3
  n=(H*r-8*a*a)*P//(r*d**3)
  def entry(i,k):
   return (l*M0[i][k]+m*M1[i][k]+n*M2[i][k])*d**(i%2+k%2)
  if j==0:
   x,y,z=entry(2,2),entry(2,3),entry(3,3)
  else:
   x+=entry(0,0)
   y+=entry(0,1)
   z+=entry(1,1)
   det=x*z-y*y
   if x<=0 or det<=0:return False
   e,f,h,i=entry(0,2),entry(0,3),entry(1,2),entry(1,3)
   u,v,w,s=z*e-y*h,x*h-y*e,z*f-y*i,x*i-y*f
   x=entry(2,2)+(-u*e-v*h)//det-1
   y=entry(2,3)+(-u*f-v*i)//det
   z=entry(3,3)+(-w*f-s*i)//det-1
  if j>=last and x>0 and x*z>=y*y:return True
 return x>=0 and z>=0
def verify(B,N,shrink,dim):
 cells=build(B,N,shrink,dim)
 if dim in (3,4):return
 K=max(g for d,g in cells)**2//G**2
 if dim==2: K=math.isqrt(K)
 def node(k):return k*k if dim==2 else k
 bad=[]
 count=0
 def trial(k,p,q):
  nonlocal count
  count+=1
  return check(cells,N,node(k),p,q)
 def block(a,b):
  if b-a<3:
   for k in range(a,b+1):
    if not trial(k,1,1):bad.append(k)
   return
  p=4*node(a)*node(b)
  q=(node(a)+node(b))**2
  if trial(a,p,q) and trial(b,p,q):return
  m=(a+b)//2
  block(a,m)
  block(m+1,b)
 a=1
 while a<=K:
  b=min(K,a+a//(18 if dim==2 else 8))
  block(a,b)
  a=b+1
 print(K,count,len(bad),bad[:12],bad[-12:],flush=True)
 assert not bad
if __name__=='__main__':
 if len(sys.argv)>1: raise SystemExit("Run without arguments to verify the published cases.")
 for dim in (3,4):
  for B in (100,1000):verify(B,10,1000000,dim)
 verify(100,16,999994,2)
 verify(1000,12,999978,2)
 verify(100,10,999965,0)
 verify(1000,9,999930,0)
