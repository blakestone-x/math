from itertools import combinations_with_replacement
from collections import Counter

def cover(c,parents):
 count=Counter(parents)
 return min(S.bit_count()+sum(n for v,n in count.items()if not(S>>v&1))for S in range(1<<c)if all((S>>v&1)or(S>>((v+1)%c)&1)for v in range(c)))
def lengths(c,parents):
 left=set(range(c))-set(parents);parts=[]
 while left:
  start=next(iter(left));todo=[start];left.remove(start);size=0
  while todo:
   v=todo.pop();size+=1
   for w in [(v-1)%c,(v+1)%c]:
    if w in left:left.remove(w);todo.append(w)
  parts.append(size)
 return sorted(parts)
allowed=Counter();tested=0
for c in [3,5,7,9]:
 for q in range(11-c):
  for P in combinations_with_replacement(range(c),q):
   tested+=1;tau=cover(c,P);n=c+q
   if tau<5:continue
   assert n>=9
   if n==9:assert c==9 and not P
   if n==10 and c==5:assert tuple(P)==tuple(range(5))
   if n==10 and c==7:assert len(set(P))==3 and lengths(c,P)in[[4],[2,2]]
   allowed[(n,c)]+=1
assert allowed==Counter({(9,9):1,(10,5):1,(10,7):14,(10,9):9})
print('PASS exact cycle-plus-leaf cover audit:',tested,'leaf-parent multisets through10 nonisolated hull vertices;',dict(sorted(allowed.items())))
print('Adding isolated hull vertices cannot increase vertex-cover number; the h≤9 and h10 necessary shapes are preserved.')
