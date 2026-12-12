from itertools import combinations
import json
N=13
E=list(combinations(range(N),2));ID={e:i for i,e in enumerate(E)}
def ix(a,b):return ID[tuple(sorted((a,b)))]
Q=[(ix(a,c),ix(b,d),ix(a,b),ix(c,d),ix(a,d),ix(b,c)) for a,b,c,d in combinations(range(N),4)]
def side(a,b,x):return (x-a)%N<(b-a)%N
def propagate(M):
 while True:
  changed=False
  for a,b,c,d,e,f in Q:
   for p,q in [(c,d),(e,f)]:
    good=[(A,B,C,D) for A in M[a] for B in M[b] for C in M[p] for D in M[q] if min(A,B)>min(C,D) or max(A,B)>max(C,D)]
    if not good:return False
    for j,k in enumerate((a,b,p,q)):
     v=M[k]&{g[j] for g in good}
     if not v:return False
     if v!=M[k]:M[k]=v;changed=True
  groups={}
  for a,b in E:
   if len(M[ix(a,b)])!=1:continue
   color=next(iter(M[ix(a,b)]));maps=[]
   for A,B in [(a,b),(b,a)]:
    d={}
    for x in range(N):
     if x in (A,B):continue
     p,q=M[ix(A,x)],M[ix(B,x)]
     if len(p)==len(q)==1:
      key=(side(A,B,x),next(iter(p)),next(iter(q)))
      if key in d:return False
      d[key]=x
    maps.append((A,B,d))
   groups.setdefault(color,[]).extend(maps)
  for maps in groups.values():
   for (a,b,F),(c,d,G) in combinations(maps,2):
    for flip in [False,True]:
     pairs=[(a,c),(b,d)]+[(v,G[(key[0]^flip,key[1],key[2])]) for key,v in F.items() if (key[0]^flip,key[1],key[2]) in G]
     if len({x for x,y in pairs})!=len(pairs) or len({y for x,y in pairs})!=len(pairs):return False
     for (x,y),(u,v) in combinations(pairs,2):
      i,j=ix(x,u),ix(y,v);s=M[i]&M[j]
      if not s:return False
      if M[i]!=s:M[i]=s;changed=True
      if M[j]!=s:M[j]=s;changed=True
  if not changed:return True
visits=0;leaves=set()
def dfs(M):
 global visits
 visits+=1
 if visits%10000==0:print("progress",visits,len(leaves),file=__import__("sys").stderr,flush=True)
 if not propagate(M):return
 choices=[i for i,x in enumerate(M) if len(x)>1]
 if not choices:leaves.add(tuple(next(iter(x)) for x in M));return
 i=min(choices,key=lambda i:(len(M[i]),i))
 for x in sorted(M[i]):
  T=[set(s) for s in M];T[i]={x};dfs(T)
M=[]
for a,b in E:
 k=min(b-a,N-b+a);M.append({8} if k==6 else {k,k+1,k+2})
dfs(M)
assert len(leaves)==21
for w in leaves:
 for k in range(1,7):assert len({w[i] for i,(a,b) in enumerate(E) if min(b-a,N-b+a)==k})==1
r={'vertices':N,'visits':visits,'distinct_leaves':len(leaves),'words':sorted(leaves)}
print(json.dumps(r))
