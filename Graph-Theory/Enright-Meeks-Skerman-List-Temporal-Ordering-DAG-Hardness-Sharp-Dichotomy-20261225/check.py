import itertools,random
random.seed(391)
def construct(cnf):
 occ={}
 for j,C in enumerate(cnf):
  for z,l in enumerate(C):occ.setdefault(abs(l),[]).append((j,z,l))
 jobs=[];prec=[];slots=0;pair={}
 def job(L):
  jobs.append(set(L));return len(jobs)-1
 for v,ls in sorted(occ.items()):
  q=len(ls)+2;low=list(range(slots,slots+q));high=list(range(slots+q,slots+2*q));slots+=2*q
  A=[job([a,b]) for a,b in zip(low,high)]
  B=[job([low[i],high[i]]) for i in (0,q-1)]
  prec+=list(zip(A,A[1:]))+[(B[0],B[1])]
  for i,(j,z,l) in enumerate(ls,1):pair[j,z]=(low[i],high[i])
 for j,C in enumerate(cnf):
  D=list(range(slots,slots+3));slots+=3
  # True corresponds A taking low, so free high iff positive.
  job([pair[j,z][1 if l>0 else 0] for z,l in enumerate(C)])
  for z in range(3):job([*pair[j,z],D[z]])
  for _ in range(2):job(D)
 assert len(jobs)==slots and max(map(len,jobs),default=0)<=3
 return jobs,prec
def feasible(jobs,prec):
 chains={i for p in prec for i in p}
 def rec(D):
  while True:
   if any(not S for S in D):return False
   fixed=[next(iter(S)) for S in D if len(S)==1]
   if len(set(fixed))!=len(fixed):return False
   fs=set(fixed);new=[S-FS if len(S)>1 else S.copy() for S in D for FS in [fs]]
   if any(not S for S in new):return False
   for a,b in prec:
    if not new[a] or not new[b]:return False
    new[a]={x for x in new[a] if x<max(new[b])}
    if not new[a]:return False
    new[b]={x for x in new[b] if x>min(new[a])}
   if new==D:break
   D=new
  unsettled=[i for i in chains if len(D[i])>1]
  if unsettled:
   i=min(unsettled,key=lambda j:len(D[j]))
   return any(rec([({x} if j==i else S.copy()) for j,S in enumerate(D)]) for x in D[i])
  # generic perfect matching on remaining lists
  M={}
  def augment(i,seen):
   for x in D[i]:
    if x in seen:continue
    seen.add(x)
    if x not in M or augment(M[x],seen):M[x]=i;return True
   return False
  return all(augment(i,set()) for i in range(len(D)))
 return rec(jobs)
def sats(cnf,n):
 return any(all(any(a[abs(l)-1]==(l>0) for l in C) for C in cnf) for a in itertools.product([False,True],repeat=n))
cases=[([tuple(s*x for s,x in zip(signs,(1,2,3))) for signs in itertools.product((-1,1),repeat=3)],3)]
for _ in range(100):
 n=random.randint(3,7);m=random.randint(1,14)
 F=[tuple(x*random.choice((-1,1)) for x in random.sample(range(1,n+1),3)) for _ in range(m)]
 cases.append((F,n))
for F,n in cases:
 assert feasible(*construct(F))==sats(F,n),F
print(len(cases),'exact SAT versus generic chain-list CSP/matching regressions PASS')
