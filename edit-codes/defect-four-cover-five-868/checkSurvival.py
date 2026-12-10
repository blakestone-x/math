import sys,itertools,collections
def ed(a,b):
 p=list(range(len(b)+1))
 for i,x in enumerate(a,1):
  q=[i]
  for j,y in enumerate(b,1):q.append(min(q[-1]+1,p[j]+1,p[j-1]+(x!=y)))
  p=q
 return p[-1]
C=collections.Counter()
for l in sys.stdin:
 if not l.startswith('CODE '):continue
 w=tuple(l.split()[1:])
 assert len(set(w))==9 and all(len(x)==12 for x in w)
 d=[]
 for x,y in itertools.combinations(w,2):
  assert sum(a!=b for a,b in zip(x,y))==10
  d.append(ed(x,y))
 C[min(d)]+=1
 if min(d)>=10:print('WIN',*w)
print('phased arrays',sum(C.values()),'minimum distance histogram',sorted(C.items()))
