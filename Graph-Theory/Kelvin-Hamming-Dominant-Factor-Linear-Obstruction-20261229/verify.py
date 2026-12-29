from itertools import product,combinations
def board(v):
 k,t=divmod(v,7)
 if t==1:k-=1;t=8
 rows=[]
 off=[0]*4
 for j in range(4*k):
  c=j%4
  for z in range(4):
   row=[None]*4;row[c]=off[c]
   for i,l in enumerate(x for x in range(4) if x!=c): row[l]=off[l]+((z>>(0 if i==0 else 1))&1 if i<2 else ((z^(z>>1))&1))
   rows.append(row)
  off=[a+(1 if i==c else 2) for i,a in enumerate(off)]
 if t:
  base=off[:];variants=[base]+[base[:i]+[base[i]+a]+base[i+1:] for i in range(4) for a in range(1,t)]
  rows += [r for r in variants for _ in range(2)]
 assert all(set(r[i] for r in rows)==set(range(v)) for i in range(4))
 return rows
count=0;checks=0;part=0
for v in range(2,17):
 rows=board(v);q=len(rows)
 E=[1<< (4*j) for j in range(q)]
 cs=[[sum(E[j] for j,r in enumerate(rows) if r[i]==a) for a in range(v)] for i in range(4)]
 S={sum(s) for s in product(*cs)}
 assert len(S)==v**4
 count+=len(S)
 # Compare only positive E: symmetric difference automatically tested.
 shifts=E+[a-b for a,b in combinations(E,2)]
 for d in shifts:
  assert all(x+d not in S for x in S)
  checks+=len(S)
 if v<=10:
  P={sum(s) for s in product(*[c+[0] for c in cs])}
  assert len(P)==(v+1)**4;part+=len(P)
 print(v,q,len(S))
print("full",count,"E comparisons",checks,"partial",part)
def matchings(V):
 if not V: yield {};return
 a,*R=V
 yield from matchings(R)
 for b in R:
  for d in matchings([x for x in R if x!=b]):yield {**d,a:b,b:a}
def walk(ms,z,seq):
 edges=[]
 for i in seq:
  if z not in ms[i]:return
  y=ms[i][z];edges.append(tuple(sorted((z,y))));z=y
 return z,edges
graphs=complete=tri=nontri=0
for M in product(list(matchings(list(range(4)))),repeat=4):
 edges=[(i,x,y) for i,m in enumerate(M) for x,y in m.items() if x<y]
 if len({(x,y) for _,x,y in edges})!=len(edges):continue
 graphs+=1
 for z in range(4):
  for b in range(4):
   for a,c in combinations([i for i in range(4) if i!=b],2):
    p=walk(M,z,[a,b,c]);q=walk(M,z,[c,b,a])
    if p is None or q is None:continue
    complete+=1
    def sig(es):
     w=[0]*4
     for j,(x,y) in enumerate(es):
      w[x]+=(-1)**j;w[y]+=(-1)**j
     return w
    d=[x-y for x,y in zip(sig(p[1]),sig(q[1]))]
    target=[int(i==p[0])-int(i==q[0]) for i in range(4)]
    assert d==target
    if p[1]==q[1][::-1]:
     assert p[0]==q[0]==z;tri+=1
    else:nontri+=1
print("simple 4 matchings",graphs,"complete pairs",complete,"triangle",tri,"distinct color collision",nontri)
