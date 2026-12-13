"""Independent exact local and algebraic checks of 2192, not a global proof."""
from fractions import Fraction as F
from itertools import combinations
def e(t):return ((1-t*t)/(1+t*t),2*t/(1+t*t))
def sub(p,q):return (p[0]-q[0],p[1]-q[1])
def mul(p,q):return (p[0]*q[0]-p[1]*q[1],p[0]*q[1]+p[1]*q[0])
def sq(p,q):return sum(x*x for x in sub(p,q))
def rev(y):return (1-y[0],y[1])
def shift(p,q):return ((p[0]+q[0])/2,(p[1]+q[1])/2)
for eta in [1,3]:
 # h=4 on 15 sites. These are explicit outer-edge rank stress
 # examples, not rich at one. V-Q-U-P-W-Z plus L at U, H at P.
 P=(0,0);U=(1,0)
 H=e(F(1,35)); L=rev(H); W=mul(H,H); Q=rev(W)
 Z=sub(W,mul(W,H) if eta==1 else mul(mul(W,W),H)); V=rev(Z)
 z=sq(H,L);D2=1/z;d2=sq(L,W)/z
 pts={'U':U,'P':P,'Q':Q,'W':W,'H':H,'L':L,'Z':Z,'V':V}
 c=(1,0)
 for j in [55,90,140]:
  u=e(F(j,100))
  pts[f'a{j}'],pts[f'b{j}']=shift(c,u),shift(c,(-u[0],-u[1]))
 aa=pts['a55']; bb=pts['b55']; root=2*H[0]-1
 assert root>0 and root*root==z
 pts['X']=tuple(b+root*(a-b) for a,b in zip(aa,bb))
 lengths={(i,j):sq(pts[i],pts[j])/z for i,j in combinations(pts,2)}
 assert len(lengths)==105 and min(lengths.values())>0
 assert sorted(set(lengths.values()),reverse=True)[:3]==[D2,1,d2] and D2+d2>2
 assert [e for e,g in lengths.items() if g==D2]==[
  ('U','P'),('U','Q'),('U','L'),('P','W'),('P','H'),
  ('Q','V'),('W','Z'),('a55','b55'),('a90','b90'),('a140','b140')]
 assert lengths['H','L']==1 and lengths['Q','H']==lengths['W','L']==d2
 assert lengths['Q','W']<d2
 retained=[g for (i,j),g in lengths.items() if i not in ('H','L') and j not in ('H','L')]
 assert retained.count(1)==1 and retained.count(d2)==(2 if eta==1 else 0)
 print('h=4 local fixture, squared top and third',D2,d2,
       'retained units and old third',retained.count(1),retained.count(d2))
p=F(172,1000); D=F(1084,1000); c=F(988,1000); S=F(1016,1000)
assert 1-3*p*p/4>c*c
assert p*p/2<F(15,1000) and F(985,1000)*S>1
assert c/(2*D*S)>F(448,1000)
a=F(568,1000)
assert S-F(448,1000)==a
assert 1-a*a>F(82,100)**2 and 1-D*D*a*a>F(78,100)**2
assert F(63,100)*(F(82,100)+F(78,100))>1
assert D*F(63,100)*S/c<F(705,1000)
assert 1/(2*D*F(705,1000))>F(65,100) and S<2*F(65,100)
print('Two-sine thresholds: PASS')
# Every nonempty marking through 17 vertices. Potential payer
# slots on a two-label edge are tested including BOTH directions
# on double edges. Each nonchosen/selected adjacency is an
# ordinary single-width design, even if the nearest vertex on
# the opposite side is itself chosen on a different edge.
words=double=collision=0
for t in range(4,17):
 for mask in range(1,1<<(t-3)):
  chosen={2+i for i in range(t-3) if mask>>i&1}
  q=len(chosen); M=t-2
  b={v:0 for v in chosen}; B=0
  users={}; demands=set()
  for j in range(1,t-1):
   edge={j,j+1}
   marked=edge&chosen
   if len(marked)==2:B+=1
   elif marked:b[next(iter(marked))]+=1
   for u in marked:
    site=2*j+1-u;target=2*u-site
    assert (site,target) not in demands
    demands.add((site,target))
    users.setdefault(site,set()).add(u)
  for v,U in users.items():
   if len(U)>1:
    assert U=={v-1,v+1} and {v-2,v+2}<={i for i in range(t+1)}
    assert 2<=v<=t-2
    collision+=1
  b1=sum(b.values())
  assert len(demands)==b1+2*B==2*q and b1+B<=M
  assert M+b1+B>=b1+3*B-M
  words+=1;double+=B
  for off in range(3):
   k={i:[1,2,7][(off+i)%3] for i in chosen}
   loss=2*q+sum(b[i]*min(k[i],2) for i in chosen)+3*B
   correction=sum(2*(k[i]-1)-b[i]*(k[i]>=2) for i in chosen)
   assert 2*sum(k.values())+b1+3*B-loss==correction
print('Marked path words, double edges, possible shared supports',words,double,collision)
