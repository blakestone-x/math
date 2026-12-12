import sys,itertools,collections
def align(x,y):
 n=len(x);p=list(range(n+1));back=[list('D'+'I'*n)]
 for i,a in enumerate(x,1):
  q=[i];r=['D']
  for j,b in enumerate(y,1):
   h=min((p[j-1]+int(a!=b),'S' if a!=b else '='),(p[j]+1,'D'),(q[j-1]+1,'I'))
   q.append(h[0]);r.append(h[1])
  p=q;back.append(r)
 i=j=n;ops=[]
 while i or j:
  h=back[i][j];ops.append(h);i-=h!='I';j-=h!='D'
 return p[-1],''.join(ops[::-1])
def canonical(w):
 return min(tuple(sorted(''.join(p[int(a)] for a in (s if r==0 else s[::-1])) for s in w)) for p in itertools.permutations('0123') for r in (0,1))
def check(w):
 assert len(set(w))==9 and all(len(z)==12 for z in w)
 for x,y in itertools.permutations(w,2):
  assert sum(a!=b for a,b in zip(x,y))==10
  for a in range(12):
   for b in range(a,12):
    m=sum(x[k]==y[k+1] for k in range(a,b));d=sum(x[k]==y[k] for k in range(a,b+1))
    assert m-d<=1
 vals=collections.Counter();witness=None
 for x,y in itertools.combinations(w,2):
  d,op=align(x,y);vals[d]+=1
  if d==8:witness=(x,y,op)
 assert vals[8]==1 and witness
 return tuple(sorted(vals.items())),witness
rows=[tuple(l.split()[1:]) for l in sys.stdin if l.startswith('CODE ')]
assert len(rows)==6
for w in rows:check(w)
T=collections.Counter(map(canonical,rows))
print(f'{len(rows)} candidates; {len(T)} edit-symmetry orbits')
for i,(w,n) in enumerate(sorted(T.items()),1):
 v,(x,y,op)=check(w);print(f'orbit {i} multiplicity {n} distance histogram {dict(v)} witness {x} {y} path {op}')
