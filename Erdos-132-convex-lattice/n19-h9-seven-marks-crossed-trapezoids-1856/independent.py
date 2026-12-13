from itertools import combinations,product,permutations
from pathlib import Path
from collections import Counter
from fractions import Fraction as F
rows=Path(__import__('sys').argv[1]).read_text().splitlines()[-41:]
other=Path(__import__('sys').argv[2]).read_text().splitlines()
edges=lambda x:{frozenset((int(i),int(j)))for i,j in zip(x[::2],x[1::2])}
def foo(a,b):return frozenset((a,b))
def claim(a,D,M,V):
 match=max(l for l in range(1,5)if any(len(set.union(set(),*dd))==2*l for dd in combinations(D,l)))
 if match==4:
  assert any(len(U:=set.union(set(),*dd))==8 and sum(p<=U for p in D)<=5 for dd in combinations(D,4))
 else:
  assert match==3 and len(D)==5
  for p in D:
   for q in D:
    if p.isdisjoint(q):assert sum(e<=(p|q)for e in D)==2
 for order in permutations(D,3):
  if len(set.union(set(),*order))!=6:continue
  for b,p,k in product(*order):
   f,q,r=[next(iter(o-{i})) for i,o in zip((b,p,k),order)]
   ids=[b,p,k,f,q,r]
   def cw(y):return sum((j-i)%a for i,j in zip(y,y[1:]+y[:1]))==a
   if not (cw(ids) or cw(ids[::-1])):continue
   if foo(b,p) not in V:continue
   S=set(ids)
   if sum(e<=S for e in D)!=3:continue
   if {e for e in M if e<=S}!={foo(b,k),foo(b,q),foo(p,f),foo(f,r)}:continue
   word=''.join(map(str,ids))
   if foo(k,f) in V:yield 0,word
   for w in set(range(a))-S:
    if a==9 and len(D)==5 and match==4:
     if foo(w,r) in V:yield 1,word+str(w)
     if foo(w,q) in V:yield 2,word+str(w)
    if match!=4:continue
    ec={i for i in S if foo(w,i) in D};em={i for i in S if foo(w,i) in M}
    for mode,E,C,O in [(3,p,r,k),(4,q,k,r)]:
     if ec!={E} or em-{O} or foo(w,C) not in V:continue
     ids1=ids[:];ids1.insert(ids1.index(C),w)
     if cw(ids1) or cw(ids1[::-1]):yield mode,word+str(w)
ct=Counter();opened=[]
for i,line in enumerate(rows):
 n,l,V,D,M,t=line.split()
 opt=min(claim(int(l),edges(D),edges(M),edges(V)),default=('open','-'))
 assert other[i]==f'{i+1} {opt[0]} {opt[1]}'
 ct[opt[0]]+=1
 if opt[0]=='open':opened.append(i+1)
print('independent',ct,opened)
for x,a in [('0.429',F(10,11)),('0.30',F(21,22)),('0.485',0),('0.385',0)]:
 t=F(x);b=1-t*t/2+t**4/24-t**6/720
 assert b>a
 if not a:assert b*b>(F(25,32) if x=='0.485' else F(6,7))
print('Taylor rational guards pass')
