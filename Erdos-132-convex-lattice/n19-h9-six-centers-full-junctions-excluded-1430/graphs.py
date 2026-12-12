"""Six-center graph and retained-word certificate. Python 3 with assertions."""
from itertools import combinations
from collections import Counter
C=range(6)
pairs=list(combinations(C,2))
diag=[e for e in pairs if e[1]-e[0] in (2,3,4)]
def pair(i,j):return (min(i,j),max(i,j))
def crossing(e,f):
 a,b,c,d=sorted(e+f)
 return e in ((a,c),(b,d))
def parse(s):return {tuple(map(int,x)) for x in s.split()}
def ok(G):
 return all(1<=sum(i in e for e in G)<=2 for i in C) and all(
  set(e)&set(f) or crossing(e,f) for e,f in combinations(G,2))
def canon(G):
 return min(tuple(sorted(pair((s*i+t)%6,(s*j+t)%6) for i,j in G))
            for s in (-1,1) for t in C)
graphs=[parse(s) for s in ("03 14 25","02 03 14 15","02 03 14 25","02 03 13 14 25")]
keys=list(map(canon,graphs))
assert len(set(keys))==4
counts=Counter()
for k in range(len(diag)+1):
 for G in combinations(diag,k):
  if ok(G):counts[keys.index(canon(G))]+=1
assert len(counts)==4
print("matching, two stars, P4+P2, P6:",*[counts[i] for i in range(4)])

def possible(G,e):
 for f in G:
  if set(e)&set(f) or crossing(e,f):continue
  a,b,c,d=sorted(e+f)
  if (a,c) not in G or (b,d) not in G:return False
 return True
rows=[
 (1,"01","01234",0,4),(1,"13","01234",1,4),(1,"04","10543",1,4),
 (2,"04","04321",0,0),(2,"13","01234",1,4),(2,"15","21054",1,4),
 (2,"24","24501",0,0),(3,"","01234",2,4)]
for k,G in enumerate(graphs):
 assert ok(G)
 assert any(len(set(e+f))==4 and sum(set(t)<=set(e+f) for t in G)==2
            for e,f in combinations(G,2))
 if k not in [1,2]:continue
 allowed={e for e in pairs if e not in G and possible(G,e)}
 print("graph",k,"eligible",sorted(allowed))
 shown=set().union(*(parse(mark) for i,mark,*_ in rows if i==k))
 assert shown<=allowed and len(allowed-shown)<=1
for k,mark,word,mode,gap in rows:
 W=list(map(int,word))
 assert len(set(W))==5 and set(W)<=set(C)
 steps=[(W[(j+1)%5]-W[j])%6 for j in range(5)]
 assert any(steps==[(s*(1+(j==gap)))%6 for j in range(5)] for s in [1,-1])
 actual={pair(W.index(i),W.index(j)) for i,j in graphs[k] if i in W and j in W}
 assert actual==parse("02 03 14")|(parse("13") if mode==2 else set())
 if mode<2:
  assert mark and {pair(W.index(i),W.index(j)) for i,j in parse(mark)}==[parse("01"),parse("13")][mode]
 assert (mode,gap) in {(0,0),(0,4),(1,4),(2,4)}
print("valid chart rows",len(rows))
