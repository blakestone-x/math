from generate import *
def cap(U):
 A=sorted(set(sum(U,())))
 def sign(a,b,c):
  return 0 if c in (a,b) else 1 if (c-a)%n < (b-a)%n else -1
 def sides(V,a,b):
  S=[sign(a,b,c) for c in V]
  out=set(S)-{0}
  if S.count(0)>=2 or {-1,1}<=out:out.add(0)
  return out
 ears={};N={}
 for a in A:
  N[a]=S={b+c-a for b,c in U if a in (b,c)}
  ears[a]=[]
  for w in sorted(S):
   if (w-1)%n in S:continue
   t=(w+1)%n
   while t in S:t=(t+1)%n
   b=(w-1)%n
   V=[(b+k)%n for k in range((t-b)%n+1)]
   row=[sides(V,i,j) if (i,j)!=edge(b,t) else {sign(i,j,w)} for i,j in edges]
   ears[a].append(row)
  for u,v in U:
   if a in (u,v):continue
   W=[z for z in range(n) if sign(u,v,z)!=sign(u,v,a)]
   regions=[W]+([[a,u,v]] if u in S or v in S else [])
   spectra=[[sides(Y,i,j) for i,j in edges] for Y in regions]
   ears[a]=[new for X in ears[a] for Y in spectra
             if all(new:=[x&y for x,y in zip(X,Y)])]
 scores={}
 for a,b in combinations(A,2):
  s=set();k=epos[(a,b)]
  for Va in ears[a]:
   for Vb in ears[b]:
    if all(x&y for x,y in zip(Va,Vb)):s|=Va[k]&Vb[k]
  scores[a,b]=max(len(s-{0}),bool(s))
 return (19-n)+sum(scores.values()),scores
