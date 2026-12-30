from fractions import Fraction as F
from itertools import product,combinations
import json
D=40
checked=0;uniform_hits=tree_hits=0
for p in product(range(D+1), repeat=4):
 b=sum(p)
 if b>3*D:continue
 a,c,d,e=p
 e3=a*c*d+a*c*e+a*d*e+c*d*e
 num=D*e3-3*a*c*d*e
 # scale D^4; proposed uniform and tree formula
 un_num=b**3*(16*D-3*b)
 tree_num=b**3*D
 assert 256*num<=un_num or 27*num<=tree_num
 checked+=1
 if 256*num==un_num:uniform_hits+=1
 if 27*num==tree_num:tree_hits+=1
# exact crossing and probability
b=F(176,81)
q=F(176,243)**3
assert b**3*(16-3*b)/256==q==(b/3)**3
# direct near-certainty derivatives: all general H with vertices 2..4, connected hosts
# sufficient finite verification at deterministic tree and 0/1 exact
nchecks=0;hosts=0;trees=0
def conn(n,E):
 p=list(range(n))
 def f(i):
  while p[i]!=i:i=p[i]
  return i
 for a,b in E:p[f(a)]=f(b)
 return len({f(i) for i in range(n)})==1
for n in range(2,5):
 E=list(combinations(range(n),2))
 for mask in range(1<<len(E)):
  H=[E[i]for i in range(len(E))if mask>>i&1]
  if not conn(n,H):continue
  hosts+=1
  for T in combinations(H,n-1):
   if not conn(n,T):continue
   S=set(T);trees+=1
   for e in H:
    derivative=int(conn(n,S|{e}))-int(conn(n,S-{e}))
    assert derivative==int(e in S)
    nchecks+=1
print(json.dumps(dict(grid_denominator=D,grid_assignments=checked,uniform_equalities=uniform_hits,tree_equalities=tree_hits,small_connected_hosts=hosts,spanning_tree_vertices=trees,derivative_checks=nchecks,status='PASS')))
