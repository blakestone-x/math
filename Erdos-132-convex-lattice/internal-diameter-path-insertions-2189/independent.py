"""2189 V2 independent checks; area of validity rests on the analytic proof."""
from fractions import Fraction as F
from itertools import combinations
def e(t): return ((1-t*t)/(1+t*t),2*t/(1+t*t))
def sub(p,q): return (p[0]-q[0],p[1]-q[1])
def mul(p,q): return (p[0]*q[0]-p[1]*q[1],p[0]*q[1]+p[1]*q[0])
def sq(p,q): return sum(x*x for x in sub(p,q))
U=(0,0);P=(1,0);L=e(F(1,20));Q=e(F(2,25));W=sub(P,e(-F(1,25)));V=sub(Q,mul(Q,e(F(3,25))))
z=sq(W,L)
D2=1/z;d2=sq(W,Q)/z
pts={'U':U,'P':P,'L':L,'Q':Q,'W':W,'V':V}
def shift(p,q):return ((p[0]+q[0])/2,(p[1]+q[1])/2)
c=(1,0)
for j in [55,90,140]:
 u=e(F(j,100))
 pair=shift(c,u),shift(c,(-u[0],-u[1]))
 pts[f'a{j}'],pts[f'b{j}']=pair
# This local geometry is a stress test only, not unit rich.
actual={(i,j):sq(pts[i],pts[j])/z for i,j in combinations(pts,2)}
assert len(pts)==12 and len(actual)==66 and min(actual.values())>0
assert D2>1>d2 and D2+d2>=2
assert sorted(set(actual.values()), reverse=True)[:3]==[D2,F(1),d2]
assert [e for e,q in actual.items() if q==D2]==[
 ('U','P'),('U','L'),('U','Q'),('P','W'),('Q','V'),
 ('a55','b55'),('a90','b90'),('a140','b140')]
assert actual['L','W']==1 and actual['Q','W']==d2
print("Equality-diagonal h=4 stress, 66 distances (not unit rich):",D2,d2)
# Projective-turn, projection, seam, threshold guards
D=F(1045,1000)
rt=F(14142,10000)
p=D*D-1
assert rt*rt<2 and (8+2*rt)**2*p>F(22,7)**2*D*D
assert p<F(93,1000)
c=F(995,1000)
assert 1-F(93,1000)**2>c*c
assert F(1093,1000)<c*F(11,10)
assert c/(2*D*F(11,10))>F(43,100)
assert 1-F(67,100)**2>F(74,100)**2
assert 1-D*D*F(67,100)**2>F(71,100)**2
assert 1/F(145,100)<F(70,100)
assert D*F(70,100)*F(11,10)/c<F(81,100)
assert 1/(2*D*F(81,100))>F(59,100)
R=F(1732,1000)
assert R*R<3 and (2-R)/R<F(16,100)
assert 1-2*F(172,1000)/3>F(88,100)
assert F(1084,1000)**2<1+F(1084,1000)
print("Two-sine and angular/seam constants: PASS")
# Exhaust all marked independent path words through 21 vertices.
# Count support conflicts at distance two separately: a support can
# coincide then but direction slots differ and the two-sine test applies.
cnt=over=term=0
for t in range(4,21):
 for r in range(1,(t-2)//2+1):
  for S in combinations(range(2,t-1),r):
   if any(j-i<2 for i,j in zip(S,S[1:])):continue
   cnt+=1
   centers=set(); slots=set(); users={}; terminals=set()
   for u in S:
    for eps in [-1,1]:
     p=u+eps; q=u-eps
     edge=min(u,p)
     assert edge in range(1,t-1) and edge not in centers
     centers.add(edge)
     assert (p,q) not in slots
     slots.add((p,q))
     users.setdefault(p,set()).add(u)
     if p in (1,t-1):
      assert p not in terminals
      terminals.add(p);term+=1
   assert len(centers)==len(slots)==2*r
   for support,pivots in users.items():
    if len(pivots)>1:
     assert pivots=={support-1,support+1}
     over+=1
print("Independent path words, double supports, terminal checks:",cnt,over,term)
for k in range(1,1001):
 for b in range(3):
  assert 2+b*min(k,2)-b<=2*k-2*max(k-2,0)
for j in range(15):
 h,r,M,c,s,j0,eps,i,o,l,g,e,a,v=[int(t==j) for t in range(14)]
 L=h-r+M
 n=2*h+L+c+s+j0+eps+i
 unit=2*h+c+o-l-g-2*e-a+s+2*j0+2*eps+v
 extra=c-o+a+2*i+g+2*e+2*r+4*(h-r)+3*M-v+s
 assert unit+extra==2*n+M-l
print("Insertion and affine raw retained ledger: PASS")
