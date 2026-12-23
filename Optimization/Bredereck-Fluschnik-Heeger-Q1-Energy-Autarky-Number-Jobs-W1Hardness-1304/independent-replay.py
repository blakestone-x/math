from itertools import product
from fractions import Fraction as F
import random

def make(lists,V,mode):
 p=len(lists);M=sum(map(len,lists));rs=[];nxt=1
 for a in lists:rs.append(nxt);nxt+=len(a)
 Vp=V-sum(a[0] for a in lists)
 R=max([2]+[y-x for a in lists for x,y in zip(a,a[1:])])
 A=R*(M+p+1);b0=4*A;bc=8*A
 J=1 if mode==0 else bc//R;L=M+J+2;T=L+M+1
 d=1 if mode==0 else R;cap=bc if mode==0 else R;eff=R if mode==0 else 1
 fc=[F(0)]*(T+1);P0=Q0=F(0)
 for i,(r,a) in enumerate(zip(rs,lists)):
  for j,delta in enumerate([y-x for x,y in zip(a,a[1:])]+[1]):
   q=F(R-delta,R-1) if mode==0 else 2*R-delta
   fc[r+j]=i*d+q;fc[L+r+j]=(p-1-i)*d+q
   P0+=eff*(q-1) if mode==0 else q-R
   Q0+=q if mode==0 else R
 # fixed drain and reset slots
 jobs=[(M+1,1,F(b0+P0+Vp,eff)-p*d),(L,1,F(bc-b0,eff)-p*d),(T,1,F(b0+Q0-Vp,eff))]
 assert all(w>0 for _,_,w in jobs)
 for t in range(M+2,L):fc[t]=p*d+cap
 return rs,L,T,d,fc,jobs,b0,bc,cap,eff
def test(lists,V,mode):
 rs,L,T,d,fc,jobs,b0,bc,cap,eff=make(lists,V,mode)
 n=0;yes=0
 for inds in product(*(range(len(a)) for a in lists)):
  schedule=[(r+j,L,d) for r,j in zip(rs,inds)]+jobs
  b=F(b0);ok=True
  for t in range(1,T+1):
   net=fc[t]-sum(w for r,l,w in schedule if r<=t<r+l)
   inc=net if net>=0 else net*eff
   b=min(bc,b+min(cap,inc))
   if b<0:ok=False;break
  exp=sum(a[j] for a,j in zip(lists,inds))==V
  assert ok==exp,(lists,V,mode,inds,b)
  n+=1;yes+=ok
 return n,yes
rng=random.Random(1304);inst=tot=sol=0
for _ in range(80):
 lists=[sorted(set(rng.sample(range(1,50),rng.randint(1,4)))) for _ in range(rng.randint(1,4))]
 lo=sum(a[0] for a in lists);hi=sum(a[-1] for a in lists)
 vals={lo,hi,rng.randint(lo,hi)}
 for V in vals:
  for mode in [0,1]:
   n,y=test(lists,V,mode);tot+=n;sol+=y;inst+=1
print('PASS',inst,tot,sol)
