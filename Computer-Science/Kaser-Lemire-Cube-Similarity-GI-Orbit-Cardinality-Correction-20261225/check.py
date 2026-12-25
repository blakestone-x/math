import itertools,math,random
random.seed(442)
def permute(S,ps):
 return frozenset(tuple(p[i] for p,i in zip(ps,t)) for t in S)
def analyze(shape,S):
 d=len(shape); perms=[list(itertools.permutations(range(n))) for n in shape]
 total=math.prod(math.factorial(n) for n in shape)
 orbit=set();aut=0
 for ps in itertools.product(*perms):
  image=permute(S,ps);orbit.add(image);aut+=image==S
 assert len(orbit)*aut==total
 cls=[];weights=[];maps=[]
 for j,n in enumerate(shape):
  D={}
  for i in range(n):
   sl=frozenset(t[:j]+t[j+1:] for t in S if t[j]==i)
   D.setdefault(sl,[]).append(i)
  groups=list(D.values());cls.append(groups);weights.append([len(g) for g in groups])
  maps.append({i:k for k,g in enumerate(groups) for i in g})
 Q=frozenset(tuple(M[i] for M,i in zip(maps,t)) for t in S)
 Qaut=0
 qperms=[list(p for p in itertools.permutations(range(len(W))) if all(W[i]==W[p[i]] for i in range(len(W)))) for W in weights]
 for ps in itertools.product(*qperms):Qaut+=permute(Q,ps)==Q
 kernel=math.prod(math.factorial(x) for W in weights for x in W)
 assert aut==kernel*Qaut and len(orbit)==total//kernel//Qaut
 return len(orbit),aut,Qaut
ncase=0
for shape in [(2,2),(2,2,2),(3,2,2)]:
 P=list(itertools.product(*(range(n) for n in shape)))
 for mask in range(1<<len(P)) if len(P)<=8 else [random.randrange(1<<len(P)) for _ in range(100)]:
  S=frozenset(t for i,t in enumerate(P) if mask>>i&1);analyze(shape,S);ncase+=1
for n in range(2,6):
 S=frozenset((i,i) for i in range(n))
 assert analyze((n,n),S)==(math.factorial(n),math.factorial(n),math.factorial(n))
print(ncase+4,'exact orbit, automorphism, twin quotient checks PASS')
