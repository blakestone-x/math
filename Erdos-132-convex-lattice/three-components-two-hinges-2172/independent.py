"""Independent checks for 2172. Finite stress checks supplement the analytic review."""
from itertools import product, permutations
from fractions import Fraction as Q
from math import factorial
edge=lambda a,b: tuple(sorted((a,b)))
ct=[0,0,0]
for word in sorted(set(sum((list(permutations(w)) for w in ('HHR','HHF','HHH')),[]))):
 for rev in product(range(2),repeat=3):
  K=[None]*6;D=set();U=set();hrows=[]
  for j,c in enumerate(word):
   p,q,u,v=[str(j)+a for a in 'pquv']
   d=(j+3*rev[j])%6
   if c=='H':
    K[d]=[p,q];K[(d+3)%6]=[u,v]
    D.update([edge(p,u),edge(q,u),edge(q,v)])
    U.add(edge(p,v));hrows.append(d)
   elif c=='F':
    K[d]=[p,q];K[(d+3)%6]=[u];D.update([edge(p,u),edge(q,u)])
   else:
    K[d]=[q];K[(d+3)%6]=[u];D.add(edge(q,u))
  H=sum(K,[]);n=len(H)
  for j in range(6):U.add(edge(K[j][-1],K[(j+4)%6][0]))
  assert D.isdisjoint(U)
  for x,y in D|U:
   r=(H.index(x)-H.index(y))%n
   assert 3<=r<=n-3
  for j in range(6):
   T,Tp=K[(j-1)%6][-1],K[(j+2)%6][-1]
   R,Rp=K[(j+1)%6][0],K[(j+4)%6][0]
   assert {edge(T,Tp),edge(R,Rp)}<=D
   assert not {edge(l,r) for l in (T,Tp) for r in (R,Rp)}&(D|U)
   ct[1]+=1
   if j in hrows:
    P,L=K[j];A,V=K[(j+3)%6]
    for p,q,u,v,t,tp,r,rp in [(P,L,A,V,T,Tp,R,Rp),(V,A,L,P,Rp,R,Tp,T)]:
     assert {edge(p,u),edge(q,u),edge(q,v)}<=D
     for x,y in [(p,q),(u,v),(t,q),(p,r),(tp,q),(u,r),(t,v),(p,rp),(u,rp)]:
      assert edge(x,y) not in D|U
     assert {edge(q,rp),edge(v,r)}<=U
     ct[2]+=1
  ct[0]+=1
print("signed component words, simultaneous-neighbor checks, hinge frames",*ct)
def cosb(t,n):return sum((-1)**i*t**(2*i)/factorial(2*i) for i in range(n+1))
def sinb(t,n):return sum((-1)**i*t**(2*i+1)/factorial(2*i+1) for i in range(n+1))
def f(s):return Q(str(s))
d1=f(1.0709);p=d1*d1-1
assert p*(6+2*f(1.414))**2>f(3.142)**2*d1*d1 and f(1.414)**2<2
assert p<f(.147)<1-f(.923)**2 and 1+p<2*(1-p)
assert ((f(1.13)**2-1)*(d1-1)+f(1.13)*f(1.733))<2
assert 4*(d1-1)**2<3*f(.082)**2
D=f(1.071)
assert D+2-D*D>f(1.9239)
assert sinb(f(.486),3)>1/(2*D)
assert cosb(f(.326),3)**2>D*D-Q(1,4)
assert f(.486)-f(.326)<f(2.26)*(D-1)
assert f(.4)**2*(1-f(.4)**2/2)>p
for x,y in [(0,.36),(.36,.38),(.38,.39),(.39,.4)]:
 a,b=f(x),f(y)
 v=(3*a/(2*D)+3*a/2-a**3/2-f(.147)/(2*a))/2 if a else Q(0)
 bound=(f(1.9239)-b*b)/(2*D*b*cosb(v,4))
 assert bound>f(2.26)
 print("tilt/sigma on",x,y,">",bound*10000//1,"/10000")
assert 2*(D-1)-(D-1)**2<f(.14)
assert 2-2*f(.14)-f(.14)**2>0
assert f(1.13)**2>f(1.27)
assert (4*f(.27)-f(.27)**2*(D-1))/3>f(.35)
assert 2+Q(7,3)*(D-1)<f(2.17)
assert 4+2*f(.35)-f(2.17)-2>=f(.53)
assert f(1.5)**2*p<Q(1,2) and f(.82)*(1-f(.82))>p
assert f(1.82)/(2*D)>f(.849)
D=f(1.032);p=D*D-1
assert 36*p>(f(3.142)-f(1.698))**2*D*D and p<f(.066)
assert 4/D>f(3.2) and (4/D-f(3.2))**2>f(2.6)**2*p
assert f(3.142)**2<(12*f(3.2))**2*f(.0067)
p=f(.0067)
assert f(.094)**2>f(2.54)*p/2
assert sinb(f(.35)*p,1)>p/(2*f(1.732))
assert 3-p>f(1.72)**2 and 2*(f(1.732)+f(1.72))*f(.15)>1
assert (1+f(1.4)*p)*(1-f(1.2)*p)>1
assert (2+p/2)*(2+f(1.4)*p)-(2-4*p)<2+9*p
assert (1-p)*(1-f(1.2)*p)*f(1.732)*f(6.4)>10 and f(14.6)**2*p<100
assert 2*f(1.13)**2-f(2.071)>f(.482)>(f(2.071)+f(.482))**2*f(.071)
assert f(.384)**2>f(.147)
print("scale, reversed rays, radial equality, shared turn: PASS")
rows=0
for z,fork in [(2,0),(2,1),(3,0)]:
 for u in (range(5) if fork else [0]):
  for i0,i1,i2 in product(range(4),range(4),range(10)):
   if 2*i0+i1>z-2:continue
   i=i0+i1+i2
   for v,o,loss in product(range(z+1),range(4),range(4)):
    for a0 in range(4*o+1):
     minoff=i+fork+2*z+u+1-v-o+loss+a0
     JB=minoff+max(0,2*o-a0)
     assert JB>=i+fork+z+u+1
     assert u+1-JB+2*i1+i2<=-2
     rows+=1
print("pruned reserve tests",rows)
