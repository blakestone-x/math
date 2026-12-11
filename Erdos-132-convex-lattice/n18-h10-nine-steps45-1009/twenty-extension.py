import sympy as sp,itertools,json,sys
from sympy import QQ
T=sp.symbols('T');assert sp.resultant(T**3-3*T+1,5+4*T-4*T*T,T)==-171
K=QQ.algebraic_field(sp.CRootOf(T**3-3*T+1,1));t=K.unit;C=K.one-t+t*t
class F:
 def __init__(self,a=0,b=0):
  if isinstance(a,F):self.a,self.b=a.a,a.b
  else:self.a,self.b=K.convert(a),K.convert(b)
 def __add__(u,v):
  v=F(v);return F(u.a+v.a,u.b+v.b)
 __radd__=__add__
 def __neg__(u):return F(-u.a,-u.b)
 def __sub__(u,v):return u+-F(v)
 def __rsub__(u,v):return F(v)+-u
 def __mul__(u,v):
  v=F(v);return F(u.a*v.a-C*u.b*v.b,u.a*v.b+u.b*v.a+3*u.b*v.b)
 __rmul__=__mul__
 def inv(u):
  q=u.a*u.a+3*u.a*u.b+C*u.b*u.b
  assert q
  return F((u.a+3*u.b)/q,-u.b/q)
 def __truediv__(u,v):return u*F(v).inv()
 def __rtruediv__(u,v):return F(v)*u.inv()
 def __eq__(u,v):v=F(v);return u.a==v.a and u.b==v.b
 def __hash__(u):return hash((u.a,u.b))
 def __bool__(u):return bool(u.a or u.b)
 def __repr__(u):return str((u.a,u.b))
t=F(t);z=F(0,1);one=F(1);zero=F(0)
b=t*t-t+1;D=((2*t-1)*z+3-3*t)/(2-t);c=D+(1-t)*z+t-1;a=2*z-c+D-1
step,wi=map(int,sys.argv[1:]);w=json.load(open(f'cm-cone-open-{step}.json'))[wi]
L={1:a,2:t*t,3:z,4:(1-t)*(1-t),8:one,9:D}
if step==4 and wi==0:L.update({5:z+t-t*t,6:c,7:b});br=7
else:L.update({5:c,6:b});br=6
L={k:v/b for k,v in L.items()};E=list(itertools.combinations(range(10),2));I={e:i for i,e in enumerate(E)}
def rank(a,b):return w[I[tuple(sorted((a,b)))]]
def norm(p):return p[0]*p[0]+3*p[1]*p[1]
def dist(p,q):return norm((p[0]-q[0],p[1]-q[1]))
def solve(P,ds):
 p,a,b=P;r,t,u=ds
 A=2*(a[0]-p[0]);B=6*(a[1]-p[1]);C=norm(a)-norm(p)+r-t
 D=2*(b[0]-p[0]);E=6*(b[1]-p[1]);G=norm(b)-norm(p)+r-u;det=A*E-B*D
 if not det:return None
 return ((C*E-B*G)/det,(A*G-C*D)/det)
p,a,b=next(q for q in itertools.combinations(range(10),3)if all(rank(*e)==br for e in itertools.combinations(q,2)))
H={p:(zero,zero),a:(one,zero),b:(one/2,one/2)}
while len(H)<10:
 changed=False
 for i in range(10):
  if i in H:continue
  for anchors in itertools.combinations(list(H),3):
   if not all(rank(i,j)in L for j in anchors):continue
   P=solve([H[j]for j in anchors],[L[rank(i,j)]for j in anchors])
   if P is None:continue
   H[i]=P;changed=True;break
 assert changed
for i,j in E:
 r=rank(i,j);v=dist(H[i],H[j])
 if r in L:assert L[r]==v,(i,j,r)
 else:L[r]=v
print('EXACT HULL',step,wi,'ranks',len(L),flush=True)
A,B=next(e for e in E if rank(*e)==9);old=set(L.values());lower=[L[j]for j in sorted(L)if j<8];d=L[8]
for center in [A,B]:
 anchors=[i for i in range(10)if i not in [A,B]][:4];candidates=set()
 for a,b in itertools.combinations(anchors,2):
  for u,v in itertools.product(lower,repeat=2):
   P=solve([H[center],H[a],H[b]],[d,u,v]);assert P is not None
   if dist(P,H[center])==d:candidates.add(P)
 if len(L)==8:
  for a,b,c in itertools.combinations(anchors,3):
   P=solve([H[a],H[b],H[c]],[zero,zero,zero]);assert P is not None
   if dist(P,H[center])==d:candidates.add(P)
 out=[]
 for P in candidates:
  if P in H.values():continue
  ds={dist(P,H[j])for j in range(10)}
  if len(ds-old)>9-len(L):continue
  out.append(P)
 print('center',center,'candidates',len(candidates),'existing hull',sum(P in H.values()for P in candidates),'eligible',len(out),flush=True)
 assert len(out)==(2 if (step,wi,center)==(5,4,5) else 0)
