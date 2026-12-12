from collections import Counter, defaultdict
import sympy as S
from itertools import product, combinations
z,w=S.symbols('z w')
def sw(s):return s.translate(str.maketrans("LR","RL"))
def shapes():
 for r in map(''.join,product("LR",repeat=6)):
  if "LLL" in r or "RRR" in r:continue
  for e in combinations(range(6),2):
   s=tuple(5-i for i in reversed(e))
   if (r,e) != min((r,e),(sw(r),e),(r[::-1],s),(sw(r[::-1]),s)):continue
   yield r,e
def polys(word,q):
 A=[0];B=[1]; V=1
 for j,c in enumerate(word):
  U=V;V=V*(w if j in q else z)
  if c=='L':A.append(S.expand(A[-1]+U-V))
  else:B.append(S.expand(B[-1]+V-U))
 X=A+B
 val=set()
 for j,p in enumerate(X):
  for q in X[j+1:]:
   d=S.sympify(p-q)
   val.add(S.Poly(S.expand(z**4*w**2*d*d.xreplace({z:1/z,w:1/w})),z,w,domain='QQ'))
 return sorted(val,key=lambda f:(f.total_degree(),len(f.terms()),tuple(f.terms())))

counts=Counter()
exceptional=defaultdict(list)
curves=defaultdict(list)
degreebound=0
unit=S.Poly(z**4*w**2,z,w,domain='QQ')
trivial={z-1,w-1,z+1,w+1,z-w}
for W,k in shapes():
 c=polys(W,k);counts['marked']+=1;counts['formal '+str(len(c))]+=1
 assert len(c)>=9 and unit in c
 fs=set()
 for j in range(9):
  for i in range(j):
   for f,m in S.factor_list(c[j]-c[i])[1]:
    f=f.monic()
    if f.as_expr() not in (z,w):fs.add(f)
 for f in sorted(fs,key=lambda f:tuple(f.terms())):
  if f.as_expr() in trivial:counts['trivial']+=1;continue
  R={}
  lead=tuple(f.LM(order='lex'))
  for g in c:
   [a],r=S.reduced(g,[f],order='lex')
   assert g==a*f+r
   assert r.is_zero or all(not all(i>=j for i,j in zip(m,lead)) for m,_ in r.terms())
   R[g]=r
  extra=any(g!=unit and R[g]==R[unit] for g in c)
  zero=any(r.is_zero for r in R.values())
  rcount=len(set(R.values()))
  if extra or zero:
   counts['unit or zero']+=1
   if rcount<=8:counts['unit or zero curves']+=1
   continue
  if rcount<=8:
   exceptional[str(f.as_expr())].append((W,k,rcount))
   counts['unresolved curves']+=1
   continue
  counts['finite charts']+=1
  degreebound+=36*f.total_degree()*12

assert counts['marked']==105 and counts['trivial']==374 and counts['unit or zero']==1072
assert counts['unit or zero curves']==120 and counts['finite charts']==2307 and counts['unresolved curves']==6
assert degreebound==4879872
assert dict(exceptional)=={
 'w**2*z**4 + w*z**2 + 1':[('LRLLRL',(1,4),8)],
 'w**2*z**4 - w*z**2 + 1':[('LRLRLR',(0,3),7),('LRLRLR',(1,4),7)],
 'w*z - 1':[('LLRRLL',(2,3),8)],
 'w*z**2 - 1':[('LLRRLL',(1,4),8),('LRLLRL',(1,4),8)]}
print('core census:',dict(sorted(counts.items())))
for g,rows in sorted(exceptional.items()):print('nonfinite core charts:',g,rows)
print('core finite-chart degree cap:',degreebound)



from sympy import QQ
from sympy.polys.fields import field
F,z=field('t',QQ)
zero=(F.zero,F.zero);one=(F.one,F.zero);eta=(F.zero,F.one);Z=(z,F.zero)
def add(x,y,s=1):return tuple(a+s*b for a,b in zip(x,y))
def mul(x,y):
 a,b=x;c,d=y
 return (a*c-b*d,a*d+b*c+b*d)
def scale(x,s):return tuple(s*a for a in x)
def inv(x):
 a,b=x;D=a*a+a*b+b*b
 return ((a+b)/D,-b/D)
def coord(k):
 A=[zero];B=[one];C=[zero];D=[one];u=v=one
 W=mul(eta,(z**-2,F.zero))
 for j,c in enumerate("LRLRLR"):
  s=W if j in k else Z
  x=mul(u,s);y=mul(v,inv(s))
  if c=='L':
   A.append(add(A[-1],add(u,x,-1)));C.append(add(C[-1],add(v,y,-1)))
  else:
   B.append(add(B[-1],add(x,u,-1)));D.append(add(D[-1],add(y,v,-1)))
  u=x;v=y
 return [(add(a,b),add(a,b,-1)) for a,b in zip(A+B,C+D)]
def norm(q):return add(mul(q[0],q[0]),mul(q[1],q[1]),-1)
def dist(a,b):return norm(tuple(add(x,y,-1) for x,y in zip(a,b)))
def modval(g):
 def poly(f):
  return sum(int(a.numerator)*pow(int(a.denominator),-1,103)*pow(2,k[0],103) for k,a in f.items())%103
 a=poly(g.numer);b=poly(g.denom)
 return a*pow(b,-1,103)%103
def ev(X):return (modval(X[0])+47*modval(X[1]))%103
def point(u,v,r,l0,l1,l2):
 row=lambda q:(scale(add(u[0],q[0],-1),2),scale(add(u[1],q[1],-1),-2))
 A,B=row(v);C,D=row(r);dt=add(mul(A,D),mul(B,C),-1);dt=inv(dt)
 e=add(add(l1,l0,-1),add(norm(u),norm(v),-1));g=add(add(l2,l0,-1),add(norm(u),norm(r),-1))
 return (mul(add(mul(D,e),mul(B,g),-1),dt),mul(add(mul(A,g),mul(C,e),-1),dt))


# Coefficient-field residues in F_103: eta=47, z=2.  The symbolic quotient
# above is Q(t)[eta]/(eta^2-eta+1), with bare coefficient-pair arithmetic.
p=103
assert S.isprime(p) and (47**2-47+1)%p==0 and (2*47-1)%p
repcounts=[]
for k in [(0,3),(1,4)]:
 Q=coord(k)
 L={dist(a,b) for j,a in enumerate(Q) for b in Q[:j]}
 assert len(L)==7 and scale(one,4) in L and zero not in L
 L0={ev(q):q for q in L}
 assert len(L0)==7 and 4 in L0 and 0 not in L0
 del L0[4]
 Lr=sorted(L0)
 R=[tuple(ev(a) for a in r) for r in Q]
 assert len(set(R))==8
 anchors=0; first_guards=0; reject=0; lifts=[]
 Nr=lambda r:(r[0]**2-r[1]**2)%p
 Dr=lambda r,s:Nr((r[0]-s[0],r[1]-s[1]))
 for i,j,h in combinations(range(5),3):
  u,v,s=R[i],R[j],R[h]
  row=lambda q:(2*(u[0]-q[0]),-2*(u[1]-q[1]))
  a,b=row(v);c,d=row(s)
  dt=(a*d-b*c)%p
  assert dt
  di=pow(dt,-1,p)
  for l0,l1,l2 in (*product(Lr,repeat=3),(0,0,0)):
   e=l1-l0-Nr(v)+Nr(u);g=l2-l0-Nr(s)+Nr(u)
   X=((d*e-b*g)*di%p,(a*g-c*e)*di%p)
   if l0 and Dr(X,u)!=l0:
    # The two subtracted equations do not enforce the first circle.
    # A nonzero residue certifies a genuine first-radius guard, even
    # if the residue coordinates happen to be those of an anchor.
    first_guards+=1;continue
   if X in R:
    # For known radii all three circles now match at the sample.
    # For the equal-radius recipe only equality is required.
    anchors+=1;continue
   if len({Dr(X,r) for r in R}-L0.keys())>=2:
    reject+=1;continue
   known=[L0[l] for l in (l0,l1,l2)] if l0 else [zero]*3
   Y=point(Q[i],Q[j],Q[h],*known)
   assert tuple(ev(a) for a in Y)==X
   contacts=tuple(n for n,q in enumerate(Q) if dist(Y,q)==scale(one,4))
   assert contacts==(0,7)
   lifts.append(Y)
 assert (anchors,first_guards,reject,len(lifts),len(set(lifts)))==((16,2118,32,4,1) if k==(0,3) else (16,2117,33,4,1))
 repcounts.append((first_guards,reject))
 print('periodic exterior census:',k,'modulus',p,'eta=47, z=2',
       'palette',Lr,'anchor',anchors,'first-radius guards',first_guards,'other guards',reject,
       'forced-unit recipes',len(lifts),'distinct unit-contact point',len(set(lifts)))
# Count guard roots with recipe multiplicity, then divide by six.  Add all
# zero/palette collisions and all ten determinant norms conservatively.
caps=[28*16+10*32+(a*48+b*13*48)//6 for a,b in repcounts]
assert caps==[21040,21136] and degreebound+sum(caps)==4922048
print('periodic finite caps:',caps)
print('combined N17 normalized phase cap:',degreebound+sum(caps))
