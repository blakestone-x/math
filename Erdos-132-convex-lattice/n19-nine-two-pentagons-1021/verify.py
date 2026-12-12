from itertools import combinations,product
from collections import Counter
from sympy import QQ,sqrt
from sympy.polys.rings import ring
K=QQ.algebraic_field(sqrt(5)); RR,t=ring('t',K);one=RR.one;zero=RR.zero
q=K.from_sympy(sqrt(5)); c=(q-1)/4; ss=(5+q)/8
E=1+ss*t*t
def rot(P):
 x,y=P;return(c*x-ss*y,x+c*y)
def orbit(P):
 L=[P]
 for k in range(4):L.append(rot(L[-1]))
 assert rot(L[-1])==P
 return L
V=orbit((E,zero))+orbit((1-ss*t*t,2*t))
def norm(P):x,y=P;return x*x+ss*y*y
def dist(P,Q):return norm((P[0]-Q[0],P[1]-Q[1]))
D=[]
for a,b in combinations(V,2):
 d=dist(a,b)
 if d not in D:D.append(d)
assert len(D)==7 and all(norm(P)==E*E for P in V)
bad=[E,*D,*[x-y for x,y in combinations(D,2)]]
def strip(p,fs):
 for f in fs:
  if not f:continue
  while p and p.degree()>0:
   g=p.gcd(f)
   if g.degree()==0:break
   p=p.exquo(g)
 return p
stats=Counter();res=[];trials=0;pairs=0
for axis in [(one,zero),(one,t)]:
 seen=set()
 anchors=range(5,9)if axis[1]==zero else range(4)
 for i,j in combinations(anchors,2):
  pairs+=1
  A,B=V[i],V[j]
  den=2*((B[0]-A[0])*axis[0]+ss*(B[1]-A[1])*axis[1])
  if not den:continue
  for l,m in product(D,repeat=2):
   trials+=1
   num=l-m;g=num.gcd(den);nn,dd=num.exquo(g),den.exquo(g);lead=dd.LC;nn=nn.quo_ground(lead);dd=dd.quo_ground(lead)
   X0,Y0=nn*axis[0],nn*axis[1]
   initial=norm((X0-A[0]*dd,Y0-A[1]*dd))-l*dd*dd
   key=(str(nn),str(dd),str(initial.monic())if initial else 'ZERO',str(den.monic()))
   if key in seen:continue
   seen.add(key);X,Y=nn*axis[0],nn*axis[1];dd2=dd*dd
   radius=norm((X,Y));rho=radius-E*E*dd2
   if not rho or not radius:stats['circle/center identity']+=1;continue
   G=strip(norm((X-A[0]*dd,Y-A[1]*dd))-l*dd2,bad+[den,dd,rho,radius])
   if G and G.degree()==0:stats['initial excluded']+=1;continue
   vals=[norm((X-P[0]*dd,Y-P[1]*dd))for P in V]
   oldf=[[v-h*dd2 for h in D]for v in vals]
   def constraints():
    for a,b,c in combinations(range(10),3):
     factors=oldf[a]+oldf[b]+oldf[c]+[vals[a]-vals[b],vals[a]-vals[c],vals[b]-vals[c]]
     if not any(not f for f in factors):yield factors
   if not G:
    first=next(constraints(),None)
    if first is None:
     res.append((str(axis),i,j,'generic offcircle'));print('RES',res[-1],flush=True);continue
    branches=[strip(f,bad+[den,dd,rho,radius])for f in first]
    branches=[f for f in branches if f.degree()>0]
   else:branches=[G]
   for G in branches:
    for factors in constraints():
     F=one
     for f in factors:F=(F*f)%G
     G=G.gcd(F)
     if G.degree()==0:break
    if G.degree()>0:
     res.append((str(axis),i,j,str(l),str(m),str(G.monic())));print('RES',res[-1],flush=True)
   stats['compatibility processed']+=1
  print('PAIR',str(axis),i,j,'unique',len(seen),'stats',dict(stats),'residual',len(res),flush=True)
print('DONE',dict(stats),'residual',len(res),flush=True)

assert pairs==12 and trials==588 and not res
assert stats==Counter({'circle/center identity':70,'compatibility processed':438,'initial excluded':53})
print('PASS: two axis representatives;12 anchor pairs;588 assignments;561 distinct equation branches;every extra site lies on original circle or center.')
