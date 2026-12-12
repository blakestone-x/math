"""Algebraic finite phase reduction for C9 multiplicity (4,3,1,1)."""
import itertools as it,sympy as s
from collections import Counter,defaultdict
u,v=s.symbols('u v')
K=s.QQ.frac_field(u)
def words(a,b):
 n=a+b; out=set()
 for B in it.combinations(range(n),b):
  w=''.join('B' if i in B else 'A' for i in range(n))
  for i in range(4):
   x,y=w[:i],w[i:]
   out.add(min((x,y),(x[::-1],y[::-1])))
 return sorted(out)
def pref(w):
 r=[(0,0)]
 for k in w:
  a,b=r[-1];r.append((a+(k=='A'),b+(k=='B')))
 return r
def W(w):return [u**i*v**j for i,j in pref(w)]
def star(x):return s.sympify(x).xreplace({u:1/u,v:1/v})
def to_poly(x):
 p=s.Poly(s.together(x).as_numer_denom()[0],u,v,domain=s.QQ)
 return p
def phases(x,y):
 A,B=W(x),W(y);S,T=sum(A),sum(B);ww=-S/T/A[-1];zz=-T/S/B[-1]
 E=[w*T for w in A]+[-w*S for w in B]
 V=[0]
 for w in E[:-1]:V.append(s.expand(V[-1]+w))
 return S,T,ww,zz,V
class Curve:
 def __init__(self,F):
  self.f=s.Poly(F,v,domain=K)
 def reg(self,p):
  return s.Poly(p,v,domain=K)
 def red(self,F):
  a,b=s.cancel(F).as_numer_denom()
  A,B=s.Poly(a,v,domain=K),s.Poly(b,v,domain=K)
  # If denominator is identically zero, the chart has no physical point.
  return self.reg((A*B.invert(self.f)).rem(self.f))
def inspect(a,b,lo=0,hi=None):
 for x,y in words(a,b)[lo:hi]:
  S,T,w,z,V=phases(x,y)
  S1,T1=star(S),star(T)
  H=to_poly(S*S1-T*T1)
  for G,e in H.factor_list()[1]:
   F=G.as_expr()
   if G.degree(v)==0:
    yield (x,y,'vertical',F)
    continue
   if G.degree(u)==0:
    assert F==v*v+v+1
    yield(x,y,'horizontal',F)
    continue
   C=Curve(F)
   try:
    aa=[C.red(t) for t in [u,v,w,z]]
    if len({j.as_expr() for j in aa})!=4:
     yield (x,y,'repeat',F)
     continue
    if any(j.as_expr()==-1 for j in aa):
     yield (x,y,'zero-angle',F)
     continue
    P=[C.red(q/T) for q in V];Q=[C.red(star(q)/T1) for q in V]
   except s.polys.polyerrors.NotInvertible:
    yield(x,y,'undefined',F)
    continue
   D={}
   for i,j in it.combinations(range(9),2):
    d=C.reg(((P[i]-P[j])*(Q[i]-Q[j])).rem(C.f))
    D.setdefault(d.as_expr(),(i,j))
    if not d.as_expr() or (d.as_expr()==1 and j-i not in (1,8)):
     yield (x,y,'zero-distance or unit chord',F)
     break
    pass
   else:
    assert len(D)>=9,(x,y,F,len(D))
    yield(x,y,(C,F),tuple(D.values()))

def exact_vertical(x,y,H):
 if H==u*u+u+1:return 'vertical excluded by aperture'
 H5=u**4+u**3+u**2+u+1
 assert (x,y)==('B','AAAABB') and H==H5
 # On H5 we have S=1+v, T=u**4*v*(1+v), final b=u**4*v**2.
 A,B=W(x),W(y);S,T=sum(A),sum(B)
 assert S==1+v and B[-1]==u**4*v**2
 R=lambda q:s.Poly(q,u,v,domain=s.QQ).rem(s.Poly(H5,u,v,domain=s.QQ)).is_zero
 assert R(T-u**4*v*S)
 # The second singleton step is -T/(S*b)=-1/v, impossible on the physical arc.
 assert R(v*T-S*B[-1])
 return 'vertical excluded by singleton phase'


import sys,operator
q=s.symbols('q')
def tracepoly(P):
 n=P.degree()
 if n%2:return None
 coeff=P.all_coeffs()
 if coeff!=coeff[::-1]:return None
 h=n//2
 prev,s0=s.Integer(2),q
 ans=coeff[h]
 for j in range(1,h+1):
  ans+=coeff[h-j]*s0
  prev,s0=s0,s.expand(q*s0-prev)
 return s.Poly(ans,q,domain=s.QQ)
def eligible(P):
 if P.degree()<=1:return False
 T=tracepoly(P)
 return T is not None and T.count_roots(-2,s.Rational(-7,5))>0
def obj(x,y,B):
 S,T,_,_,V=phases(x,y)
 D=[]
 for i,j in B:
  t=s.expand(V[i]-V[j]);D.append(s.expand(t*star(t)))
 return D
def result(H,F):
 p=s.Poly(H,v,domain=s.QQ.poly_ring(u));q=s.Poly(F,v,domain=s.QQ.poly_ring(u))
 R=p.resultant(q)
 return [x for x,_ in s.Poly(R,u,domain=s.QQ).factor_list()[1] if eligible(x)]

def filt(x,y,H,D):
 S,T,w,z,V=phases(x,y)
 vals=obj(x,y,D)
 C={};ds={}
 def dig(i,j):
  k=i,j
  if k not in ds:
   ds[k]=s.Poly(s.together(vals[i]-vals[j]).as_numer_denom()[0],v,domain=s.QQ.poly_ring(u))
  return ds[k]
 for i,j in it.combinations(range(9),2):
  for R in result(H,dig(i,j).as_expr()):
   C.setdefault(R,set()).add((i,j))
 
 bad=[]
 for f in (S,T,star(S),star(T),u-v,u+1,v+1,v-1):
  bad.append(s.Poly(s.together(f).as_numer_denom()[0],v,domain=s.QQ.poly_ring(u)))
 for a,b in it.combinations((u,v,w,z),2):
  bad.append(s.Poly(s.together(a-b).as_numer_denom()[0],v,domain=s.QQ.poly_ring(u)))
 for f in (w+1,z+1,w-1,z-1):
  bad.append(s.Poly(s.together(f).as_numer_denom()[0],v,domain=s.QQ.poly_ring(u)))

 HH=s.Poly(H,v,domain=s.QQ.poly_ring(u))
 def modular(R,E):
  _,PI=R.clear_denoms()
  _,HI=HH.clear_denoms()
  def integer(F):
   M=[]
   for (i,),qq in F.terms():
    t=s.Poly(qq,u,domain=s.QQ)
    assert all(x.q==1 for x in t.all_coeffs())
    M.append((i,[int(c) for c in t.all_coeffs()]))
   return M
  hi=integer(HI)
  rr=[int(c) for c in PI.all_coeffs()]
  def evalmod(poly,a,p):
   r=0
   for c in poly:r=(r*a+c)%p
   return r
  U={}
  found=0
  for p in s.primerange(17,200):
   if rr[0]%p==0:continue
   for a in range(p):
    if evalmod(rr,a,p)!=0:continue
    def sp(I):
     return s.Poly.from_dict({i:evalmod(t,a,p) for i,t in I},v,modulus=p)
    J=sp(hi)
    if J.degree()!=HH.degree():continue
    J=J.sqf_part()
    def d0(i,j):
     k=i,j
     if k not in U:U[k]=integer(dig(i,j).clear_denoms()[1])
     return sp(U[k])
    L=s.Poly(1,v,modulus=p)
    for i,j in E:L=L.lcm(J.gcd(d0(i,j)))
    if L.degree()==0:return (p,a)
    A=[(L,[])]
    for k in range(len(D)):
     B=[]
     for Q0,rep in A:
      for j in rep:
       G=Q0.gcd(d0(j,k))
       if G.degree()>0:
        B.append((G,rep));Q0=Q0.exquo(G)
        if Q0.degree()==0:break
      if Q0.degree()>0 and len(rep)<8:B.append((Q0,rep+[k]))
     A=B
     if not A:return (p,a)
    found+=1
    if found==3:return None
  return None
 stats=Counter();actual=[]
 for R,E in C.items():
  mod=modular(R,E)
  if mod is not None:stats['modular palette contradiction']+=1;continue
  K=s.QQ.algebraic_field(s.AlgebraicNumber((R.as_expr(),s.Dummy('alpha'))))
  mp=K.mod.to_list(); assert [x/mp[0] for x in mp]==[s.QQ.convert(x) for x in R.monic().all_coeffs()]
  M={}
  def spec(F):
   h={}
   for (i,),b in F.terms():
    F0=s.Poly(b,u,domain=s.QQ).rem(R)
    h[i]=K(F0.all_coeffs())
   return s.Poly.from_dict(h,v,domain=K)
  J=spec(s.Poly(H,v,domain=s.QQ.poly_ring(u))).sqf_part()
  assert J.degree()>0
  for f in bad:
   J=J.exquo(J.gcd(spec(f)))
   if J.degree()==0:break
  if J.degree()==0:stats['invalid phase or denominator']+=1;continue
  # On finite-order u, remove any exact ratio v=±u^j for which all embeddings
  # violate the A,B apertures or the strict weighted angular budget.
  from math import gcd
  ru=s.Poly(u,u,domain=s.QQ)
  r0=s.Poly(1,u,domain=s.QQ); powers=[r0];period=False
  for m in range(1,73):
   r0=(r0*ru).rem(R)
   if r0.degree()==0 and r0.LC()==1:period=True;break
   powers.append(r0)
  if period:
   assert R==s.Poly(s.cyclotomic_poly(m,u),u,domain=s.QQ).monic()
   allowed=[k for k in range(m) if gcd(k,m)==1 and 3*m<8*k<4*m]
   U=s.Poly(v,v,domain=K)
   for j,r0 in enumerate(powers):
    for sign in (1,-1):
     ph=0 if sign==1 else m
     def compatible(k):
      q=(2*k*j+ph)%(2*m)
      # arg(v)/(2 pi)=q/(2m), A/pi=1-2k/m, B/pi=1-q/m.
      return 2*m<3*q<3*m and 8*k+3*q>6*m
     if not any(compatible(k) for k in allowed):
      T0=U-s.Poly.from_dict({0:K((sign*r0).all_coeffs())},v,domain=K)
      J=J.exquo(J.gcd(T0))
      if J.degree()==0:break
    if J.degree()==0:break
  if J.degree()==0:stats['cyclotomic aperture']+=1;continue
  L=s.Poly(1,v,domain=K)
  for i,j in E:
   K0=J.gcd(spec(dig(i,j)));L=L.lcm(K0)
  if L.degree()==0:stats['no collision on valid phase']+=1;continue
  A=[(L,[])]
  def diff(i,j):
   key=i,j
   if key not in M:M[key]=spec(dig(i,j))
   return M[key]
  for k in range(len(D)):
   B=[]
   for Q0,rep in A:
    for j in rep:
     G=Q0.gcd(diff(j,k))
     if G.degree()>0:
      B.append((G,rep))
      Q0=Q0.exquo(G)
      if Q0.degree()==0:break
    if Q0.degree()>0 and len(rep)<8:B.append((Q0,rep+[k]))
   A=B
   if not A:break
  if A:
   actual.append((R,[(Q0.degree(),len(rep),Q0.as_expr()) for Q0,rep in A]))
  else:stats['more than eight labels']+=1
 print('factor',x or '-',y,'labels',len(D),'phase candidates',len(C),'residual',len(actual),sorted(stats.items()),flush=True)
 return actual

lo,hi=(int(sys.argv[1]),int(sys.argv[2]))
assert 0<=lo<hi<=len(words(4,3))==76
SCOUNT=Counter();res=[]
for x,y,k,Q0 in inspect(4,3,lo,hi):
 if isinstance(k,str):
  SCOUNT[exact_vertical(x,y,Q0) if k=='vertical' else k]+=1;continue
 C,H=k
 R=filt(x,y,H,Q0)
 SCOUNT['formal projected']+=1
 if R:
  res.append((x,y,str(H)))
  for P,E in R:print('residue',P.as_expr(),E,flush=True)
print('range',lo,hi,'counts',sorted(SCOUNT.items()),'residual charts',len(res),flush=True)
