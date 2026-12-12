"""Two wings and an extra mark, using the retained labels from the shorter-spoke reduction."""
from ast import literal_eval
from itertools import permutations
from hashlib import sha256
from pathlib import Path
from collections import Counter
import sys
def pair(u,v):return tuple(sorted((u,v)))
def find(C,E,G,M):
 for p,b,q,f,c,s,a in permutations(range(7)):
    if any(pair(i,j) not in G for i,j in [(p,q),(b,f),(c,s)]):continue
    if any(pair(i,j) not in M for i,j in [(p,f),(b,q),(c,f),(b,s)]):continue
    if any(pair(i,j) in G+M for i,j in [(p,b),(q,f),(b,c),(s,f),(s,q),(c,q),(s,p)]):continue
    i,j=pair(b,f)
    if (i<p<j)==(i<c<j):continue
    for x in C[b]&C[p]:
       for y in C[q]&C[f]:
          if pair(x,y) not in E:continue
          if pair(p,c) in M:return 'unit',(p,b,q,f,c,s,x,y)
          if pair(p,c) in G:continue
          if pair(p,a) not in G or pair(s,a) not in M:continue
          if any(pair(a,w) in G+M for w in [b,f,q,c]):continue
          if tuple((w-b)%7 for w in [p,s,f,q,a,c]) not in [tuple(range(1,7)),tuple(range(6,0,-1))]:continue
          return 'apex',(p,b,q,f,c,s,a,x,y)
 return 'left',None
data=Path(sys.argv[1]).read_text()
assert sha256(data.encode()).hexdigest()=='7409f3b6d90bfd4f44080becb01f8a4f7d74c6d0a499e26eabf365d0833741ff'
K=Counter();T=Counter()
for line in data.splitlines():
 if ' | ' not in line:continue
 head,l=line.split(' | ')
 n,t,body=head.split(' ',2)
 C,E,G,M=literal_eval(body.replace(')) ((', ')), (('))
 if len(M)!=5:continue
 tag,w=find(tuple(map(set,C)),E,G,M)
 K[int(n),tag]+=1
 if '--ledger' in sys.argv:print(line,tag,w)
 if tag=='left':
    T[int(t),literal_eval(l)]+=1
    if '--residual' in sys.argv:print(line)
print(sorted(K.items()))
print(sorted(T.items()))
assert sum(K.values())==178 and sum(v for (_,tag),v in K.items() if tag=='unit')==72
assert T=={(0,()):2,(1,(2,)):32,(2,(2,)):24}

