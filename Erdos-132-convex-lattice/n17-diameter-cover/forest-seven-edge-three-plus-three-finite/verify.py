from collections import Counter, defaultdict
import sympy as S
from itertools import product, combinations
z,w=S.symbols('z w')
def sw(s):return s.translate(str.maketrans("LR","RL"))
def shapes():
 for r in map(''.join,product("LR",repeat=6)):
  if "LLL" in r or "RRR" in r:continue
  for e in combinations(range(6),3):
   s=tuple(5-i for i in reversed(e))
   co=lambda a:tuple(j for j in range(6) if j not in a)
   forms=[(v,t) for v,l in [(r,e),(sw(r),e),(r[::-1],s),(sw(r[::-1]),s)] for t in (l,co(l))]
   if (r,e)!=min(forms):continue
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
   val.add(S.Poly(S.expand(z**3*w**3*d*d.xreplace({z:1/z,w:1/w})),z,w,domain='QQ'))
 return sorted(val,key=lambda f:(f.total_degree(),len(f.terms()),tuple(f.terms())))

counts=Counter()
exceptional=defaultdict(list)
curves=defaultdict(list)
degreebound=0
unit=S.Poly(z**3*w**3,z,w,domain='QQ')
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

assert counts['marked']==75 and counts['trivial']==262 and counts['unit or zero']==791
assert counts['unit or zero curves']==77 and counts['finite charts']==1654 and counts['unresolved curves']==4
assert degreebound==3464208
assert dict(exceptional)=={
 'w**4*z**4 + w**3*z**3 + w**2*z**2 + w*z + 1':[('LRLRLR',(0,2,4),7)],
 'w**4*z**4 - w**3*z**3 + w**2*z**2 - w*z + 1':[('LRRLLR',(0,2,4),8)],
 'w*z - 1':[('LRLRLR',(0,2,4),7),('LRRLLR',(0,3,4),8)]}
print('core census:',dict(sorted(counts.items())))
for g,rows in sorted(exceptional.items()):print('nonfinite core charts:',g,rows)
print('core finite-chart degree cap:',degreebound)



# Full-palette periodic chart mark (0,2,4) of LRRLLR, alpha+beta=pi/5.
# Coordinate scaling a=P+conj(P), b=P-conj(P) uses Q(a,b)=a^2-b^2.
p=101;eta=6;t=18
assert S.isprime(p) and eta and t and (eta**4-eta**3+eta**2-eta+1)%p==0
assert (4*eta**3-3*eta**2+2*eta-1)%p
v=eta*pow(t,-1,p)%p
A=[0]; B=[1]; C=[0]; D=[1]; U=V=1
for j,c in enumerate('LRRLLR'):
 g=(v if j in (0,2,4) else t)
 T=U*g%p;W=V*pow(g,-1,p)%p
 if c=='L':
  A.append((A[-1]+U-T)%p); C.append((C[-1]+V-W)%p)
 else:
  B.append((B[-1]+T-U)%p); D.append((D[-1]+W-V)%p)
 U,V=T,W
X=[((a+b)%p,(a-b)%p) for a,b in zip(A+B,C+D)]
assert len(set(X))==8
def Q(a):return (a[0]**2-a[1]**2)%p
def sq(a,b):return Q((a[0]-b[0],a[1]-b[1]))
L={sq(a,b) for j,a in enumerate(X) for b in X[:j]}
assert len(L)==8 and 4 in L and 0 not in L
L.remove(4)
assert sorted(L)==[3,17,48,62,84,85,97]
I=(1,2,3)
a,b,c=[X[j] for j in I]
row=lambda x:(2*(a[0]-x[0]),-2*(a[1]-x[1]))
aa,ab=row(b);ba,bb=row(c);delta=(aa*bb-ab*ba)%p
assert delta
di=pow(delta,-1,p)
stats=Counter(); survivors=[]
for l0,l1,l2 in product(sorted(L),repeat=3):
 s=l1-l0-Q(b)+Q(a);r=l2-l0-Q(c)+Q(a)
 q=((bb*s-ab*r)*di%p,(aa*r-ba*s)*di%p)
 if sq(q,a)!=l0:
  stats['first radius guard']+=1
 elif q in X:
  stats['anchor identity']+=1
 elif any(sq(q,v) not in L for v in X):
  stats['full palette guard']+=1
 else:
  stats['retained recipe']+=1
  survivors.append(((l0,l1,l2),q))
assert stats==Counter({'first radius guard':341,'anchor identity':1,'retained recipe':1})
assert survivors==[((85,84,48),(35,57))]
print('periodic exterior check:',(p,eta,t),'anchors',I,'determinant',delta,'palette',sorted(L))
print('periodic exterior recipes:',dict(sorted(stats.items())),'retained',survivors)
assert sum(stats.values())==343
# At least 6 different actual outside points require 5 guarded recipes.
# Count roots with recipe multiplicity. All 36 palette/zero collisions and
# the determinant norm are included as conservative exceptional phases.
curve_cap=(12*stats['first radius guard'])//5+36*4+16
assert curve_cap==978 and degreebound+curve_cap==3465186
print('periodic finite cap:',curve_cap)
print('combined N17 normalized phase cap:',degreebound+curve_cap)
