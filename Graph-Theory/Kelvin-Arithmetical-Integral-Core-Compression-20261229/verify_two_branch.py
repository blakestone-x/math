import random, math
from fractions import Fraction as F
from sympy import Matrix,ZZ
from sympy.matrices.normalforms import smith_normal_form
R=random.Random(791129)
def val(n,p):
 n=abs(n); e=0
 assert n
 while n%p==0:e+=1;n//=p
 return e
def divs(n):return [i for i in range(1,n+1) if n%i==0]
def primitive_arm(q,u):
 a=[q,u]
 while a[-1]!=1:
  x,y=a[-2:]; z=((x+y-1)//y)*y-x
  assert 0<z<y
  a.append(z)
 return a[1:]
def snf(A,p):
 A=[list(map(F,row)) for row in A]; ex=[];n=len(A)
 def pv(x):return val(x.numerator,p)-val(x.denominator,p)
 assert all(not x or pv(x)>=0 for row in A for x in row)
 while A:
  m=len(A);items=[(pv(A[i][j]),i,j) for i in range(m) for j in range(m) if A[i][j]]
  if not items:return sorted(e for e in ex if e),m
  e,i,j=min(items);ex.append(e)
  assert e>=0
  A[0],A[i]=A[i],A[0]
  for row in A:row[0],row[j]=row[j],row[0]
  a=A[0][0]
  A=[[A[i][j]-A[i][0]*A[0][j]/a for j in range(1,m)] for i in range(1,m)]
 return sorted(e for e in ex if e),0
def Lap(r,E):
 n=len(r);A=[[F(0) for j in range(n)] for i in range(n)]
 for i,j,w in E:
  A[i][j]-=w;A[j][i]-=w
  A[i][i]+=F(w*r[j],r[i]);A[j][j]+=F(w*r[i],r[j])
 return A
def addarm(r,E,v,h,u):
 q=r[v]//h;prev=v
 for x in primitive_arm(q,u):
  j=len(r);r.append(x*h);E.append((prev,j,1));prev=j

def invf(q):
 q=q[:]
 for end in range(len(q)-1,0,-1):
  for j in range(end):q[j],q[j+1]=math.gcd(q[j],q[j+1]),math.lcm(q[j],q[j+1])
 assert all(y%x==0 for x,y in zip(q,q[1:]))
 return q

counts=dict(fixtures=0,primechecks=0,adjacent=0,nonprimitive=0,nonzeroQ=0,virtual=0,sizechecks=0,unitshrink=0)
for it in range(125):
 m=R.randrange(5)
 if it%4==0:
  a=R.randint(2,8);rr=[a]*(m+2)
 else:
  rr=[R.randint(1,7),R.randint(1,7)]
  for i in range(m):
   a,b=rr[-2:];d=(a+b-1)//b+R.randrange(1,3);rr.append(d*b-a)
 E=[(i,i+1,1) for i in range(m+1)];r=rr[:];hslist=[]
 for i in [0,m+1]:
  z=r[i];hs=[R.choice(divs(z)) for _ in range(R.randint(2,4))]
  us=[R.choice([u for u in range(1,z//h+1) if math.gcd(u,z//h)==1]) for h in hs]
  base=r[1] if i==0 else r[m]
  residue=(-base-sum(h*u for h,u in zip(hs,us)))%z
  if residue:
   hh=math.gcd(residue,z);hs.append(hh);us.append(residue//hh)
  for h,u in zip(hs,us):addarm(r,E,i,h,u)
  hslist.append(hs)
 M=Lap(r,E);assert all(x.denominator==1 for row in M for x in row)
 scale=R.choice([1,1,2,3]);r=[scale*x for x in r];rr=[scale*x for x in rr];hslist=[[scale*x for x in hs] for hs in hslist];assert M==Lap(r,E)
 gg=[];hh=[];loc=[]
 for i,hs in zip([0,m+1],hslist):
  ds=invf([r[i]//x for x in hs]);gg.append(r[i]//ds[-1]);hh.append(r[i]//ds[-2]);loc+=ds[:-2]
  counts['virtual']+=gg[-1] not in hs or hh[-1] not in hs
 gL,gR=gg;hL,hR=hh;alphaL=rr[0]//gL;alphaR=rr[-1]//gR;betaL=rr[0]//hL;betaR=rr[-1]//hR
 common=math.gcd(*r);counts['nonprimitive']+=common>1;counts['adjacent']+=m==0
 R0=F(rr[0]*rr[-1]*common**2,gL*hL*gR*hR);assert R0.denominator==1;R0=int(R0)
 def cont(ds):
  a,b=0,1
  for d in ds:a,b=b,d*b-a
  return b
 if m:
  ds=[int(M[i][i]) for i in range(1,m+1)];Dm=cont(ds);Dm1=cont(ds[:-1]);Em1=cont(ds[1:]);Em2=cont(ds[1:-1]) if m>1 else 0
  assert F(Dm)==rr[0]*rr[-1]*sum(F(1,rr[j]*rr[j+1]) for j in range(m+1))
  Q=math.gcd(betaL,betaR,Dm);aL=F(betaL*rr[1],gL);aR=F(betaR*rr[m],gR)
  B=[[aL,-alphaL*Em1,betaR*alphaL*Em2],[-betaL,Dm,-betaR*Dm1],[0,-alphaR,aR]]
  assert Q>0 and R0%(Q*Q)==0;counts['nonzeroQ']+=Q>1
 else:
  Q=1;B=[[F(betaL*rr[-1],gL),-alphaL*betaR],[-alphaR*betaL,F(betaR*rr[0],gR)]]
 for p in [2,3,5,7,11,13]:
  a,rank=snf(M,p);b,rk=snf(B,p);assert rank==rk==1
  assert b==sorted(val(x,p) for x in [Q,R0//Q] if x%p==0)
  assert a==sorted(b+[val(x,p) for x in loc if x%p==0])
  counts['primechecks']+=1;counts['sizechecks']+=len(B)<=3
  if m and Dm%p:
   # exact unit elimination of internal generator, resulting 2x2 rank1
   C=[[F(B[i][j])-F(B[i][1]*B[1][j],Dm) for j in [0,2]] for i in [0,2]]
   assert snf(C,p)==(b,1);counts['unitshrink']+=1
 counts['fixtures']+=1
print(counts)
