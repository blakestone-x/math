from itertools import combinations
from collections import Counter

def pair(i,j):return tuple(sorted((i%8,j%8)))
def code(E):return ''.join(f'{a}{b}'for a,b in sorted(E))
def edges(w):return {pair(i,i+1)for i in w}
marks={pair(i,i+3)for i in range(8)}

def tests(M,W):
 for i in range(8):
  for s in (1,-1):
   v=tuple((i+s*d)%8 for d in range(8))
   B,P,K,Y,F,Q,R,A=v
   g=lambda x,y:pair(x,y) in M
   h=lambda x,y:pair(x,y) in W
   if not h(B,P):continue
   if h(P,K) and h(F,Q) and (g(B,Q) or g(P,F)):yield '1832',v
   if not (g(B,Q) and g(P,F)):continue
   if h(P,K):
    if not g(K,Q) and not g(P,R) and h(Q,R):yield '1841-0',v
    if g(K,Q) and not g(P,R):yield '1841-1',v
    if g(P,R) and not g(K,Q):yield '1841-2',v
   if h(K,Y) and h(Y,F):
    if g(B,Y) and not g(F,A):yield '1841-3',v
    if g(F,A) and not g(B,Y):yield '1841-4',v
import sys
def census(weak):
 for k in range(1 if weak else 2,5 if weak else 6):
  counts=Counter()
  for M in combinations(sorted(marks),k):
   for w in combinations(range(8),(9 if weak else 10)-k):
    W=edges(w)
    t,v=min(((t,v) for t,v in tests(M,W) if weak or t in ('1832','1841-0')),default=('open',()))
    if not weak and t=='1841-0':t='wide-0'
    counts[t]+=1
    if '--ledger' in sys.argv:print(code(M),code(W),t,''.join(map(str,v)))
  print('weak' if weak else 'strict',k,sum(counts.values()),sorted(counts.items()))
  assert counts['open']==0
census(True)
census(False)
