"""Independent exact local and algebraic checks of 2193, not a global proof."""
from fractions import Fraction as F
from itertools import combinations
def e(t):return ((1-t*t)/(1+t*t),2*t/(1+t*t))
def sub(p,q):return (p[0]-q[0],p[1]-q[1])
def mul(p,q):return (p[0]*q[0]-p[1]*q[1],p[0]*q[1]+p[1]*q[0])
def sq(p,q):return sum(x*x for x in sub(p,q))
def rev(y):return (1-y[0],y[1])
def shift(p,q):return ((p[0]+q[0])/2,(p[1]+q[1])/2)
# Nonrich 13-site local test: a genuine P-to-Q single with
# g<d and strictly beyond the bisector yet before the radial ray.
P=(0,0);U=(1,0); r=F(1,200)
Q=rev(e(F(47,100))); L=rev(e(F(455,1000)))
Y=sub(U,tuple(r*x for x in e(F(-45,100))))
for k in [360]:
 W=e(F(k,100000))
 V=tuple(a+b for a,b in zip(Q,mul(e(F(-47,100)),e(F(-1,8)))))
 z=sq(Y,P); d2=sq(Y,Q)
 pts={'P':P,'U':U,'L':L,'Q':Q,'W':W,'V':V,'Y':Y}


c=(F(69,100),F(55,100))
for j in (46,64,87):
 u=e(F(j,100)); pts['a'+str(j)],pts['b'+str(j)]=shift(c,u),shift(c,(-u[0],-u[1]))
lengths={(i,j):sq(pts[i],pts[j])/z for i,j in combinations(pts,2)}
assert len(lengths)==78 and min(lengths.values())>0
D2=1/z;g2=sq(Q,W)/z;d2/=z
assert sorted(set(lengths.values()), reverse=True)[:3]==[D2,1,d2]
assert sorted((i,j) for (i,j),s in lengths.items() if s==D2)==sorted([
 ('P','U'),('P','W'),('U','L'),('U','Q'),('Q','V'),('a46','b46'),('a64','b64'),('a87','b87')])
assert g2<d2 and lengths['P','Y']==1 and lengths['Q','Y']==d2
assert F(k,100000)<Y[1]/Y[0]<W[1]/W[0]
p=D2-1;delta=1-d2
assert delta<p-2*p*p/3 # implies strict low branch since w<p/sqrt(3)
print('13-site terminal, d^2 and g^2, strict-before-radial',d2,g2)
# Two local 14-site stresses derived from the 2192 review examples
# by retaining Q as an extreme leaf. Again not rich at one.
for eta in [1,3]:
 P=(0,0);U=(1,0)
 H=e(F(1,35)); L=rev(H); W=mul(H,H); Q=rev(W)
 Z=sub(W,mul(W,H) if eta==1 else mul(mul(W,W),H)); V=rev(Z)
 z=sq(H,L);D2=1/z;d2=sq(L,W)/z
 pts={'U':U,'P':P,'Q':Q,'W':W,'H':H,'L':L,'Z':Z}
 c=(1,0)
 for j in [55,90,140]:
  u=e(F(j,100))
  pts[f'a{j}'],pts[f'b{j}']=shift(c,u),shift(c,(-u[0],-u[1]))
 aa=pts['a55']; bb=pts['b55']; root=2*H[0]-1
 assert root>0 and root*root==z
 pts['X']=tuple(b+root*(a-b) for a,b in zip(aa,bb))
 lengths={(i,j):sq(pts[i],pts[j])/z for i,j in combinations(pts,2)}
 assert len(lengths)==91 and min(lengths.values())>0
 assert sorted(set(lengths.values()),reverse=True)[:3]==[D2,1,d2] and D2+d2>2
 assert [e for e,g in lengths.items() if g==D2]==[
  ('U','P'),('U','Q'),('U','L'),('P','W'),('P','H'),
  ('W','Z'),('a55','b55'),('a90','b90'),('a140','b140')]
 assert lengths['H','L']==1 and lengths['Q','H']==lengths['W','L']==d2
 assert lengths['Q','W']<d2
 retained=[g for (i,j),g in lengths.items() if i not in ('H','L') and j not in ('H','L')]
 assert retained.count(1)==1 and retained.count(d2)==(1 if eta==1 else 0)
 print('h=4 local fixture, squared top and third',D2,d2,
       'retained units and old third',retained.count(1),retained.count(d2))
# Every path marking, terminal insertions included. Demand iff opposite
# chosen, even when g<d. No receipt from two different components.
words=collisions=terminal=dd=0
for t in range(4,17):
 for mask in range(1,1<<(t-1)):
  S={i for i in range(1,t) if (mask>>(i-1))&1}
  users={};panels=set();b=B=0
  for j in range(1,t-1):
   chosen=S&{j,j+1}
   b+=len(chosen)==1;B+=len(chosen)==2
   for u in chosen:
    p=2*j+1-u
    if p in (1,t-1):
     assert p not in panels
     panels.add(p);terminal+=1
    else:
     users.setdefault(p,set()).add(u)
  for p,Fam in users.items():
   if len(Fam)==2:
    assert Fam=={p-1,p+1} and p-2>=0 and p+2<=t
    collisions+=1
  M=t-2
  assert b+B<=M and b+2*B<=2*len(S)
  assert M+b+B>=2*b+3*B-M # old d gone
  words+=1
  dd+=B
print("Marked words, double arrays, terminal tests, shared interior",words,dd,terminal,collisions)
# Check the strict comparison and coefficient at rational sample values.
tests=0
for d in range(2,33):
 for g in range(1,d+1):
  for j in range(1,33):
   D,G,R=map(lambda q:F(q,33),(d,g,j))
   assert R*(G*G+1-D*D)-(G*G+R*R-D*D)==(1-R)*(R+D*D-G*G)>0
   tests+=1
print('Terminal comparison identity stress',tests)
