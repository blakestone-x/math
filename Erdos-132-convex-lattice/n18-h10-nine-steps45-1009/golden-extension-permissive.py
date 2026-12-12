import sympy as s,itertools,json,time
from sympy import QQ
K=QQ.algebraic_field(s.sqrt(3),s.sqrt(5));F=K.from_sympy
zero=K.zero;one=K.one
E=list(itertools.combinations(range(10),2));I={e:i for i,e in enumerate(E)}
w=json.load(open('cm-cone-open-4.json'))[1]
q=(11-3*s.sqrt(5))/8
L={1:F(2*q-1),2:F(s.Rational(1,4)),3:F(q-s.Rational(1,4)),4:F(q),5:F(s.Rational(3,4)),6:F(3*q-s.Rational(3,4)),8:one,9:F(4*q-1)}
def rank(a,b):return w[I[tuple(sorted((a,b)))]]
def lens(a,b):return L[rank(a,b)]
def norm(p):return p[0]*p[0]+p[1]*p[1]
def dist(p,q):return norm((p[0]-q[0],p[1]-q[1]))
def solve(P,ds):
 p,a,b=P;r,t,u=ds
 A=2*(a[0]-p[0]);B=2*(a[1]-p[1]);C=norm(a)-norm(p)+r-t
 D=2*(b[0]-p[0]);E=2*(b[1]-p[1]);G=norm(b)-norm(p)+r-u
 det=A*E-B*D
 assert det
 return ((C*E-B*G)/det,(A*G-C*D)/det)
p,a,b=next((p,a,b)for p,a,b in itertools.permutations(range(10),3) if rank(p,a)==5 and rank(p,b)==2 and rank(a,b)==8)
H={p:(zero,zero),a:(F(s.sqrt(3)/2),zero),b:(zero,F(s.Rational(1,2)))}
for i in range(10):
 if i not in H:H[i]=solve([H[p],H[a],H[b]],[lens(i,p),lens(i,a),lens(i,b)])
assert all(dist(H[a],H[b])==lens(a,b)for a,b in E)
print('EXACT HULL VERIFIED',p,a,b,flush=True)
A,B=next(e for e in E if rank(*e)==9);old=set(L.values());lower=[L[j]for j in sorted(L) if j<8]
for center in [A,B]:
 anchors=[i for i in range(10) if i not in [A,B]][:4];candidates=set()
 for a,b in itertools.combinations(anchors,2):
  for u,v in itertools.product(lower,repeat=2):
   Q=solve([H[center],H[a],H[b]],[one,u,v])
   if dist(Q,H[center])==one:candidates.add(Q)
 for a,b,c in itertools.combinations(anchors,3):
  Q=solve([H[a],H[b],H[c]],[zero,zero,zero])
  if dist(Q,H[center])==one:candidates.add(Q)
 print('center',center,'candidate points',len(candidates),'existing hull',sum(Q in H.values() for Q in candidates),flush=True)
 out=[]
 for Q in candidates:
  if Q in H.values():continue
  D=[dist(Q,H[j])for j in range(10)]
  # Deliberately omit all nonextreme/order filters: permissive overcount.
  pass
  new=set(D)-old
  if len(new)>1:continue
  out.append(Q)
 print('eligible',len(out),[(str(K.to_sympy(x)),str(K.to_sympy(y)))for x,y in out],flush=True)
 assert len(out)==0
