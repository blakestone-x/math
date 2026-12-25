from random import Random
rng=Random(169)
M=[1,1,2];q=[1,0,1]
for n in range(3,28):M.append(M[-2]+M[-3]);q.append(q[-2]+q[-3])
pathcases=cyclecases=tailcases=0
for n in range(6,26):
 sets=[]
 def rec(a):
  if a[-1]>=n-2:sets.append(a);return
  for j in (2,3):
   if a[-1]+j<n:rec(a+(a[-1]+j,))
 rec((0,));rec((1,))
 assert len(sets)==M[n]
 A=sum(0 in a for a in sets);B=sum(1 in a for a in sets)
 C=sum(0 in a and 4 in a for a in sets);D=sum(1 in a and 4 in a for a in sets)
 assert (A,B,C,D)==(M[n-2],M[n-3],M[n-6],M[n-6])
 assert 128*C*(A-B)>=M[n]**2
 pathcases+=1
for n in range(6,27,2):
 Z=set()
 def cyc(a):
  if n-a[-1] in (2,3):Z.add(a)
  for j in (2,3):
   if a[-1]+j<=n-2:cyc(a+(a[-1]+j,))
 cyc((0,));sets=set()
 for t in Z:
  for k in range(n):sets.add(tuple(sorted((x+k)%n for x in t)))
 assert len(sets)==2*q[n-2]+3*q[n-3]
 assert sum(0 in a for a in sets)==q[n]
 assert sum(0 in a and 3 in a for a in sets)==q[n-3]
 cov=len(sets)*q[n-3]-q[n]**2
 assert cov==2*q[n-3]**2-q[n-2]**2>0 and 841*cov>=len(sets)**2
 cyclecases+=1
def mis(n,edges):
 N=[0]*n
 for i,j in edges:N[i]|=1<<j;N[j]|=1<<i
 out=[]
 for s in range(1<<n):
  if any(s>>i&1 and N[i]&s for i in range(n)):continue
  if any(not(s>>i&1) and not(N[i]&s) for i in range(n)):continue
  out.append(s)
 return out
for n in range(6,12):
 for _ in range(15):
  edges={(i,i+1) for i in range(4)}
  cols=[i%2 for i in range(5)]+[rng.randrange(2) for i in range(n-5)]
  cols[5]=1-cols[4];edges.add((4,5))
  for i in range(4,n):
   for j in range(i+1,n):
    if cols[i]!=cols[j] and rng.randrange(2)==0:edges.add((i,j))
  S=mis(n,edges);R=mis(n-4,{(i-4,j-4) for i,j in edges if i>=4})
  A=sum(s&1>0 for s in S);B=sum(s&2>0 for s in S);C=sum(s&1>0 for s in R);D=len(R)-C
  assert A-B==D and C>0 and D>0
  assert sum(s&1>0 and s&16>0 for s in S)==C
  assert sum(s&2>0 and s&16>0 for s in S)==C
  tailcases+=1
print('Exact all-length support: paths',pathcases,'even cycles',cyclecases,'arbitrary bipartite pendant examples',tailcases)
