if not __debug__: raise RuntimeError("Run with assertions enabled")
import json,math
from fractions import Fraction as F
Z=10**12
Y=10**20
G=10**13
P=10**40
# Hermite matrices, multiplied by 420
M0=[[156,22,54,-13],[22,4,13,-3],[54,13,156,-22],[-13,-3,-22,4]]
M1=[[504,42,-504,42],[42,56,-42,-14],[-504,-42,504,-42],[42,-14,-42,56]]
M2=[[5040,2520,-5040,2520],[2520,1680,-2520,840],[-5040,-2520,5040,-2520],[2520,840,-2520,1680]]
def quad(m,u):
 return sum(a*b*c for a,row in zip(u,m) for b,c in zip(u,row))
def build(N,dual=False):
 z,ks,_,w=json.load(open('1200.json'))
 assert ks==[5]
 ks=[25000000]
 assert all(type(a)==int for a in z+[a for row in w for a in row])
 assert z[0]==0 and z[-1]*2==Z and len(w)==len(ks)
 assert all(k>=1 for k in ks)
 assert all(len(r)==2*len(z) and r[:2]==[0,0] and r[-1]==0 for r in w)
 b=72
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
 if dual:E=P
 I=J=0
 cells=[]
 for d,Q in C:
  base=E*(Z*Y*N**3)**2
  q=[t*b*P for t in Q]
  q[0]+=base
  if dual:
   g=202985003562304*(64*base)//sum(x*2**(6-j) for j,x in enumerate(q))
   cells.append((d,g))
   continue
  # positivity, reciprocal upper bound by expansion at mean
  m=sum(F(x,i+1) for i,x in enumerate(q))
  lo=min(sum(F(q[j]*math.comb(i,j),math.comb(6,j)) for j in range(i+1)) for i in range(7))
  assert lo>0
  v=sum(F(x*y,i+j+1) for i,x in enumerate(q) for j,y in enumerate(q))-m*m
  R+=math.ceil(2*d*base*P*(1/m+v/(lo*m*m))/(Z*N))
 return R,cells
T=1
H=10**36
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
def run():
 R,_=build(30)
 N=230
 _,cells=build(N,True)
 I=F(sum(2*d*g for d,g in cells),G*Z*N)
 J=F(sum(2*d*g*g for d,g in cells),G**2*Z*N)
 print('I, J:',I,J)
 assert P*10**12//R>=1670126548989
 assert math.ceil((J+72)/I**2*10**12)<=1670126549262
 assert check(cells,N,25,1,1)
 print('25-only bounds in trillionths:',P*10**12//R,math.ceil((J+72)/I**2*10**12),flush=True)
 def coarse(jump):
  assert N%jump==0
  return [(cells[i][0],max((g*100013+99999)//100000 for d,g in cells[i:i+jump])) for i in range(0,len(cells),jump)]
 assert 99975*100013**2>=100000**3
 low=coarse(23)
 mid=coarse(5)
 K=max(g for d,g in low)**2//G**2
 for t in range(1,K+1):
  if t==25:continue
  if t in (24,26):assert check(mid,N//5,t,1,1),t
  else:assert check(low,N//23,t,1,1),t
 def root(x):
  D=10**12
  return F(1+math.isqrt(int(x*D**2)),D)
 gap=F(273,10**12)
 bound=(root(J/I**2)+root(gap))**2+72*(root(F(99975,100000)/I**2)+root(gap/8))**2
 assert bound<F(1670126548989,10**12)
 print('Omitted-shell objective upper bound in trillionths:',math.ceil(bound*10**12))
 print('All other squared radii through',K,'pass. The mass term handles larger radii.')
if __name__=='__main__':run()
