import sympy as s,itertools,json
from sympy import QQ
u=s.symbols('u');f=u**6-7*u**4+14*u**2-7;assert s.Poly(f,u).is_irreducible
K=QQ.algebraic_field(s.CRootOf(f,5));u=K.unit;one=K.one;zero=K.zero
C={0:one,1:u/2}
for k in range(2,29):C[k]=u*C[k-1]-C[k-2]
def cos(k):return C[abs(k)]
V=[(cos(4*j),cos(7-4*j))for j in range(7)];L=[(-(u-1)*a,-(u-1)*b)for a,b in V]
def norm(P):return P[0]*P[0]+P[1]*P[1]
def dist(P,Q):return norm((P[0]-Q[0],P[1]-Q[1]))
old={dist(V[0],V[j])for j in range(1,7)};D=u*u
assert len(set(V))==7 and all(norm(v)==one for v in V)
assert all(dist(V[j],L[j])==D for j in range(7))
assert len(old)==3 and dist(V[0],V[3])==D
CE=[(i,(i+3)%7)for i in range(7)];covers=[set(A)for A in itertools.combinations(range(7),4)if all(a in A or b in A for a,b in CE)]
def bad(A):return not any(set(A)<=B for B in covers)
def palette(P):return{dist(a,b)for a,b in itertools.combinations(P,2)}
def canon(A):return min(tuple(sorted((d*a+r)%7 for a in A))for d in[-1,1]for r in range(7))
classes={};four=[]
for A in itertools.combinations(range(7),3):
 if bad(A):classes.setdefault(canon(A),[]).append(A)
for A in itertools.combinations(range(7),4):four.append((A,len(palette(V+[L[j]for j in A]))))
print('bad triple classes',{str(k):len(v)for k,v in classes.items()},flush=True)
print('four leaf palette sizes',sorted({n for A,n in four}),flush=True);assert all(n>8 for A,n in four)

def solve(P,ds):
 p,a,b=P;r,t,v=ds
 A=2*(a[0]-p[0]);B=2*(a[1]-p[1]);F=norm(a)-norm(p)+r-t
 C=2*(b[0]-p[0]);E=2*(b[1]-p[1]);G=norm(b)-norm(p)+r-v
 det=A*E-B*C;assert det
 return((F*E-B*G)/det,(A*G-F*C)/det)
receipts=[]
for A in classes:
 H=V+[L[j]for j in A];pal=palette(H);assert len(pal)==8
 radii=list(pal-{D});assert len(radii)==7
 cand=set()
 for ds in itertools.product(radii,repeat=3):
  P=solve(H[:3],ds)
  if dist(P,H[0])==ds[0]:cand.add(P)
 extra=[]
 for P in cand:
  if P in H:continue
  if all(dist(P,Q)in pal for Q in H):extra.append(P)
 print('parents',A,'palette',len(pal),'candidates',len(cand),'existing',sum(P in H for P in cand),'extra',len(extra),flush=True)
 assert len(extra)==0
 receipts.append({'parents':A,'palette_count':len(pal),'candidate_count':len(cand),'existing_candidates':sum(P in H for P in cand),'additional_candidates':len(extra)})
json.dump({'classes':[{ 'parents':k,'orbit_size':len(v)}for k,v in classes.items()],'four_leaf_palette_counts':sorted({n for A,n in four}),'receipts':receipts},open('exact-receipt.json','w'))
