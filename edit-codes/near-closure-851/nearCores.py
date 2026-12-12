from itertools import combinations,permutations
import sys
def ed(x,y):
 p=list(range(len(y)+1))
 for i,a in enumerate(x,1):
  q=[i]
  for j,b in enumerate(y,1):q.append(min(q[-1]+1,p[j]+1,p[j-1]+(a!=b)))
  p=q
 return p[-1]
def canon(w):
 return min(tuple(sorted(''.join(p[int(a)] for a in (x if r==0 else x[::-1])) for x in w)) for p in permutations('0123') for r in (0,1))
k=int(sys.argv[1]);allw=set()
for l in sys.stdin:
 if l.startswith('CODE '):allw.add(canon(l.split()[1:]))
S=set()
for w in sorted(allw):
 for U in combinations(w,k):
  if all(ed(a,b)==10 for a,b in combinations(U,2)):S.add(canon(U))
for u in sorted(S):print(*u)
