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
labels=[Counter(),Counter()];beta=Counter()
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
     if job>=0:continue 
     B,P,E,F,Q,A=(C if k==0 else (C[0],C[5],C[3],C[2],C[1],C[4]))
     if any(nb(G|M,w)>=( {P,E} if k else {Q,B} )for w in nb(G,A)):labels[k]['high']+=1;continue
     hits=[]
     for X in sorted(V):
      if X not in nb(G,F) or not {E,Q}<=nb(M,X):continue
      word=sorted(C+(X,),key=lambda i:(i*(-1 if k else 1))%9)
      assert word==([B,X,P,A,E,F,Q]if k else [B,X,P,E,F,Q,A])
      assert {frozenset([F,Q]),frozenset([A,P if k else Q]),frozenset([A,E if k else B])}=={frozenset(ends(i)) for i in mask}
      assert {e for e in G if set(e)<=set(word)}=={pair(B,E),pair(B,F),pair(P,Q),pair(F,X)}
      marks={e for e in M if set(e)<=set(word)}-{pair(X,E),pair(X,Q)}
      marked=pair(P,F)in marks
      marks-={pair(P,F)}
      s=[P,E,Q,B]
      idx=[i for i,x in enumerate(s)if pair(A,x)in marks]
      assert all(i//2==k for i in idx) and len(idx)==2-int(marked)==len(marks)
      t=idx[0]; M0=s[t];N=s[t^2]
      assert pair(M0,N)in G and pair(A,N)not in G|M
      def first(t,u,v):return (word.index(u)-word.index(t))%7<(word.index(v)-word.index(t))%7
      assert first(M0,N,A)==(t%2==0)
      assert first(Q,X,P)
      hits.append((int(marked),t))
     labels[k][hits[0] if hits else 'remain']+=1
     if hits or k==0:continue
     B,A,E,F,Q,T=C
     assert not nb(G,Q)&S
     options=[]
     for P in sorted(nb(G,Q)):
      assert P in V
      for X in sorted(V-{P}):
       if X not in nb(G,F)or not {E,Q}<=nb(M,X):continue
       word=[B,X,P,A,E,F,Q,T]
       assert sorted(word)==word
       assert {e for e in G if set(e)<=set(word)}=={pair(B,E),pair(B,F),pair(P,Q),pair(F,X),pair(A,T)}
       marked=int(pair(P,F)in M)
       forced={pair(E,X),pair(Q,X),pair(P,F if marked else T)}
       actual={e for e in M if set(e)<=set(word)}
       assert len(actual)==5 and forced<=actual
       more=[name for name,i,j in [('BA',B,A),('ET',E,T),('QA',Q,A)] if pair(i,j)in actual]
       assert len(more)==2
       assert set(mask)in ({3,4,5},{1,3,4})
       for M0,N,sig in [(Q,P,True),(B,E,False)]:
        if pair(M0,A) not in M:continue
        def cw(i,j,t):return ((j-i)%9)<((t-i)%9)
        assert cw(M0,N,A)==cw(A,M0,T)==sig
        assert pair(N,A)not in G|M and pair(T,M0)not in G|M
       options.append((marked,*more,int(5 in mask)))
     assert options
     beta[options[0]]+=1
print(labels)
print(sorted(beta.items()))
