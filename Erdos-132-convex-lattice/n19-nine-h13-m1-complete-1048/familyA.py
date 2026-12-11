import sympy as S
from sympy.polys.rings import ring
from itertools import combinations,product
from collections import Counter
import json
R,u=ring('u',S.QQ);E=2-u;d=2-u-u*u;s=u*E
rot=lambda p:(-(p[0]+p[1])/2,(3*p[0]-p[1])/2)
V=[(E,d),(s,R.zero),(E,-d)];V=V+[rot(p)for p in V]+[rot(rot(p))for p in V]
norm=lambda p:p[0]**2+p[1]**2/3
dot=lambda a,b:a[0]*b[0]+a[1]*b[1]/3
from pathlib import Path
words=json.loads((Path(__file__).resolve().parent/'wordsA.json').read_text())
EE=list(combinations(range(9),2))
for key in ['134','293']:
 w=words[key]['word'];assert len(w)==36 and set(w)==set(range(1,8))
 ranks=dict(zip(EE,w));rr=lambda a,b:ranks[tuple(sorted((a,b))) ]
 for f in [lambda i:(i+3)%9,lambda i:(2-i)%9]:
  assert all(rr(a,b)==rr(f(a),f(b))for a,b in EE)
 assert rr(0,4)==rr(0,5) and rr(0,1)!=rr(0,2)
 model={}
 for (i,j),r in zip(EE,w):model.setdefault(r,set()).add(norm((V[i][0]-V[j][0],V[i][1]-V[j][1])))
 assert all(len(g)==1 for g in model.values())
assert len({norm(V[i])for i in [0,2,3,5,6,8]})==1
print('PASS both source words: complete dihedral metric symmetries, homogeneous model, six-site circle.')
w=words['134']['word'];groups={}
for (i,j),rank in zip(combinations(range(9),2),w):groups.setdefault(rank,[]).append(norm((V[i][0]-V[j][0],V[i][1]-V[j][1])))
assert len(groups)==7 and all(all(t==g[0]for t in g)for g in groups.values())
old=[g[0]for rank,g in sorted(groups.items())]
forbidden=[E,*old]+[old[i]-old[j]for i in range(7)for j in range(i)]
def strip(p,polys):
 for f in polys:
  assert f
  while p and p.degree()>0:
   g=p.gcd(f)
   if not g or g.degree()==0:break
   p=p.exquo(g)
 return p
stats=Counter();left=[];generic=[]
for ii in combinations([0,2,3,5,6],3):
 a,b,c=[V[i]for i in ii];A=2*(b[0]-a[0]);B=2*(b[1]-a[1])/3;C=2*(c[0]-a[0]);F=2*(c[1]-a[1])/3;den=A*F-B*C
 assert den
 bad=forbidden+[den]
 for assignments in product(range(7),repeat=3):
  aa,bb,cc=[old[k]for k in assignments]
  v=norm(b)-norm(a)+aa-bb;ww=norm(c)-norm(a)+aa-cc
  X=F*v-B*ww;Y=A*ww-C*v
  H=norm((X-a[0]*den,Y-a[1]*den))-aa*den**2
  J=strip(H,bad)
  if any(X==v[0]*den and Y==v[1]*den for v in V+[(R.zero,R.zero)]):stats['known identity']+=1;continue
  if J and J.degree()==0:stats['initial']+=1;continue
  vals=[norm((X-v[0]*den,Y-v[1]*den))for v in V]
  # Exact at-most-one-new: if both values are outside old, they must equal.
  unknown=[k for k in range(9)if k not in ii]
  Ps={}
  for k in unknown:
   p=R.one
   for l in old:
    p*=vals[k]-l*den**2
    if J:p%=J
   Ps[k]=p
  for j,k in combinations(unknown,2):
   f=Ps[j]*Ps[k]*(vals[j]-vals[k])
   J=strip(J.gcd(f)if J else f,bad)
   if J and J.degree()==0:break
  if J and J.degree()>0:
   for v in V+[(R.zero,R.zero)]:
    f=(X-v[0]*den).gcd(Y-v[1]*den)
    if f:J=strip(J,[f])
  if J and J.degree()==0:stats['covered']+=1
  else:
   left.append((ii,assignments,J,X,Y,den))
   if not J:generic.append((ii,assignments,str(X),str(Y),str(den)))
 print('TRIPLE',ii,dict(stats),'left',len(left),'generic',len(generic),flush=True)
print('DONE',dict(stats),'left',len(left),'generic',len(generic),flush=True)
for row in generic:print('GENERIC',row,flush=True)
print('FACTORS',Counter(str(j.monic().as_expr())for _,_,j,_,_,_ in left if j),flush=True)
assert not generic and len(left)==6
assert stats=={'known identity':130,'covered':2640,'initial':654}
assert sum(stats.values())+len(left)==3430
quartic=u**4+8*u**3-48*u**2+32*u+16
for ii,assignment,J,X,Y,den in left:
 assert J.monic()==quartic
 assert den
 print('RESIDUAL',ii,assignment,'X=',X.as_expr(),'Y=',Y.as_expr(),'den=',den.as_expr())
print('PASS3430 assignments: at most six residual candidates, plus circle center, plus nine hull sites; total <=16, never18.')

D=norm((V[0][0]-V[4][0],V[0][1]-V[4][1]))
for ii,assignment,J,X,Y,den in left:
 for a,b in V:
  delta=norm((X-a*den,Y-b*den))-D*den**2
  assert J.gcd(delta).degree()==0
print("PASS A families134/293: all6 residual rows have no diameter incidence to any9core sites; only center remains separately.")
