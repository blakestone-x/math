"""Independent prime-field audit of the two exact full-palette extension exclusions."""
from itertools import combinations,product
import json
p=1009
roots=[u for u in range(p)if (u**6-7*u**4+14*u*u-7)%p==0]
assert len(roots)==6
reports=[]
for u in roots:
 C={0:1,1:u*pow(2,-1,p)%p}
 for k in range(2,29):C[k]=(u*C[k-1]-C[k-2])%p
 V=[(C[4*j],C[abs(7-4*j)])for j in range(7)];L=[((1-u)*a%p,(1-u)*b%p)for a,b in V]
 def norm(P):return(P[0]*P[0]+P[1]*P[1])%p
 def dist(P,Q):return norm(((P[0]-Q[0])%p,(P[1]-Q[1])%p))
 D=u*u%p;old={dist(V[0],V[j])for j in range(1,7)};assert len(old)==3 and 0 not in old
 def palette(P):return{dist(a,b)for a,b in combinations(P,2)}
 assert all(len(palette(V+[L[j]for j in A]))==9 for A in combinations(range(7),4))
 for parents in[(0,1,4),(0,2,4)]:
  H=V+[L[j]for j in parents];pal=palette(H);assert len(pal)==8 and 0 not in pal
  r0,r1,r2=H[:3]
  A=2*(r1[0]-r0[0])%p;B=2*(r1[1]-r0[1])%p;C0=2*(r2[0]-r0[0])%p;E=2*(r2[1]-r0[1])%p
  det=(A*E-B*C0)%p;assert det;inv=pow(det,-1,p)
  candidates=set();extras=[]
  for r,s,t in product(pal-{D},repeat=3):
   F=(norm(r1)-norm(r0)+r-s)%p;G=(norm(r2)-norm(r0)+r-t)%p
   Q=((F*E-B*G)*inv%p,(A*G-F*C0)*inv%p)
   if dist(Q,r0)==r:candidates.add(Q)
  for Q in candidates:
   if Q not in H and all(dist(Q,P)in pal for P in H):extras.append(Q)
  assert not extras
  reports.append({'u':u,'parents':parents,'palette_distinct':len(pal),'determinant':det,'candidates':len(candidates),'extra':0})
print('PASS all six specializations; all 35 four-leaf palettes have nine distinct lengths; both extension cases empty')
print(json.dumps(reports,indent=2));json.dump(reports,open('modular-receipt.json','w'))
