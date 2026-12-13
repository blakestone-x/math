from itertools import combinations
from collections import Counter
def pair(i,j):return tuple(sorted((i%8,j%8)))
def code(E):return ''.join(f'{a}{b}'for a,b in sorted(E))
def apply(E,r,s):return {pair(r+s*i,r+s*j)for i,j in E}
def orbit(E):return {code(apply(E,r,s))for r in range(8)for s in (1,-1)}
marks={pair(i,i+3)for i in range(8)}

def cases(M,W):
 for i in range(8):
  for s in (1,-1):
   B,P,K,Y,F,Q,R,A=v=tuple((i+s*d)%8 for d in range(8))
   has=lambda x,y:pair(x,y) in M
   h=lambda x,y:pair(x,y) in W
   if not h(B,P) or not has(B,Q):continue
   if not has(P,F):
    if h(F,Q) and h(A,B):yield 'front',v
    if h(F,Q) and h(P,K):yield 'flip',v
    continue
   if h(A,B):
    if has(B,Y) and not has(A,F):yield 'BY',v
    if has(A,F) and not has(B,Y):yield 'AF',v
    if h(F,Q) and any(h(x,y) for x,y in [(R,A),(P,K),(Y,F),(Q,R)]):yield 'opp',v
    if h(P,K) and not has(A,K) and not (has(A,F) and has(K,Q)) and (h(R,A) or h(K,Y)):yield 'joint',v
    if not h(F,Q) and h(Y,F) and not has(B,Y):yield 'leg',v
   if h(F,Q) and has(B,Y):
     if h(K,Y):yield 'unit',v
     if not has(A,F):yield 'lift',v
   if has(P,R) and has(K,Q):
     if has(B,Y) and h(Y,F):yield 'chain',v
     if has(A,F) and h(R,A):yield 'm2',v

import sys
def edges(w):return {pair(i,i+1)for i in w}
def choose(M,W):
 return min(cases(M,W),default=('open',()))
def histogram(L):
 return sorted(Counter(L).items())
counts=[];res=Counter();camp=Counter()
for M in combinations(sorted(marks),5):
 for w in combinations(range(8),4):
  W=edges(w)
  k,v=choose(M,W)
  counts.append(k)
  if k=='open':
   c=min((code(apply(W,r,s)),code(apply(M,r,s)))for r in range(8)for s in (1,-1))
   res[c]+=1
   camp[c[0]]+=1
  if '--ledger'in sys.argv: print(code(W),code(M),k,''.join(map(str,v)))
print('total',len(counts),histogram(counts))
print('residual layouts',sorted(camp.items()))
for (w,m),n in sorted(res.items()):print(w,m,n)
assert set(camp)=={'01072356','01234567'}
assert sum(camp.values())==216
for w in combinations(range(8),5):
 assert any(min(orbit(edges(u))) not in camp for u in combinations(w,4))
for layout in ((0,1,2),(0,1,4)):
 counts=[]
 for M in combinations(sorted(marks),5):
  for x in range(8):
   if x in layout:continue
   W=edges(layout+(x,))
   assert min(orbit(W)) not in camp
   k,v=choose(M,W);assert k!='open'
   counts.append(k)
 print('layout',code(edges(layout)),len(counts),histogram(counts))
