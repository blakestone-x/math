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
counts=dict(fixtures=0,cycles=0,primechecks=0,t0=0,t1=0,t2=0,virtualg=0,virtualh=0,vertices=0,integral=0)
for it in range(90):
 n=R.randint(2,4);rr=[R.choice([6,8,10,12,15,18]) for i in range(n)];r=rr[:]
 E=[(i,R.randrange(i),R.randint(1,3)) for i in range(1,n)]
 if n>=3 and it%2==0:
  used={tuple(sorted((i,j))) for i,j,w in E};i,j=R.choice([(i,j) for i in range(n) for j in range(i) if (j,i) not in used]);E.append((i,j,R.randint(1,3)));counts['cycles']+=1
 E0=E[:];choices=[]
 for i,z in enumerate(rr):
  hs=[R.choice(divs(z)) for _ in range(R.randint(1,4))]
  us=[R.choice([u for u in range(1,z//h+1) if math.gcd(u,z//h)==1]) for h in hs]
  base=sum(w*rr[j if v==i else v] for v,j,w in E0 if i in (v,j))
  residue=(-base-sum(h*u for h,u in zip(hs,us)))%z
  if residue:
   hh=math.gcd(residue,z);hs.append(hh);us.append(residue//hh)
  selected=[]
  for h,u in zip(hs,us):
   a=len(r);addarm(r,E,i,h,u);b=len(r)
   if R.randrange(3):selected.append((h,a,b))
  choices.append(selected)
 M=Lap(r,E);assert all(x.denominator==1 for row in M for x in row)
 keep=[i for i in range(len(r)) if not any(a<=i<b for selected in choices for h,a,b in selected)]
 g={i:r[i] for i in keep};h=g.copy();loc=[]
 for i,arms in enumerate(choices):
  hs=[h for h,a,b in arms];q=[r[i]//h for h in hs];ds=invf(q)
  if hs:g[i]=r[i]//ds[-1]
  if len(hs)>=2:h[i]=r[i]//ds[-2];loc+=ds[:-2]
  counts['t0']+=not hs;counts['t1']+=len(hs)==1;counts['t2']+=len(hs)>=2
  counts['virtualg']+=bool(hs and g[i] not in hs);counts['virtualh']+=bool(len(hs)>=2 and h[i] not in hs)
 W=[(i,j,w*r[i]*r[j]) for i,j,w in E if i in keep and j in keep]
 dic={i:j for j,i in enumerate(keep)}
 L=Lap([1]*len(keep),[(dic[i],dic[j],w) for i,j,w in W])
 A=[[L[ii][jj]/(g[i]*h[j]) for jj,j in enumerate(keep)]for ii,i in enumerate(keep)]
 assert all(x.denominator==1 for row in A for x in row)
 for p in [2,3,5,7,11]:
  o,k=snf(M,p);m,j=snf(A,p);assert k==j==1;assert o==sorted(m+[val(x,p) for x in loc if x%p==0])
  counts['primechecks']+=1
 counts['fixtures']+=1;counts['vertices']+=len(r);counts['integral']+=1
print(counts)
