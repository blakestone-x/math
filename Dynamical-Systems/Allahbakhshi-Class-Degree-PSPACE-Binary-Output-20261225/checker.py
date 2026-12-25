import random,itertools,collections
R=random.Random(391855)
def rejected(Q,I,F,T):
 q=collections.deque([(frozenset(I),'')]);seen={frozenset(I)}
 while q:
  S,w=q.popleft()
  if not (S&F):return w
  for c in '01':
   V=frozenset(b for a,b,k in T if a in S and k==c)
   if V not in seen:seen.add(V);q.append((V,w+c))
 return None

def prepare(Q,I,F,T):
 start=max(Q)+1;accept=start+1
 TT=T+[(start,i,'0') for i in I]+[(start,accept,'1'),(accept,accept,'0'),(accept,accept,'1')]
 FF=F|{start,accept};QQ=Q|{start,accept}
 reach={start};co=set(FF)
 while True:
  new=reach|{v for u,v,k in TT if u in reach}
  if new==reach:break
  reach=new
 while True:
  new=co|{u for u,v,k in TT if v in co}
  if new==co:break
  co=new
 K=reach&co
 return K,{start},FF&K,[e for e in TT if e[0] in K and e[1] in K]
def expand(Q,I,F,T):
 E=[('A','A','0'),('A','A','1')]+T+[('A',j,'#') for j in I]+[(j,'A','#') for j in F]
 C={'0':'0','1':'10','#':'11'};X=[]
 for k,(a,b,l) in enumerate(E):
  w=C[l];p=[a]+[(k,i) for i in range(1,len(w))]+[b]
  X += [(p[i],p[i+1],x,k,i,a=='A') for i,x in enumerate(w)]
 return X
def enc(w):return ''.join({'0':'0','1':'10','#':'11'}[c] for c in w)
# Keep endpoint/middle reachability as boolean sets, independent finite exact route computation
def maps(E,w,j):
 paths={(i,i,None) for i,e in enumerate(E) if e[2]==w[0]}
 for k,c in enumerate(w[1:],1):
  paths={(a,i,i if k==j else m) for a,b,m in paths for i,e in enumerate(E) if e[2]==c and E[b][1]==e[0]}
 D=collections.defaultdict(set)
 for a,b,m in paths:D[a,b].add(m)
 return D
def depth1(D):return bool(D and set.intersection(*D.values()))
u=v=checks=0
for _ in range(160):
 n=R.randint(1,3);Q=set(range(n));I={i for i in Q if R.random()<.7};F={i for i in Q if R.random()<.6};T=[(i,j,c) for i in Q for j in Q for c in '01' if R.random()<.5]
 w=rejected(Q,I,F,T);E=expand(*prepare(Q,I,F,T))
 if w is None:
  u+=1
  for l in range(3,8):
   for word in itertools.product('01',repeat=l):
    word=''.join(word)
    for j in range(1,l-1):
     D=maps(E,word,j);assert D and not depth1(D);checks+=1
  W='0'+enc('0#0#0');j=1+len(enc('0#'));D=maps(E,W,j)
  assert not depth1(D)
  # any two expanded edges covering every route endpoint set
  assert any(all((a in S or b in S) for S in D.values()) for a,b in itertools.combinations(range(len(E)),2));checks+=1
 else:
  v+=1;ww='0'+w;W='0'+enc('##'+ww+'#');j=1+len(enc('##'));D=maps(E,W,j)
  assert depth1(D);checks+=1
print('universal',u,'nonuniversal',v,'checks',checks,'PASS')
