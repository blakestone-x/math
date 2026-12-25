import random,itertools
rng=random.Random(251225)
def subsets(a):
  a=list(a)
  return (set(a[j] for j in range(len(a)) if m>>j&1) for m in range(1<<len(a)))
def brute(adj):
  n=len(adj)
  for k in range(n+1):
    for S in itertools.combinations(range(n),k):
      S=set(S);R=[frozenset(adj[v]&S) for v in range(n) if v not in S]
      if all(R) and len(R)==len(set(R)):return k
  raise AssertionError
def dp(adj,C,cliques):
  ans=len(adj)
  for A in subsets(C):
    B=sorted(set(C)-A); cd=[frozenset(adj[c]&A) for c in B]
    pairs=list(itertools.combinations(range(len(B)),2))
    need=frozenset((i,j) for i,j in pairs if cd[i]==cd[j])
    states={(frozenset(),need,(0,)*len(B)):len(A)}
    for Q in cliques:
      types={}
      for v in Q:types.setdefault(frozenset(adj[v]&set(C)),[]).append(v)
      options=[]
      for U in subsets(types):
        codes=[frozenset(t&A) for t in U]
        if len(set(codes))!=len(codes):continue
        W=set(Q)-{types[t][0] for t in U}
        if not W and not all(codes):continue
        N=[adj[c]&W for c in B]
        dif=frozenset((i,j) for i,j in pairs if N[i]!=N[j])
        z=tuple(0 if not N[i] else (1 if N[i]==W and cd[i] in codes else 2) for i in range(len(B)))
        options.append((frozenset(codes) if not W else frozenset(),dif,z,len(W)))
      nxt={}
      for (used,need,old),cost in states.items():
        for new,dif,z,w in options:
          if used&new:continue
          state=(used|new,need-dif,tuple(old[i] if z[i]==0 else z[i] if old[i]==0 else 2 for i in range(len(B))))
          nxt[state]=min(nxt.get(state,len(adj)+1),cost+w)
      states=nxt
    for (used,need,old),cost in states.items():
      if not need and all(x==2 or (x==0 and cd[i] and cd[i] not in used) for i,x in enumerate(old)):ans=min(ans,cost)
  return ans
def random_instance():
  k=rng.randrange(5); C=list(range(k)); cl=[]; n=k
  while n<rng.randrange(k+1,13):
    q=min(rng.randrange(1,5),13-n)
    cl.append(list(range(n,n+q)));n+=q
  A=[set() for _ in range(n)]
  def edge(x,y):A[x].add(y);A[y].add(x)
  for a,b in itertools.combinations(C,2):
    if rng.random()<.4:edge(a,b)
  for Q in cl:
    for a,b in itertools.combinations(Q,2):edge(a,b)
    for a in C:
      for b in Q:
        if rng.random()<.4:edge(a,b)
  return A,C,cl
for _ in range(1200):
  A,C,Q=random_instance()
  assert dp(A,C,Q)==brute(A),(A,C,Q,dp(A,C,Q),brute(A))
print('PASS general DP 1200 instances')
def construct(triples, N):
  k=(N-1).bit_length()+2; C=list(range(k)); n=3*k+3*len(triples)
  A=[set() for _ in range(n)]; Q=[]
  def edge(x,y):A[x].add(y);A[y].add(x)
  for i in C:
    for v in [k+2*i,k+2*i+1]:edge(i,v);Q.append([v])
  for j,T in enumerate(triples):
    R=list(range(3*k+3*j,3*k+3*j+3));Q.append(R)
    for x,y in itertools.combinations(R,2):edge(x,y)
    for v,u in zip(R,T):
      for i in C:
        if i<2 or u>>(i-2)&1:edge(v,i)
  return A,C,Q
for _ in range(120):
  N=rng.randrange(3,8);T=rng.sample(list(itertools.combinations(range(N),3)),rng.randrange(1,min(5,len(list(itertools.combinations(range(N),3))))+1))
  nu=max(len(S) for S in subsets(range(len(T))) if len(set(x for i in S for x in T[i]))==3*len(S))
  A,C,Q=construct(T,N); val=dp(A,C,Q); assert val==2*len(C)+len(T)-nu
  if len(A)<=18:assert brute(A)==val
print('PASS triple-packing reduction 120')
