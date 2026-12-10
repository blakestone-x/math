"""Independent census using nine rotations of consecutive 4+5 blocks."""
from itertools import combinations
from collections import Counter
def edges(s):return {tuple(map(int,v)) for v in s.split()}
supports={0:'03 04 14 15 26 27 38',1:'03 04 15 16 26 27 38',4:'04 05 15 16 26 27 38',5:'04 05 15 16 26 37 38',6:'04 05 15 16 27 37 38',3:'04 05 15 16 26 27 37 38'}
V=set(range(9)); allpairs=set(combinations(sorted(V),2))
def diagonals(e,f):
 a,b,c,d=sorted(set(e+f)); return {(a,c),(b,d)}
def crosses(e,f):
 if len(set(e+f))!=4:return True
 return e in diagonals(e,f)
def subsets(A):
 for j in range(len(A)+1):
  yield from map(set,combinations(A,j))
for t,s in supports.items():
 U=edges(s); dd=0; tagged=0; tm=0
 for D in subsets([e for e in allpairs-U if all(crosses(e,f) or diagonals(e,f)<=U for f in U)]):
  if not 18<=14+len(D)<=28-len(U):continue
  if any(not crosses(e,f) and not diagonals(e,f)&U for e,f in combinations(D,2)):continue
  E=U|D
  n=0
  for i in range(9):
   A={(i+j)%9 for j in range(4)};B=V-A
   if all(any(set(e)<=part for e in E) for part in [A,B]): n+=1
  if n:
   dd+=1;tagged+=n
   Q=[e for e in allpairs-E if all(crosses(e,f) or diagonals(e,f)<=E for f in U) and all(crosses(e,f) or bool(diagonals(e,f)&U) or diagonals(e,f)<=E for f in D)]
   tm+=2**len(Q)
 print(t,dd,tagged,tm)
