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

def pivot(A,rows,cols,i,j):
 a=A[rows.index(i)][cols.index(j)];assert a
 ri=rows.index(i);ci=cols.index(j)
 return [[A[x][y]-A[x][ci]*A[ri][y]/a for y in range(len(cols)) if y!=ci] for x in range(len(rows)) if x!=ri],[x for x in rows if x!=i],[x for x in cols if x!=j]
counts=dict(fixtures=0,primechecks=0,chains=0,unitpivots=0,retained=0,p_unit=0,maxs=0)
for it in range(60):
 s=R.randint(3,6);z=R.randint(2,9);r=[z]*s;E=[];chains=[];deg=[0]*s
 for i in range(1,s):
  j=R.randrange(i);deg[i]+=1;deg[j]+=1;m=R.randrange(4);chain=[];v=j
  for k in range(m):
   w=len(r);r.append(z);E.append((v,w,1));chain.append(w);v=w
  E.append((v,i,1));chains.append(chain)
 coreN=len(r);hslist=[]
 for i in range(s):
  t=max(0,3-deg[i])+R.randrange(2);hs=[R.choice(divs(z)) for _ in range(t)]
  us=[R.choice([u for u in range(1,z//h+1) if math.gcd(u,z//h)==1]) for h in hs]
  residue=(-sum(h*u for h,u in zip(hs,us)))%z
  if residue:
   hh=math.gcd(residue,z);hs.append(hh);us.append(residue//hh)
  for h,u in zip(hs,us):addarm(r,E,i,h,u)
  hslist.append(hs)
 M=Lap(r,E);g=r[:coreN];h=g[:];loc=[]
 for i,hs in enumerate(hslist):
  ds=invf([z//x for x in hs])
  if hs:g[i]=z//ds[-1]
  if len(hs)>1:h[i]=z//ds[-2];loc+=ds[:-2]
 L=Lap([1]*coreN,[(i,j,w*r[i]*r[j]) for i,j,w in E if i<coreN and j<coreN]);A=[[L[i][j]/(g[i]*h[j]) for j in range(coreN)] for i in range(coreN)]
 B=[row[:] for row in A];rows=list(range(coreN));cols=rows[:]
 for ch in chains:
  if ch:counts['chains']+=1
  for i,j in zip(ch[1:],ch[:-1]):
   assert abs(B[rows.index(i)][cols.index(j)])==1
   B,rows,cols=pivot(B,rows,cols,i,j);counts['unitpivots']+=1
 assert len(rows)==len(cols)<=2*s-1
 for p in [2,3,5]:
  ex,k=snf(M,p);exB,kB=snf(B,p);assert k==kB==1 and ex==sorted(exB+[val(x,p) for x in loc if x%p==0])
  C=[row[:] for row in B];rs=rows[:];cs=cols[:];nonunit=0
  for ch in chains:
   if ch:
    a=C[rs.index(ch[0])][cs.index(ch[-1])]
    assert a==len(ch)+1
    if a%p:C,rs,cs=pivot(C,rs,cs,ch[0],ch[-1]);counts['p_unit']+=1
    else:nonunit+=1
  assert len(rs)==s+nonunit and snf(C,p)==(exB,1)
  counts['primechecks']+=1;counts['retained']+=len(rs)
 counts['fixtures']+=1;counts['maxs']=max(counts['maxs'],s)
print(counts)
