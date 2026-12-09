import sympy as s,itertools as I
from collections import Counter
u,v,w=s.symbols('u v w')
def words():
  ans=set()
  for a in I.combinations(range(8),3):
    for b in I.combinations(set(range(8))-set(a),3):
      z=''.join('A' if i in a else 'B' if i in b else 'C' for i in range(8))
      r=z.translate(str.maketrans('AB','BA'))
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

WIT={
 'ABACBACB': (23,2,8,(18,20)),
 'ABBAACBC': (23,1,3,(15,22)),
 'ABBABCAC': (23,1,3,(22,)),
 'ABBACBAC': (23,2,3,(8,21)),
 'ABBBAACC': (31,1,7,(5,25)),
 'CAABABBC': (31,2,11,(16,27)),
 'CAABBABC': (23,1,3,(17,22)),
}
def label_count(x,p,a,b,c):
 S={'A':a,'B':b,'C':c}
 U=[0];V=[0];f=g=1
 for t in x:
  U.append((U[-1]+f)%p);V.append((V[-1]+g)%p)
  r=S[t];f=f*r%p;g=g*pow(r,-1,p)%p
 return len({(U[i]-U[j])*(V[i]-V[j])%p for i,j in I.combinations(range(9),2)})
DIRECT=(u-v,u*v+1,u*v-1,u**2*v+1,u*v**2+1,u**2*v**2+u*v+1,u**2*v**2-u*v+1,
        u*v+v+1,u**2*v+u*v**2+2*u*v+u+v,2*u*v+u+v+2)
seen=set()
A=Counter();B=Counter();Y=Counter();J0=Counter()
for x in words():
 P=norm(x);P0=P;Q=norm(x[::-1]);G=s.gcd(P,Q)
 if G.total_degree()>0:
  assert x=='ABCABCAB' and G.as_expr()==u**2*v**2*w**2+u*v*w+1
  A['shared factor word']+=1; print('shared',x,G.as_expr(),flush=True)
  P=P.exquo(G);Q=Q.exquo(G)
 if not P.total_degree() or not Q.total_degree():
  A['zero quotient word']+=1
  continue
 A['coprime chart']+=1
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
   if J.degree(u)>2:print('vertical high',x,j,flush=True)
   continue
  H=norm_h(j)
  pl,ql=[[q.rem(H) for q in row] for row in (pp,qq)]
  dd=[(ql[2]*pl[i]-pl[2]*ql[i]).rem(H) for i in (0,1)]
  if any(dd):
   if dd[1]:
    A['rational phase']+=1
   else:
    A['constant obstruction']+=1;print('constant obstruction',x,j,flush=True)
   continue
  A['proportional quadratic or linear']+=1
  J0[str(j)]+=1
  if j in DIRECT:A['proportional elementary forbidden']+=1
  else:
   assert x not in seen and J.content()==1
   p,a,b,roots=WIT[x];seen.add(x)
   assert s.isprime(p) and 0<a<p and 0<b<p
   assert int(j.subs({u:a,v:b}))%p==0
   z=s.Poly(P0.as_expr().subs({u:a,v:b}),w,modulus=p)
   assert z.degree()==2 and z.TC()!=0
   assert tuple(c for c in range(1,p) if z.eval(c)==0)==roots and len(roots) in (1,2)
   sizes=tuple(label_count(x,p,a,b,c) for c in roots)
   assert min(sizes)>=9
   A['proportional good fiber']+=1
   print('branch witness',x,j,p,a,b,roots,sizes,flush=True)
print('words',len(words()))
print('counts',sorted(A.items()))
print('horizontal',sorted(B.items()))
print('vertical',sorted(Y.items()))
print('proportional',sorted(J0.items()))

assert seen==WIT.keys()
assert len(words())==148
assert A==Counter({'coprime chart':148,'proportional quadratic or linear':46,'rational phase':150,
 'shared factor word':1,'proportional elementary forbidden':39,'proportional good fiber':7}),A
assert B==Counter({'v':124,'v + 1':1,'v**2 + v + 1':9}),B
assert Y==Counter({'u':113,'u + 1':20,'u**2 + 1':2,'u**2 + u + 1':11}),Y
