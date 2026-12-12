import sympy as s,itertools as I
from collections import Counter
u,v,w=s.symbols('u v w')
def words():
  ans=set()
  for b in I.combinations(range(8),2):
    for c in I.combinations(set(range(8))-set(b),2):
      z=''.join('B' if i in b else 'C' if i in c else 'A' for i in range(8))
      r=z.translate(str.maketrans('BC','CB'))
      ans.add(min(z,r,z[::-1],r[::-1]))
  return sorted(ans)
def pref(x):
  z=s.Integer(1);V=[z]
  for y in x:
    z*=dict(A=u,B=v,C=w)[y];V.append(z)
  return V
def norm(x):return s.Poly(sum(pref(x)),w,v,u,domain=s.QQ)

K=s.QQ.frac_field(u)
def norm_h(a):return s.Poly(a,v,domain=K)
A=Counter();B=Counter();Y=Counter();Z=Counter()
for x in words():
 P=norm(x);Q=norm(x[::-1]);G=s.gcd(P,Q)
 if G.total_degree()>0:
  assert P==Q==G.monic()
  A['palindrome']+=1;print('palindrome',x)
  continue
 A['nonreflected']+=1
 R=s.Poly(s.resultant(P.as_expr(),Q.as_expr(),w),u,v,domain=s.QQ)
 assert not R.is_zero
 lp=s.Poly(P.as_expr(),w,domain=s.QQ[u,v]);lq=s.Poly(Q.as_expr(),w,domain=s.QQ[u,v])
 pp=[norm_h(lp.nth(i)) for i in range(3)];qq=[norm_h(lq.nth(i)) for i in range(3)]
 for J,k in R.factor_list()[1]:
  j=J.as_expr()
  if J.degree(u)==0:
   B[str(j)]+=1;continue
  if J.degree(v)==0:
   Y[str(j)]+=1
   if J.degree(u)==4:
    Phi=u**4+u**3+u**2+u+1
    assert j==Phi
    c=1+u+u**2
    explicit={'AAAABCBC':u**4*v*(1+w)*(1+v*w),
      'AAABCBCA':u**3*(1+v*w)*(v+(1+u)*v*w-u),
      'AABCBCAA':u**2*(1+v*w)*(v+c*v*w+1-c)}
    M=lambda z:s.Poly(z,u,v,w,domain=s.QQ)
    assert M(P.as_expr()-explicit[x]).rem(M(Phi)).is_zero
    print('vertical Phi5',x)
   continue
  H=norm_h(j)
  pl,ql=[[q.rem(H) for q in row] for row in (pp,qq)]
  if not any(pl):
   A['zero block component']+=1;print('zero coefficients',x,j);continue
  dd=[(ql[2]*pl[i]-pl[2]*ql[i]).rem(H) for i in (0,1)]
  if any(dd):
   if dd[1]:
    A['rational phase']+=1
   else:
    A['constant obstruction']+=1;print('constant obstruction',x,j)
   continue
  A['proportional quadratic or linear']+=1
  if j not in (u-v,u*v+1,u**2*v+1,u**2*v**2+u*v+1):
   if x in ('ABBAACAC','BAABACAC'):
    tail=u**3*v**2*(1+w)*(1+u*w)
   else:
    assert x=='BAAABACC'
    tail=u**4*v**2*(1+w+w*w)
   assert s.expand(P.as_expr()-j-tail)==0
  print('proportional',x,(J.degree(u),J.degree(v)),j)
print('counts',sorted(A.items()))
print('horizontal',sorted(B.items()))
print('vertical',sorted(Y.items()))

assert A==Counter({'palindrome':6,'nonreflected':108,'proportional quadratic or linear':15,'rational phase':131}),A
assert B==Counter({'v':70,'v + 1':3,'v**2 + v + 1':3}),B
assert Y==Counter({'u':83,'u + 1':20,'u**2 + 1':2,'u**2 + u + 1':17,'u**4 + u**3 + u**2 + u + 1':3}),Y
