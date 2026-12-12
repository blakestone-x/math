"""A single surviving label. Python 3 with assertions, input from 1405."""
import sys,hashlib
from collections import Counter
H=set(range(9))
def pair(s):return tuple(map(int,s))
def parse(row):
    raw=row.split()
    assert raw[0]=='V' and raw[2]=='D' and raw[-1]=='open'
    j=raw.index('gap')
    assert raw[j+2]=='marks'
    return (set(pair(raw[1])),set(map(pair,raw[3:j])),pair(raw[j+1]),
            set(map(pair,raw[j+3:-1])))

from itertools import combinations, permutations
def p(i,j):return tuple(sorted((i,j)))
def ords(v,s):return len(set(v))==len(v) and sorted((s*(i-v[0]))%9 for i in v)==[(s*(i-v[0]))%9 for i in v]
def hull(v):return set(combinations(sorted(v),2))

def word(*v):return ''.join(map(str,v))
def adj(C):
 L=sorted(C)
 return {p(i,j) for i,j in zip(L,L[1:]+L[:1])}

def tests(V,G,gap,M):
 C=H-V
 L=sorted(C)
 J=adj(C)-{gap}
 for e,t in permutations(sorted(G),2):
  for B,F in (e,e[::-1]):
   for P,Q in (t,t[::-1]):
    v=(B,P,F,Q)
    D={p(B,F),p(P,Q)}
    base={p(B,Q),p(P,F)}
    if not base<=M or p(B,P) not in J:continue
    for s in (1,-1):
     if not ords(v,s):continue
     nn=lambda x,h:L[(L.index(x)+s*h)%7]
     A,U=nn(B,-1),nn(P,1)
     if p(A,B) not in J:continue
     sel=(A,B,P,U,F,Q)
     h=hull(sel)
     if ords(sel,s) and p(P,U) in J and h&G==D and h&M in (base,base|{p(A,F)},base|{p(U,Q)}):
      for i,j in ((A,nn(A,-1)),(U,nn(U,1))):
       if j not in sel and p(i,j) in J:yield 'joint',word(B,P,F,Q,A,U),word(i,j)
     sel=(A,B,P,F,Q)
     h=hull(sel)
     if ords(sel,s) and p(F,Q) in J and h&G==D and h&M in (base,base|{p(A,F)}):
      for i,j in ((A,nn(A,-1)),(P,U),(F,nn(F,-1)),(Q,nn(Q,1))):
       if j not in sel and p(i,j) in J:yield 'opposed',word(*sel),word(i,j)
 for T,W in permutations(sorted(V)):
  if any(T in e for e in G):continue
  if not any(p(i,W) in G and all(p(i,j) not in G for j in C-{i}) for i in C):continue
  C8=C|{W}
  L8=sorted(C8)
  k=tuple(sorted(sum(e)-T for e in M if T in e))
  if k not in adj(C8) or k in J or W not in k:continue
  assert J<=adj(C8)
  J8=J|{k}
  for B,Q in permutations(L8,2):
   for s in (1,-1):
    nn=lambda x,h:L8[(L8.index(x)+s*h)%8]
    A,P,F=nn(B,-1),nn(B,1),nn(Q,-1)
    v=(A,B,P,F,Q)
    if not ords(v,s):continue
    h=hull(v)
    if h&G!={p(B,F),p(P,Q)} or h&M not in ({p(B,Q)},{p(B,Q),p(A,F)}):continue
    used={p(A,B),p(B,P),p(F,Q)}
    for i,j in ((P,nn(P,1)),(F,nn(F,-1))):
     slots=used|{p(i,j)}
     if j not in v and slots<=J8 and k in slots:yield 'added',word(*v),word(i,j),word(T),word(*k)

data=sys.stdin.read()
assert hashlib.sha256(data.encode()).hexdigest()=='c5926b03b46cee9849c302c000c7c5f65c398ed25a1b79dca92c1fce2984a012'
rows=[s for s in data.splitlines() if s.endswith(' open')]
assert len(rows)==len(set(rows))==160
ct=Counter()
for row in rows:
 V,G,gap,M=parse(row)
 w=min(tests(V,G,gap,M),key=lambda x:('joint','opposed','added').index(x[0]),default=('open',))
 ct[w[0]]+=1
 if w[0]=='open':
  assert row=='V 02 D 05 15 16 26 37 48 gap 56 marks 04 06 25 27 open'
  print(row)
 elif '--ledger' in sys.argv:print(row,*w)
print('labels',len(rows),sorted(ct.items()))
assert ct==Counter(joint=125,opposed=26,added=8,open=1)
