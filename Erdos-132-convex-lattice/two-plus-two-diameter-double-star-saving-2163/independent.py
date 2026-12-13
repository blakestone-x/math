from fractions import Fraction as F
from itertools import product
def a(t):
 r=t*t
 return ((1-r)/(1+r),2*t/(1+r))
def d2(P,Q):return sum((x-y)**2 for x,y in zip(P,Q))
Q=(0,0);U=(1,0)
def left(t):
 x,y=a(t);return 1-x,y
# Rational normalized angular stress, not whole point-set realizability.
pairs=0;lower=0;upper=0;large=0
for i in range(1,55):
 aa=F(i,100);L=left(aa)
 for j in range(1,i+1):
  bb=F(j,100);W=a(bb); u=d2(L,W)
  if not F(250,293)<u<1:continue
  # all lengths below are in D-normalized coordinates: 1^2=u, d^2=t.
  for c in (101,105,120,145,175,190,208,251):
   B=bb*F(c,100)
   if B>F(11,20):continue
   V=a(B);t=d2(L,V)
   if not (2*u-1<=t<u and d2(V,U)<t): continue
   c1,s1=V;c2,s2=W
   if 4*c1*c1*u<=1:continue
   # additional A with PW=LV: continuity + strict monotonicity on [aa,11/20].
   if d2(left(F(11,20)),W)>=t:continue
   co=c1*c2-s1*s2;si=s1*c2+c1*s2
   x,y=L;X=co*x+si*y,si*x-co*y
   assert d2(X,Q)==d2(L,Q) and d2(X,W)==t and d2(X,V)==u and d2(X,U)<t
   # delta<=p-2w^2 iff 2w^2<=p-delta; p=w^2+sqrt(3)*w
   p=(1-u)/u;z=(1-2*u+t)/(2*u)
   assert z>=0
   if (p-z)**2<=3*z:lower+=1
   else:upper+=1
   pairs+=1;large+=a(aa)[0]**2<=F(3,4)
print("normalized reflected angular inputs",pairs,"lower,upper,large-alpha",lower,upper,large)
assert min(lower,upper,large)>0
T=0;F4=0
for lo,e1,e2,s1,s2,f,b,eta in product(range(2),range(3),range(3),range(2),range(2),range(4),range(5),range(2)):
 if lo:
  if eta:continue
  spare=3+b
 else:
  if eta>b or max(e1+s1,e2+s2)>2:continue
  spare=3+b-s1-s2-eta
 T+=1
 if e1+e2+f-3>spare:
  assert e1+e2+f-3==spare+1 and f==3
  assert ((e1==e2==2) if lo else (e1+s1==e2+s2==2))
  F4+=1
print("pruning/center profiles",T,"residual panel calls",F4)
n=0
for m1,m2,l1,l2,r in product(range(5),range(5),range(2),range(2),range(3)):
 if l1>m1 or l2>m2 or l2+r>m2+1:continue
 base=l1+l2+r;target=1+m1+m2
 choices=[("plain",True),("FSactive",l1+r==0),("EZ",m1>=1 and l1==0),
 ("EX",l2==0 and r<=m2),("E_Q",m1>=1 and l1==0),
 ("E_VQ",m1>=1 and l1+l2==0 and r<=1<=m2),
 ("E_V",m1>=1 and l2==0 and (l1<m1 or r<=m2)),
 ("E_in_V",m1>=1 and l1==0),("E_in_Q",l2==0 and r<=1<=m2),
 ("O+both",m1>=1 and m2>=1 and l1+l2==0 and r<=1),
 ("O+sat",r==0)]
 for name,ok in choices:
  if not ok:continue
  add={'plain':0,'O+sat':F(1,2),'E_VQ':2}.get(name,1)
  assert base+add<=target,(name,m1,m2,l1,l2,r)
  n+=1
print("remaining panel charges",n)
