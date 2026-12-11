from pathlib import Path
from fractions import Fraction as F
import os,contextlib,io,itertools
os.chdir(Path(__file__).resolve().parent)
def sign(K,x):
 e=K.to_sympy(x)
 if e==0:return 0
 if e.is_positive:return 1
 if e.is_negative:return -1
 raise AssertionError(('undecided exact sign',e))
def cross(a,b,c):return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
def in_triangle(K,p,V):
 for ids in itertools.combinations(range(9),3):
  a,b,c=[V[i]for i in ids];s=sign(K,cross(a,b,c))
  if not s:continue
  ss=[s*sign(K,cross(u,v,p))for u,v in[(a,b),(b,c),(c,a)]]
  if min(ss)>=0:return ids,ss
 return None
# Both conjugates enumerated; exact irrational models cover all real embeddings.
for src,embedding in [(s,e)for s in ['sat59.py','sat291.py']for e in[0,1]]:
 G={};code=Path(src).read_text()
 code=code.replace('CRootOf(f,1)',f'CRootOf(f,{embedding})') if src!='sat59.py' else code.replace('algebraic_field(sqrt(5))','algebraic_field(-sqrt(5))'if embedding==0 else'algebraic_field(sqrt(5))')
 with contextlib.redirect_stdout(io.StringIO()):exec(compile(code,src,'exec'),G)
 K,vals=G['K'],G['vals'];ranks=sorted(vals);order=[sign(K,vals[b]-vals[a])for a,b in zip(ranks,ranks[1:])]
 assert all(s!=0 for s in order)
 ordered=all(s>0 for s in order);assert ordered==(embedding==1)
 print('EMBEDDING',src,embedding,'rank difference signs',order,'ordered',ordered)
 if not ordered:continue
 P,news,dist,S,V=[G[k]for k in ['P','news','dist','S','V']]
 # Stable exact ordering independent of hash order of candidate enumeration.
 ids=sorted(range(len(P)),key=lambda i:tuple(str(K.to_sympy(x))for x in P[i]))
 D=vals[max(vals)];hist={};compatible=diameterfail=convexfail=0
 for i,j in itertools.combinations(ids,2):
  new=news[i]|news[j]|({dist(P[i],P[j])}-S);hist[len(new)]=hist.get(len(new),0)+1
  if len(new)>2:continue
  compatible+=1;W=V+[P[i],P[j]]
  bad=[(a,b)for a,b in itertools.combinations(range(11),2)if sign(K,D-dist(W[a],W[b]))<0]
  if src=='sat59.py':
   assert bad;diameterfail+=1
   a,b=bad[0];print('PAIR',ids.index(i),ids.index(j),'diameter violation',a,b,'excess',str(K.to_sympy(dist(W[a],W[b])-D)))
  else:
   assert not bad
   witnesses=[in_triangle(K,p,V)for p in[P[i],P[j]]]
   assert all(w is not None for w in witnesses)
   # Even boundary inclusion suffices: a distinct point in the core convex hull cannot be a strict extreme vertex of its union with the core.
   convexfail+=1
   print('PAIR',ids.index(i),ids.index(j),'both additions in core triangles',witnesses)
 if src=='sat59.py':assert len(P)==4 and hist=={2:6}and compatible==diameterfail==6
 else:assert len(P)==10 and hist=={4:15,3:18,1:3,5:9}and compatible==convexfail==3
 print('PASS',src,'candidate count',len(P),'pair histogram',sorted(hist.items()),'compatible',compatible,'diameterfail',diameterfail,'convexfail',convexfail)
print('PASS both finite models have no two distinct additions preserving the core diameter, at most8 distances, and strict convex position of all11 sites. All sign decisions exact; triangle tests include boundary safely.')
