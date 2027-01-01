from itertools import combinations
import random
rng=random.Random(1700)
def convex(adj,R):
 n=len(adj); remaining=((1<<n)-1)^R
 while remaining:
  comp=0; todo=remaining&-remaining
  while todo:
   i=(todo&-todo).bit_length()-1;bit=1<<i
   todo^=bit
   if comp&bit: continue
   comp|=bit
   todo|=adj[i]&remaining&~comp
  remaining&=~comp
  neigh=0; tmp=comp
  while tmp:
   bit=tmp&-tmp;tmp^=bit;neigh|=adj[bit.bit_length()-1]
  neigh&=R
  tmp=neigh
  while tmp:
   bit=tmp&-tmp;tmp^=bit
   if neigh&~(adj[bit.bit_length()-1]|bit): return False
 return True
def formula(neigh,R,k):
 X=R&((1<<k)-1);exc=0
 for j,H in enumerate(neigh):
  if (R>>(k+j))&1 and H&~X:
   if X&~H: return False
   exc+=1
 return exc<=1
def oracle(neigh,k,A,w):
 K=(1<<k)-1;n=k+len(neigh)
 ans=[-1]*(A.bit_count()+1)
 for z in [-1]+list(range(len(neigh))):
  Kp=K if z<0 else neigh[z]
  forced=0 if z<0 else 1<<(k+z)
  allowed=Kp
  for j,H in enumerate(neigh):
   if j!=z and H&~Kp==0: allowed|=1<<(k+j)
  ground=A&allowed
  clique_uncount=Kp&~A
  # weighted hypergraph oracle brute on all subset cardinalities
  Y=ground
  while True:
   q=Y.bit_count()+(A&forced).bit_count()
   X=(Y&Kp)|clique_uncount
   val=sum(w[i] for i in range(k) if (X>>i)&1)
   if z>=0:val+=w[k+z]
   for j,H in enumerate(neigh):
    v=1<<(k+j)
    if v&allowed and H&~X==0 and (Y&v or not A&v):val+=w[k+j]
   ans[q]=max(ans[q],val)
   # map Y to convex set by dropping unsafe and fill
   R=X|forced
   for j,H in enumerate(neigh):
    v=1<<(k+j)
    if v&allowed and H&~X==0 and (Y&v or not A&v):R|=v
   while (A&R).bit_count()<q:
    missing=Kp&A&~R
    if missing:R|=missing&-missing
    else:
     missing=allowed&A&~R
     assert missing
     R|=missing&-missing
   assert formula(neigh,R,k) and (A&R).bit_count()==q
   assert sum(w[i] for i in range(n) if R>>i&1)>=val
   if Y==0:break
   Y=(Y-1)&ground
 return ans
cnt=profiles=0
for k,l in [(0,3),(1,3),(2,3),(3,3),(4,3)]:
 n=k+l;K=(1<<k)-1
 for mask in range(1<<(k*l)):
  neigh=[(mask>>(j*k))&K for j in range(l)]
  adj=[(K^(1<<i)) if i<k else neigh[i-k] for i in range(n)]
  for j,H in enumerate(neigh):
   for i in range(k):
    if H>>i&1:adj[i]|=1<<(k+j)
  valid=[]
  for R in range(1<<n):
   a=convex(adj,R);b=formula(neigh,R,k)
   assert a==b,(k,l,mask,R,a,b)
   if a:valid.append(R)
   cnt+=1
  for _ in range(2):
   A=rng.randrange(1<<n); w=[rng.randrange(7) for _ in range(n)]
   p=[-1]*(A.bit_count()+1)
   for R in valid:
    q=(A&R).bit_count()
    p[q]=max(p[q],sum(w[i] for i in range(n) if R>>i&1))
   assert oracle(neigh,k,A,w)==p,(k,l,mask,A,w,p,oracle(neigh,k,A,w))
   profiles+=1
print('PASS:',cnt,'convexity sets,',profiles,'random full arbitrary-designation weighted profiles')
# Reverse many-one reductions: independent component-neighborhood check
rev_count=rev_cases=0
for n in range(1,4):
    Hs=range(1<<n)
    for m in range(3):
      for es in combinations(Hs,m):
       for q0 in range(n+1):
        edges=[e for e in es if e.bit_count()<=q0]
        m2=len(edges); ws=[1+(i%3) for i in range(m2)]
        opt=max(sum(w for e,w in zip(edges,ws) if e&~X==0)
                for X in Hs if X.bit_count()==q0)
        for total in [False,True]:
         B=m2+1 if total else 1
         dummies=m2 if total else 0
         k=n*B+dummies; N=k+m2; K=(1<<k)-1
         incidence=[]
         for e in edges:
          h=0
          for v in range(n):
           if e>>v&1:h|=((1<<B)-1)<<(v*B)
          incidence.append(h)
         adj=[(K^(1<<i)) if i<k else incidence[i-k] for i in range(N)]
         for j,h in enumerate(incidence):
          for i in range(k):
           if h>>i&1:adj[i]|=1<<(k+j)
         Q=q0*B+m2 if total else q0
         AA=(1<<N)-1 if total else K
         best=-1
         for R in range(1<<N):
          if (AA&R).bit_count()!=Q:continue
          rev_count+=1
          if convex(adj,R):
           v=sum(w for j,w in enumerate(ws) if R>>(k+j)&1)
           best=max(best,v)
           X=sum(1<<j for j in range(n) if ((R>>(j*B))&((1<<B)-1))==(1<<B)-1)
           assert X.bit_count()<=q0
           assert sum(w for e,w in zip(edges,ws) if e&~X==0)>=v
         assert best==opt,(n,es,q0,total,opt,best)
         rev_cases+=1
print('PASS:',rev_cases,'reverse reduction instances;',rev_count,'exact-count candidate sets')
# Signed exact-only completion: independently enumerate token subsets.
def signed_oracle(neigh,k,A,w,q):
 n=k+len(neigh);K=(1<<k)-1; best=None; calls=0; candidates=0
 for z in [-1]+list(range(len(neigh))):
  Kp=K if z<0 else neigh[z]
  forced=0 if z<0 else 1<<(k+z)
  Lp=[k+j for j,H in enumerate(neigh) if j!=z and H&~Kp==0]
  verts=[i for i in range(k) if Kp>>i&1]+Lp
  qp=q-(A&forced).bit_count()
  if qp<0 or qp>sum(A>>i&1 for i in verts):continue
  S=sum(abs(w[i]) for i in verts);D=2*S+1; M=(n+1)*D+2*S+1;B=n+1
  blocks={}; cursor=0
  for i in verts:
   b=B if A>>i&1 else 1
   blocks[i]=((1<<b)-1)<<cursor;cursor+=b
  E=[]
  for i in verts:
   block=blocks[i]
   E.append((block,M*block.bit_count()))
   edge=block
   if i>=k:
    for j in range(k):
     if neigh[i-k]>>j&1:edge|=blocks[j]
   E.append((edge,D+w[i]))
  for r in range(sum(not (A>>i&1) for i in verts)+1):
   Q=qp*B+r; t=qp+r
   if Q>cursor:continue
   threshold=M*Q+D*t-S; value=-1
   for U in range(1<<cursor):
    if U.bit_count()!=Q:continue
    candidates+=1
    got=sum(a for edge,a in E if edge&~U==0)
    if got>=threshold:
     R=forced
     for i,block in blocks.items():
      assert (U&block)==0 or (U&block)==block
      if (U&block)==block:R|=1<<i
     assert formula(neigh,R,k) and (A&R).bit_count()==q
     assert got-M*Q-D*t+(0 if z<0 else w[k+z])==sum(w[i] for i in range(n) if R>>i&1)
    value=max(value,got)
   calls+=1
   if value>=threshold:
    val=value-M*Q-D*t+(0 if z<0 else w[k+z])
    best=val if best is None else max(best,val)
 return best,calls,candidates
signed_cases=signed_calls=signed_candidates=0
for k,l in [(0,3),(1,2),(2,1),(3,0),(2,2)]:
 n=k+l;K=(1<<k)-1
 for mask in range(1<<(k*l)):
  neigh=[(mask>>(j*k))&K for j in range(l)]
  adj=[(K^(1<<i)) if i<k else neigh[i-k] for i in range(n)]
  for j,H in enumerate(neigh):
   for i in range(k):
    if H>>i&1:adj[i]|=1<<(k+j)
  valid=[R for R in range(1<<n) if convex(adj,R)]
  # Limit token enumeration by up to two designated vertices.
  for __ in range(3):
   A=sum(1<<i for i in rng.sample(range(n),rng.randrange(min(n,2)+1)))
   w=[rng.randrange(-4,5) for _ in range(n)]
   for q in range(A.bit_count()+1):
    best,calls,cand=signed_oracle(neigh,k,A,w,q)
    opt=max(sum(w[i] for i in range(n) if R>>i&1)
            for R in valid if (A&R).bit_count()==q)
    assert best==opt,(k,l,mask,A,w,q,best,opt)
    signed_cases+=1;signed_calls+=calls;signed_candidates+=cand
print('PASS:',signed_cases,'signed profiles;',signed_calls,'token oracles;',signed_candidates,'candidate token sets')
