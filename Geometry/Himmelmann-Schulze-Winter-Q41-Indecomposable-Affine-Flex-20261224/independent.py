from itertools import combinations
from sympy import Matrix
V= [(0,0,0,0),(0,0,1,0),(0,0,0,1),
 (1,1,0,0),(1,1,-1,0),(1,1,0,-1),
 (1,0,0,0),(1,0,1,0),(0,1,0,-1),(0,1,0,0),(0,1,-1,0),(0,1,-1,1)]
A=Matrix([(*v,1) for v in V])
F=set(); valid=0
for I in combinations(range(12),4):
 N=A[list(I),:].nullspace()
 if len(N)!=1: continue
 valid+=1
 m=list(A*N[0])
 if min(m)>=0 or max(m)<=0:
  F.add(frozenset(i for i,h in enumerate(m) if h==0))
faces={frozenset(range(12))}
for F0 in sorted(F,key=lambda x:tuple(sorted(x))):
 faces|={s&F0 for s in faces}
E={s for s in faces if len(s)==2}; T={s for s in faces if len(s)==3}
assert all((V[i][0]-V[j][0])*(V[i][1]-V[j][1])==0 for i,j in E)
assert len(F)==10 and len(E)==29 and len(T)==14
# Direct dependency rank for each oriented edge, all two-dimensional faces.
edges=sorted(tuple(sorted(s)) for s in E)
index={e:i for i,e in enumerate(edges)}
rows=[]
for face in faces:
 if len(face)<3: continue
 a=min(face)
 if Matrix([[V[v][l]-V[a][l] for l in range(4)] for v in face]).rank()!=2: continue
 adjacency={v:sorted(w for w in face if tuple(sorted((v,w))) in index) for v in face}
 assert all(len(w)==2 for w in adjacency.values())
 cyc=[a,adjacency[a][0]]
 while True:
  nxt=next(w for w in adjacency[cyc[-1]] if w!=cyc[-2])
  if nxt==a: break
  cyc.append(nxt)
 assert len(cyc)==len(face)
 for l in range(4):
  row=[0]*len(edges)
  for u,v in zip(cyc,cyc[1:]+cyc[:1]):
   row[index[tuple(sorted((u,v)))]]=V[v][l]-V[u][l]
  rows.append(row)
rank=Matrix(rows).rank()
assert rank==28
print('valid hyperplanes:',valid,'facets:',len(F),'faces:',len(faces),'edges:',len(E),'triangles:',len(T),'direct multiplier rank:',rank,'nullity:',29-rank)
