from itertools import combinations,permutations
from collections import Counter,defaultdict
import sys
def dp(a,b):
 p=list(range(len(b)+1));tr=[list('='+len(b)*'I')]
 for i,x in enumerate(a,1):
  q=[i];r=['D']
  for j,y in enumerate(b,1):
   n,c=min((p[j-1]+(x!=y),'=' if x==y else 'S'),(p[j]+1,'D'),(q[-1]+1,'I'))
   q.append(n);r.append(c)
  p=q;tr.append(r)
 i,j=len(a),len(b);path=[]
 while i or j:
  c=tr[i][j];path.append(c);i-=c!='I';j-=c!='D'
 return p[-1],''.join(path[::-1])
def can(w):
 return min(tuple(sorted(''.join(p[int(a)] for a in (x if s==0 else x[::-1])) for x in w)) for p in permutations('0123') for s in (0,1))
D=Counter();H=defaultdict(Counter);A=Counter();allw=[]
for f in sys.argv[1:]:
 for l in open(f):
  if l.startswith('CODE '):
   w=tuple(l.split()[1:]);assert len(set(w))==9 and all(len(x)==12 for x in w)
   ds=[]
   for a,b in combinations(w,2):
    assert sum(x!=y for x,y in zip(a,b))==10
    for x,y in ((a,b),(b,a)):
     for i in range(12):
      for j in range(i,12):assert sum(x[k]==y[k+1] for k in range(i,j))-sum(x[k]==y[k] for k in range(i,j+1))<=1
    ds.append(dp(a,b)[0])
   D[min(ds)]+=1;u=can(w);A[u]+=1;H[u]=Counter(ds);allw.append(w)
   assert min(ds)<10
print('full minimum distances',sorted(D.items()),'unoriented arrays',len(A))
for w,n in sorted(A.items()):
 h=H[w]
 if min(h)!=9:continue
 hits=[(a,b,*dp(a,b)) for a,b in combinations(w,2) if dp(a,b)[0]==9]
 print('closest orbit multiplicity',n,'histogram',sorted(h.items()),'words',*w)
 print('one shortest path',*hits[0])
