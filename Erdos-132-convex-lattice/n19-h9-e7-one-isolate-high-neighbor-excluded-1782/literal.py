from itertools import combinations
from collections import Counter
H=set(range(9))
pairs=list(combinations(sorted(H),2))
def pair(i,j):return tuple(sorted((i,j)))
opposite={}
for a,b,c,d in combinations(sorted(H),4):
 for u,v in [((a,b),(c,d)),((a,d),(b,c))]:
  opposite[u,v]=opposite[v,u]={(a,c),(b,d)}
def ext(mask,tail):
 if len(mask)==7:yield set(mask)
 elif len(mask)<7:
  for z,f in enumerate(tail):
   yield from ext(mask+[f],[w for w in tail[z+1:] if (w,f) not in opposite or opposite[w,f]&G])
def diam(g,tail):
 if len(set().union(*g))>=8:yield g
 for i,v in enumerate(tail):yield from diam(g|{v},[w for w in tail[i+1:] if (w,v)not in opposite])
def outer(E):
 return {w for u in H for w in [sorted([(sum(y)-u)%9 for y in E if u in y])][0][1:-1] for w in [(w+u)%9]}
def nb(E,i):return {sum(e)-i for e in E if i in e}
def end(E):return {w for u in H for w in sorted(nb(E,u),key=lambda t:(t-u)%9)[1:-1]}
tot=[Counter(),Counter()];ct=[Counter(),Counter()];rem=[Counter(),Counter()];nw=Counter()
for G in diam(set(),pairs):
 u=set().union(*G)-end(G)
 if 0 not in u:continue
 for C0 in combinations(sorted(u-{0}),5):
  C=(0,)+C0; S=set(C)
  induce={e for e in G if set(e)<=S}
  for k in (0,1):
   if induce!={(0,C[2]),(0,C[3]),(C[1],C[4+k])}:continue
   V=H-S
   def before(v):return sum(j<v for j in C)-1
   def ends(i):return {C[i],C[(i+1)%6]}
   effective=[{0,3,4,5},{1,3,4,5}][k]
   for v in V:
    if nb(G,v)&S:effective.discard(before(v))
   if len(effective)<3:continue
   tail=[f for f in pairs if f not in G and all((w,f)not in opposite or opposite[w,f]<=G for w in G)]
   for M in ext([],tail):
    if any(j in S and pair(i,j) in M for i in H for j in sorted(nb(G|M,i),key=lambda t:(t-i)%9)[1:-1]):continue
    ok=True;used=set()
    for v in sorted(V):
     if nb(G,v)&S:continue
     ne=nb(M,v)&S
     if len(ne)>1:
      i=next((i for i in range(6) if ends(i)==ne),-1)
      if i<0 or i in used:ok=False
      used.add(i)
    if not ok:continue
    letters=['BPEFQA','BQFEAP'][k]
    L={v:letters[i] for i,v in enumerate(C)}
    degrees={''.join(sorted((L[a],L[b]))) for a,b in M if a in S and b in S}
    base={'BQ','FP'}; crown=[['AP','AE'],['AQ','AB']][k]
    assert degrees<=base|set(crown)
    for mask in combinations(effective-used,3):
     if [{0,3},{1,5}][k]<=set(mask):continue
     mode=int([3,1][k] in mask)
     job=-len(degrees) if len(degrees)<3 else 3 if not base<=degrees else 2 if len(degrees)==4 else int(crown[1] in degrees)
     B,P,E,F,Q,A= C if k==0 else C[-1:]+C[:-1]
     def st(x,y):return 2 if pair(x,y)in G else 1 if pair(x,y)in M else 0
     options=[]
     for W in sorted(nb(G,A)):
      if not (st(W,Q) and st(W,B)): continue
      assert st(W,Q)+st(W,B)<4
      rev=st(P,A)==0 and st(E,A)==1
      b,p,e,q=(Q,E,P,B) if rev else (B,P,E,Q)
      idx=k+2*rev
      word=[b,F,p,W,e,q,A] if rev else [b,p,W,e,F,q,A]
      assert sorted(word,key=lambda j:((b-j if rev else j-b)%9))==word
      assert {frozenset([A,b]),frozenset([A,q])}<={frozenset(ends(j))for j in mask}
      assert all(st(v,z)==2 for v,z in[(W,A),(p,q),(b,e)])
      assert all(st(v,z)==0 for v,z in[(q,A),(b,A),(p,W),(p,b),(e,W),(e,q)])
      assert all(st(v,z)<2 for v,z in[(p,A),(p,e),(e,A),(b,q)])
      O,N,L,T=[(b,e,q,p),(p,q,e,b),(q,p,b,e),(e,b,p,q)][idx]
      assert st(O,F)==st(O,N)==2 and st(N,F)==st(L,F)==st(A,F)==0 and st(T,F)<2
      sign=1 if ((word.index(F)-word.index(O))%7)<((word.index(N)-word.index(O))%7) else -1
      assert sign==[-1,1,1,-1][idx]
      options.append((st(p,A),2*(st(W,b)-1)+(st(W,q)-1),idx))
     nw[k,len(options)]+=1
     if options:tot[k][options[0]]+=1
     if job<0:
      if options:ct[k][options[0]]+=1
      else:rem[k][''.join(str(C.index(z))for e in sorted(M)if set(e)<=S for z in e)]+=1
for R in (tot,ct,rem):print(*[sorted(i.items())for i in R],sep='\n')
print(nw)
