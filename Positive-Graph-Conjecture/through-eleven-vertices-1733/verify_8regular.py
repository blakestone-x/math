from itertools import combinations
def complement_cycles(lengths):
 n=sum(lengths); E=set(combinations(range(n),2)); s=0
 for l in lengths:
  for i in range(l):
   E.remove(tuple(sorted((s+i,s+(i+1)%l))))
  s+=l
 return n,E
def refine(n,E,I):
 adj=[set() for _ in range(n)]
 for a,b in E:adj[a].add(b);adj[b].add(a)
 P=[set(I),set(range(n))-set(I)]
 while True:
  Q=[]
  for A in P:
   d={}
   for v in A:d.setdefault(tuple(len(adj[v]&C) for C in P),set()).add(v)
   Q.extend(d.values())
  if len(Q)==len(P): return P
  P=Q
def edge_parity(E,P):
 idx={x:i for i,A in enumerate(P) for x in A}
 d={}
 for a,b in E:
  k=tuple(sorted((idx[a],idx[b])));d[k]=d.get(k,0)+1
 return [k for k,c in d.items() if c%2]
def stable(n,E):
 # stable involution with fixed independent, two exchanged shores no cross
 import itertools
 V=set(range(n)); A=[set() for _ in range(n)]
 for a,b in E:A[a].add(b);A[b].add(a)
 for k in range(1,n+1,2):
  for S in combinations(range(n),k):
   if any(b in A[a] for a,b in combinations(S,2)):continue
   R=V-set(S)
   for P in combinations(R,len(R)//2):
    Q=R-set(P)
    if any(A[p]&Q for p in P):continue
    for L in itertools.permutations(Q):
     f=dict(zip(P,L)); f.update({s:s for s in S}); 
     if all((b in A[a])==(f[b] in A[f[a]]) for a,b in combinations(list(P)+list(S),2)):return S,P,L
 return None
for lengths in [(11,),(8,3),(7,4),(6,5),(5,3,3),(4,4,3)]:
 n,E=complement_cycles(lengths); print(lengths, 'stable',stable(n,E))
 for k in range(3,0,-1):
  Is=[I for I in combinations(range(n),k) if all(tuple(sorted(pair)) not in E for pair in combinations(I,2))]
  if Is:break
 records={}
 for I in Is:
  P=refine(n,E,I); odd=edge_parity(E,P); sig=(tuple(sorted(map(len,P))), bool(odd))
  records.setdefault(sig,[]).append((I,P,odd))
 for sig,vals in records.items(): print(' ',sig,len(vals), vals[0])
