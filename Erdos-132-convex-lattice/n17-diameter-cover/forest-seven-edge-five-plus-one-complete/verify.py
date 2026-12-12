from collections import Counter
import sympy as S
from sympy.polys.polyclasses import ANP
from itertools import product
z,w=S.symbols('z w')
def sw(s):return s.translate(str.maketrans("LR","RL"))
def shapes():
 for r in map(''.join,product("LR",repeat=6)):
  if "LLL" in r or "RRR" in r:continue
  for e in range(6):
   if (r,e) != min((r,e),(sw(r),e),(r[::-1],5-e),(sw(r[::-1]),5-e)):continue
   yield r,e
def polys(word,q):
 A=[0];B=[1]; V=1
 for j,c in enumerate(word):
  U=V;V=V*(w if j==q else z)
  if c=='L':A.append(S.expand(A[-1]+U-V))
  else:B.append(S.expand(B[-1]+V-U))
 X=A+B
 val=set()
 for j,p in enumerate(X):
  for q in X[j+1:]:
   d=S.sympify(p-q)
   val.add(S.Poly(S.expand(z**5*w*d*d.xreplace({z:1/z,w:1/w})),z,w,domain='QQ'))
 return sorted(val,key=lambda f:(f.total_degree(),len(f.terms()),tuple(f.terms())))

from functools import lru_cache
Z=S.Poly(z,z,domain='QQ')
zero=Z*0
def coeff(f):
    d={}
    for (i,j),b in f.terms():
        d.setdefault(j,{})[(i,)]=b
    mi=min(d)
    return tuple(S.Poly.from_dict(d.get(j,{}),z,domain='QQ') for j in range(mi,max(d)+1))
@lru_cache(None)
def coeffdiff(f,g):
    q=f-g
    if q.is_zero: return (zero,)
    l=min(i for (i,j),b in q.terms())
    m=min(j for (i,j),b in q.terms())
    h=S.Poly.from_dict({(i-l,j-m):a for (i,j),a in q.terms()},z,w,domain='QQ').monic()
    return coeff(h)
@lru_cache(None)
def result(q,p):
    r=len(q)-1;s=len(p)-1
    if not r and not s:return S.gcd(q[0],p[0])
    if not r:return q[0]
    if not s:return p[0]
    if r>s:return result(p,q)
    if r==1 and s==1:return q[1]*p[0]-p[1]*q[0]
    if r==1 and s==2:
        b,a=q; f,e,d=p
        return d*b*b-e*b*a+f*a*a
    if r==2 and s==2:
        c,b,a=q; f,e,d=p
        return (a*f-c*d)**2-(a*e-b*d)*(b*f-c*e)
    raise AssertionError((r,s))

@lru_cache(None)
def unitfac(h):
    assert not h.is_zero, h
    if h.degree()==0:return ()
    out=[]
    gold=Z**2-Z-1
    for f,m in S.factor_list(h)[1]:
        f=f.monic();c=f.all_coeffs()
        if f.degree()%2 or c!=c[::-1]:continue
        n=f.degree()//2
        T0=2+zero;T1=Z
        G=zero+c[n]
        for j in range(1,n+1):
            G+=c[n-j]*T1;T0,T1=T1,Z*T1-T0
        if G==gold:continue
        if not G.count_roots(S.Rational(809,500),2):continue
        allowed=False
        for (a,b),e in G.intervals(inf=S.Rational(809,500),sup=2):
            while a<b and gold.eval(a)<0<gold.eval(b):
                mid=(a+b)/2
                if not G.eval(mid):a=b=mid
                elif G.eval(a)*G.eval(mid)<0:b=mid
                else:a=mid
            if gold.eval(a)>0 or gold.eval(b)>0:allowed=True
        if allowed:out.append(f)
    return tuple(out)
@lru_cache(None)
def divides(P,r):return r.rem(P).is_zero
def rank_filter(fz,reps,out):
 if len(fz)==1:return out
 n=len(reps); rel=[]
 for j in range(n):
  for i in range(j):
   q=coeffdiff(reps[j],reps[i]); r=result(fz,q).monic()
   if r.degree()>0:rel.append((i,j,r))
 live=set()
 for P in out:
  q=list(range(n))
  def find(i):
   while i!=q[i]:i=q[i]
   return i
  for i,j,r in rel:
   if divides(P,r):
    a,b=find(i),find(j)
    if a!=b:q[a]=b
  if len({find(i) for i in range(n)})<=8:live.add(P)
 return live


class Quotient:
 def __init__(self,P):
  self.mod=P.monic().rep.to_list()
  self.zero=self.make([]);self.one=self.make([1]);self.unit=self.make([1,0])
  assert self.unit.to_list()==[1,0] and self.unit.mod_to_list()==self.mod
 def make(self,cs):
  return ANP([S.QQ.convert(c) for c in cs],self.mod,S.QQ)
 def convert(self,a):return self.make([a])
@lru_cache(None)
def field(P):return Quotient(P)
@lru_cache(None)
def powers(P):
 K=field(P);return [K.unit**i for i in range(15)]
def tr(a):
 while a and not a[-1]:a.pop()
 return tuple(a)
@lru_cache(None)
def atz(P,g):
 K=field(P); c=[K.zero]*(g.degree(w)+1); U=powers(P)
 for (i,j),a in g.terms():
  c[j]+=U[i]*K.convert(a)
 return tr(c)
def ap(a,b,s=1):
 if not a and not b:return ()
 q=next(iter(a or b));zero=q-q
 out=list(a)+[zero]*max(0,len(b)-len(a))
 for j in range(len(b)):out[j]=out[j]+b[j] if s==1 else out[j]-b[j]
 return tr(out)
def rp(a,b):
 if len(a)<len(b):return a
 a=list(a)
 while len(a)>=len(b):
  z=a[-1]/b[-1];n=len(a)-len(b)
  for j,t in enumerate(b):a[n+j]-=z*t
  while a and not a[-1]:a.pop()
 return tuple(a)
def mp(a):
 if not a:return a
 return tuple(v/a[-1] for v in a)
def gp(a,b):
 while b:a,b=b,rp(a,b)
 return mp(a)
def iv(D,a,empty):
 v=empty
 for t in reversed(D):v=v*a+t
 return v
def field_phase(P,F,c):
 K=field(P);f=atz(P,F);dk=[atz(P,g) for g in c];d=list(dict.fromkeys(dk))
 unit_poly=S.Poly(z**5*w,z,w,domain='QQ')
 unit=atz(P,unit_poly)
 invZ=K.one/K.unit
 def star(a):
  t=K.zero
  for e in a.to_list():t=t*invZ+K.convert(e)
  return t
 invalid=[K.zero,K.one,-K.one,K.unit,K.one/K.unit]
 seen=set();out=set()
 def rec(f):
  if len(f)<2:return
  f=mp(f)
  if f in seen:return
  seen.add(f)
  if len(f)==2:
   v=-f[0]
   if v in invalid:return
   a=iv(unit,v,K.zero)
   if not a:return
   V=[iv(q,v,K.zero) for q in dk]
   if K.zero in V or V.count(a)>1:return
   if len(set(V))<=8:out.add(f)
   return
  U=gp(f,tr([star(q) for q in reversed(f)]))
  if len(U)<len(f):rec(U);return
  for b in invalid:
   if iv(f,b,K.zero)==K.zero:
    # Quotient by w-b, found directly by synthetic division.
    xx=[f[-1]]
    for j in range(len(f)-2,0,-1):xx.append(f[j]+b*xx[-1])
    rec(tuple(reversed(xx)));return
  E=list(dict.fromkeys(rp(g,f) for g in d))
  if () in E or any(original!=unit_poly and (g==unit or not rp(ap(g,unit,-1),f)) for original,g in zip(c,dk)):return
  if len(E)<=8:out.add(f);return
  for j in range(9):
   for i in range(j):rec(gp(f,ap(E[j],E[i],-1)))
 if not f:
  if len(d)<=8:raise AssertionError(('vertical',P,F))
  for j in range(9):
   for i in range(j):rec(ap(d[j],d[i],-1))
 else:rec(f)
 return out
@lru_cache(None)
def real_model(P):
 K=field(P);u=K.unit;v=K.one/u;X=u+v
 d=P.degree()//2
 # Coefficients in ascending powers, padded at the right.
 def vec(g):
  a=list(reversed(g.to_list()))
  return S.Matrix([S.Rational(c.numerator,c.denominator) for c in a]+[0]*(2*d-len(a)))
 M=S.Matrix.hstack(*[vec(X**j) for j in range(d)])
 assert M.cols==d and M.rows==2*d,(P,M,d)
 cs=P.all_coeffs()
 H=zero+cs[d];T0=2+zero;T1=Z
 for j in range(1,d+1):
  H+=cs[d-j]*T1;T0,T1=T1,Z*T1-T0
 assert H.degree()==d
 def real(g):
  W=vec(g)
  mul,params=M.gauss_jordan_solve(W)
  assert not params and M*mul==W,(P,M,W,mul,params)
  return S.Poly.from_list(list(reversed(mul)),z,domain='QQ')
 def star(g):
  t=K.zero
  for a in g.to_list():t=t*v+K.convert(a)
  return t
 return H,real,star
def sign_at(H,g,L,R):
 if g.is_zero:return 0
 if L==R:return S.sign(g.eval(L))
 while g.count_roots(L,R):
  M=(L+R)/2
  e=H.eval(M)
  if not e:return S.sign(g.eval(M))
  if e*H.eval(L)<0:R=M
  else:L=M
 return S.sign(g.eval((L+R)/2))
def metric_phase(W,k,P,F,c):
 if len(F)!=2:return "quadratic"
 K=field(P);u=K.unit;H,real,star=real_model(P);v=-F[0]
 if v*star(v)!=K.one:return "not unit"
 TS=u**5*v
 tests=[Z**2-Z-1,real(v+star(v)-K.one),real((v-star(v))/(u-star(u))),real((TS-star(TS))/(u-star(u)))]
 d=[]
 for g in c:
  B=atz(P,g);Q=iv(B,v,K.zero)
  Q=Q/TS
  if Q not in d:d.append(Q)
 if len(d)>8:return "over 8"
 for j in d:
  R=real(j)
  if R.is_zero:return "coincident"
  if R!=zero+1:tests.extend([R,zero+1-R])
 good=[]
 for (a,b),e in H.intervals(eps=S.Rational(1,10000),inf=S.Rational(161,100),sup=2):
  if all(sign_at(H,T,a,b)>0 for T in tests):good.append((a,b))
 return (len(d),good) if good else "bad angle or metric"



def coords(W,k,P,f):
 K=field(P);u=K.unit;v=-f[0];H,real,star=real_model(P)
 A=[K.zero];B=[K.one]; old=K.one
 for j,c in enumerate(W):
  new=old*(v if j==k else u)
  if c=='L':A.append(A[-1]+old-new)
  else:B.append(B[-1]+new-old)
  old=new
 return H,[(real(P0+star(P0)),real((P0-star(P0))/(u-star(u)))) for P0 in A+B]
def extension(W,k,P,f):
 H,Q=coords(W,k,P,f)
 M=Z*0+4-Z**2
 def length(a,b):return ((a[0]-b[0])**2+M*(a[1]-b[1])**2).rem(H)
 L=set(length(a,b) for j,a in enumerate(Q) for b in Q[:j]);h=8-len(L)
 if h<0 or h>2:return ('palette',len(L))
 assert Z*0+4 in L and Z*0 not in L
 L.remove(Z*0+4)
 def modval(g,t,p):
  s=0
  for a in g.all_coeffs():
   n,d=a.as_numer_denom();s=(s*t+int(n)*pow(int(d),-1,p))%p
  return s
 for pp in S.primerange(101,15000):
  p=int(pp)
  if any(int(a.as_numer_denom()[1])%p==0 for g in [H,M]+list(L)+[v for q in Q for v in q] for a in g.all_coeffs()):continue
  for t in range(p):
   if modval(H,t,p):continue
   m=modval(M,t,p)
   if not m:continue
   Qr=[tuple(modval(v,t,p) for v in q) for q in Q]
   if len(set(Qr))!=len(Qr):continue
   Lr={modval(l,t,p):l for l in L}
   if len(Lr)!=len(L) or 0 in Lr or 4 in Lr:continue
   seen=0; cand=set(); tcand=set()
   for i,j,k in __import__('itertools').combinations(range(len(Q)),3):
    u,v,z0=Qr[i],Qr[j],Qr[k]
    row=lambda q:(2*(u[0]-q[0]),2*m*(u[1]-q[1]))
    a,b=row(v);c,d=row(z0);det=(a*d-b*c)%p
    if not det:continue
    inv=pow(det,-1,p);seen+=1
    N=lambda q:(q[0]**2+m*q[1]**2)%p
    D=lambda s,t:((s[0]-t[0])**2+m*(s[1]-t[1])**2)%p
    if h:
     U,V,Z0=Q[i],Q[j],Q[k]
     ROW=lambda q:(2*(U[0]-q[0]),2*M*(U[1]-q[1]))
     A,B=ROW(V);C,D0=ROW(Z0)
     invr=S.invert((A*D0-B*C).rem(H),H)
     Nr=lambda q:(q[0]**2+M*q[1]**2).rem(H)
    for a0,a1,a2 in __import__('itertools').chain(__import__('itertools').product(Lr,repeat=3),[(0,0,0)] if h else []):
     r=a1-a0-N(v)+N(u);s=a2-a0-N(z0)+N(u)
     q=((d*r-b*s)*inv%p,(a*s-c*r)*inv%p)
     if q in Qr or len({D(q,v0) for v0 in Qr}-Lr.keys())>h:continue
     cand.add(q)
     if h:
      l,m0,n=[Lr[a] for a in (a0,a1,a2)] if a0 else [Z*0]*3
      rr=m0-l-Nr(V)+Nr(U);ss=n-l-Nr(Z0)+Nr(U)
      tq=(((D0*rr-B*ss)*invr).rem(H),((A*ss-C*rr)*invr).rem(H))
      assert tuple(modval(a,t,p) for a in tq)==q
      tcand.add(tq)
   if not h and seen:return p,t,len(cand)
   if seen==56:return p,t,len(tcand)
 raise AssertionError(('no prime',W,k,P,f))

def cayley(W,k,P,F,c):
 K=field(P);u=K.unit;H,real,star=real_model(P)
 R=(u-star(u))/K.convert(2)
 s=R*R;two=K.convert(2)
 c0,c1,c2=F
 q=(c0+c1+c2,two*R*(c2-c0),s*(c0-c1+c2))
 rr=tr([(x+star(x))/two for x in q])
 ii=tr([(x-star(x))/(two*R) for x in q])
 G=gp(rr,ii)
 if len(G)<2:return 'no real Cayley root'
 if len(G)==2:
  t=-G[0];vv=(K.one+R*t)/(K.one-R*t);ff=(-vv,K.one)
  return 'linear',ff,metric_phase(W,k,P,ff,c)
 assert len(G)==3
 D=G[1]**2-K.convert(4)*G[0]
 aperture=(u**5-star(u**5))/(two*R)
 tests=[(K.zero,K.one),(K.one,K.zero,K.convert(3)*s),(aperture,u**5+star(u**5),s*aperture)]
 unit_poly=S.Poly(z**5*w,z,w,domain='QQ')
 for p in c:
  if p==unit_poly:continue
  B=atz(P,p)
  if len(B)<3:B=B+tuple([K.zero]*(3-len(B)))
  a,b,d=B;normal=u**5
  N=((a+b+d)/normal,(two*R*(d-a))/normal,(s*(a-b+d))/normal)
  m=(K.one-N[0],-N[1],-s-N[2])
  tests.extend([N,m])
 tests=[rp(T,G) for T in tests]
 good=[]
 for (a,b),e in H.intervals(eps=S.Rational(1,10000),inf=S.Rational(809,500),sup=2):
  get=lambda q:sign_at(H,real(q),a,b)
  if not a and not b:continue
  if sign_at(H,Z**2-Z-1,a,b)<=0:continue
  sd=get(D)
  if sd<0:continue
  for side in (1,-1) if sd else (1,):
   ok=True
   for T in tests:
    if not T:ok=False;break
    if len(T)==1:
     if get(T[0])<=0:ok=False;break
     continue
    q=T[0]-G[1]*T[1]/two;r=K.convert(side)*T[1]/two
    sq=get(q);sr=get(r)
    if not sd or not sr:ans=sq
    elif not sq or sq==sr:ans=sr
    else:
     cmp=get(q*q-r*r*D)
     ans=sq*cmp
    if ans<=0:ok=False;break
   if ok:good.append((a,b,side))
 return ('quadratic-real',good,[a.to_list() for a in G]) if good else 'quadratic outside physical guards'

def extension_quadratic(W,k,P,F):
 K=field(P);u=K.unit;C,B,A=F;assert A==K.one and C
 T0=(K.zero,K.zero);T1=(K.one,K.zero)
 def ad(a,b,s=1):return tuple(x+s*y for x,y in zip(a,b))
 def mu(a,b):
  g,h=a;i,j=b
  return (g*i-h*j*C,g*j+h*i-h*j*B)
 def sc(a,b):return tuple(v*b for v in a)
 A0=[T0];B0=[T1];AA=[T0];BB=[T1];old=T1;oldbar=T1
 for j,c in enumerate(W):
  L=(K.zero,K.one) if j==k else (u,K.zero)
  LB=(-B/C,-K.one/C) if j==k else (K.one/u,K.zero)
  assert mu(L,LB)==T1
  new=mu(old,L);newbar=mu(oldbar,LB)
  if c=='L':
   A0.append(ad(A0[-1],ad(old,new,-1)))
   AA.append(ad(AA[-1],ad(oldbar,newbar,-1)))
  else:
   B0.append(ad(B0[-1],ad(new,old,-1)))
   BB.append(ad(BB[-1],ad(newbar,oldbar,-1)))
  old=new;oldbar=newbar
 Q=[(ad(a,b),sc(ad(a,b,-1),K.one/(u-K.one/u))) for a,b in zip(A0+B0,AA+BB)]
 M=K.convert(4)-(u+K.one/u)**2
 def length(a,b):
  x=ad(a[0],b[0],-1);y=ad(a[1],b[1],-1)
  return ad(mu(x,x),sc(mu(y,y),M))
 L=set(length(a,b) for j,a in enumerate(Q) for b in Q[:j])
 assert (K.convert(4),K.zero) in L and T0 not in L
 if len(L)!=8:return ('quadratic palette',len(L))
 L.remove((K.convert(4),K.zero))
 def ev(cs,z,p):
  n=0
  for c in cs:n=(n*z+int(c.numerator)*pow(int(c.denominator),-1,p))%p
  return n
 def evk(e,z,p):return ev(e.to_list(),z,p)
 def evt(e,z,w,p):return (evk(e[0],z,p)+w*evk(e[1],z,p))%p
 irred=None
 out=None
 coeff=[P.rep.to_list(),P.diff().rep.to_list(),B.to_list(),C.to_list(),M.to_list()]
 coeff+=[a.to_list() for q in Q for t in q for a in t]
 coeff+=[a.to_list() for t in L for a in t]
 for pp in S.primerange(101,15000):
  p=int(pp)
  if any(int(a.denominator)%p==0 for q in coeff for a in q):continue
  for zz in range(1,p):
   if ev(coeff[0],zz,p) or not ev(coeff[1],zz,p):continue
   b=evk(B,zz,p);c=evk(C,zz,p)
   if not c:continue
   ds=(b*b-4*c)%p
   if pow(ds,(p-1)//2,p)==p-1:
    if irred is None:irred=(p,zz,ds)
    continue
   if out is not None:continue
   m=evk(M,zz,p)
   if not m:continue
   for ww in range(1,p):
    if (ww*ww+b*ww+c)%p:continue
    Qr=[tuple(evt(v,zz,ww,p) for v in q) for q in Q]
    if len(set(Qr))!=len(Qr):continue
    Lr={evt(l,zz,ww,p) for l in L}
    if len(Lr)!=len(L) or 0 in Lr or 4 in Lr:continue
    for i,j,h in __import__('itertools').combinations(range(len(Q)),3):
     u0,v0,z0=Qr[i],Qr[j],Qr[h]
     row=lambda q:(2*(u0[0]-q[0]),2*m*(u0[1]-q[1]))
     a0,b0=row(v0);c0,d0=row(z0);dt=(a0*d0-b0*c0)%p
     if not dt:continue
     inv=pow(dt,-1,p);N=lambda q:(q[0]**2+m*q[1]**2)%p
     D=lambda s,t:((s[0]-t[0])**2+m*(s[1]-t[1])**2)%p
     cand=set()
     for a1,a2,a3 in __import__('itertools').product(Lr,repeat=3):
      r=a2-a1-N(v0)+N(u0);s=a3-a1-N(z0)+N(u0)
      v=((d0*r-b0*s)*inv%p,(a0*s-c0*r)*inv%p)
      if all(D(v,w0) in Lr for w0 in Qr):cand.add(v)
     out=(p,zz,ww,len(cand))
     break
    if out:break
   if irred and out:return ('quadratic witness',irred,out)
  if irred and out:return ('quadratic witness',irred,out)
 raise AssertionError(('no quadratic witnesses',W,k,P,F,irred,out))

import sys
counts=Counter(); last=Counter(); done=set(); physical=[];
forbidden_trivial={z-1,w-1,z-w,z+1,w+1}
forbidden_curves={z*w-1,z**2*w-1,z**3*w+1,z**2+1,z**2-z+1,z**4-z**3+z**2-z+1}
marked=0
for W,k in shapes():
 marked+=1
 c=polys(W,k)
 fs=set()
 for j in range(9):
  for i in range(j):
   for f,m in S.factor_list(c[j]-c[i])[1]:
    f=f.monic()
    if f.as_expr() in (z,w):continue
    fs.add(f)
 local=Counter()
 for f in sorted(fs,key=lambda f:tuple(f.terms())):
  if f.as_expr() in forbidden_trivial:
    counts['trivial']+=1;continue
  seen=set();reps=[]
  for g in c:
    [h],r=S.reduced(g,[f],order='lex')
    assert g==h*f+r
    lm=tuple(f.LM(order='lex'))
    assert r.is_zero or all(not all(i>=j for i,j in zip(t,lm)) for t,_ in r.terms())
    if r not in seen:
      seen.add(r);reps.append(g)
  if len(reps)<=8:
    assert f.as_expr() in forbidden_curves
    counts['impossible curves']+=1;continue
  fz=coeff(f);out=set()
  if len(fz)==1:
    if unitfac(fz[0]):out.update(unitfac(fz[0]))
  else:
    for j in range(9):
      for i in range(j):
        q=coeffdiff(reps[j],reps[i]); r=result(fz,q).monic()
        out.update(unitfac(r))
  local['charts']+=1
  if out:
    local['live']+=1;local['projection rows']+=len(out)
    out=rank_filter(fz,reps,out)
    if out:
      local['rank live']+=1;local['rank proj']+=len(out)
      for P in sorted(out,key=lambda P:tuple(P.terms())):
        for D in sorted(field_phase(P,f,c),key=lambda D:tuple(tuple(a.to_list()) for a in D)):
          local['field deg '+str(len(D)-1)]+=1
          rec=(W,k,P,D)
          if rec in done:continue
          done.add(rec)
          if len(D)==3:
            phase=cayley(W,k,P,D,c)
            if isinstance(phase,str):
              last[phase]+=1;continue
            if phase[0]=='quadratic-real':
              cert=extension_quadratic(W,k,P,D)
              assert cert[0]=='quadratic witness' and cert[2][3]==0,(W,k,P,cert)
              physical.append((W,k,P,[a.to_list() for a in D],phase,cert))
              print('quadratic physical:',W,k,'degree',P.degree(),cert,flush=True)
              continue
            assert phase[0]=='linear'
            D=phase[1];status=phase[2]
          else:status=metric_phase(W,k,P,D,c)
          if isinstance(status,str):
            last[status]+=1;continue
          bound=extension(W,k,P,D)
          physical.append((W,k,P,[a.to_list() for a in D],status,bound))
          print('linear physical:',W,k,'degree',P.degree(),status,bound,flush=True)
          assert status[0]==8 and bound[2]==0,(W,k,P,status,bound)
 counts.update(local)
 if '--detail' in sys.argv:print(W,k,dict(local),flush=True)
print('marked words:',marked)
for name in ['trivial','impossible curves','charts','live','projection rows','rank live','rank proj','field deg 1','field deg 2']:
 print(name+':',counts[name])
print('terminal unique field factors:',len(done))
print('other terminal guards:',sorted(last.items()))
print('physical supports:',len(physical),'; maximum possible external points without unit incidence: 0')
assert marked==39 and counts['trivial']==146 and counts['impossible curves']==44
assert (counts['charts'],counts['live'],counts['projection rows'],counts['rank live'],counts['rank proj'])==(1150,1006,8867,761,1273)
assert (counts['field deg 1'],counts['field deg 2'],len(physical))==(30,9,8)
