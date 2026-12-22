from itertools import product
from fractions import Fraction as F
import sympy as S
R=S.Matrix([[1,0,0],[0,0,1],[1,1,1]])
graphs={204:([0,1,8,9],[2,4,5,10],[6,7],3,[[0,1],[0,2],[1,2],[0,3],[1,3],[0,4],[1,5],[2,6],[4,6],[5,6],[2,7],[4,7],[5,7],[3,8],[4,8],[3,9],[5,9],[8,9],[6,10],[7,10],[8,10],[9,10]]),235:([1,2,3,4],[5,6,7,8],[9,10],0,[[0,1],[0,2],[1,2],[0,3],[0,4],[3,4],[1,5],[3,5],[1,6],[4,6],[2,7],[3,7],[2,8],[4,8],[5,9],[6,9],[7,9],[8,9],[5,10],[6,10],[7,10],[8,10]])}
for gid,mat in [(204,[[0,1,0],[1,0,-1],[0,-1,0]]),(235,[[0,0,1],[0,-1,0],[1,0,0]])]:
 A,B,D,C,E=graphs[gid]; W=R.T.inv()*S.Matrix(mat)*R.inv(); print(gid,W)
 typ={v:('A' if v in A else 'B' if v in B else 'D' if v in D else 'C') for v in range(11)}
 rows=[[1,0],[0,1],[1,1]]
 def k(v,w,x,y):
  a,b=typ[v],typ[w]
  if a==b=='A':return int(W[x,y])
  if a=='B' and b=='A':return rows[y][x]
  if a=='A' and b=='B':return rows[x][y]
  if gid==204:
   if a=='B' and b=='D':return (-1)**(x*y)
   if a=='D' and b=='B':return (-1)**(x*y)
  return 1
 raw=0
 for xs in product(*[range({'A':3,'B':2,'C':1,'D':2}[typ[v]]) for v in range(11)]):
  p=1
  for v,w in E:
   p*=k(v,w,xs[v],xs[w])
   if p==0:break
  raw+=p
 print('exact raw sum',raw)
 assert raw<0
