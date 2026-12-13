"""Projected octagon labels from 1836; print every assigned reading."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
from sys import argv
path=Path(__file__).resolve().parents[1]/'n19-h9-six-centers-six-marks-reduction-1836'/'replay.txt'
raw=(Path(argv[1]) if len(argv)>1 else path).read_bytes()
assert sha256(raw).hexdigest()=='5db9218374260687f6afa5c1068772459e6327f11e9dffd6e68d1d1277247bef'
def pair(i,j):return tuple(sorted((i,j)))
def edges(s):return {pair(*map(int,s[i:i+2])) for i in range(0,len(s),2)}
def pick(g,j,m):
 for i in range(8):
  for d in (1,-1):
   v=[(i+x*d)%8 for x in range(8)]
   def e(s):return pair(*(v[int(c)]for c in s))
   def pairs(s):return {e(x) for x in s.split()}
   def test(V,G,M,J):
    S={v[int(x)]for x in V}
    return ({x for x in g if set(x)<=S}==pairs(G) and
            {x for x in m if set(x)<=S}==pairs(M) and pairs(J)<=j-m-g)
   word=''.join(map(str,v))
   if test('012456','04 15 26','05 14','01 12 56'):yield 0,word
   if test('012456','04 15 26','05 14 25','01 12'):yield 1,word
   if test('012456','04 15 26','05 14 16','01 12'):yield 2,word
   if len(g)==4:
    if test('013457','04 15 37','05 14 03','01 23 34'):yield 3,word
    if test('013457','04 15 37','05 14 47','01 23 34'):yield 4,word

T=Counter();L=Counter()
for line in raw.decode().split('orbits 40 raw 427\n')[1].splitlines():
 t,g,j,m,n=line.split()
 r=sorted(pick(edges(g),edges(j),edges(m)))
 assert r,line
 mode,word=r[0]
 print(line,mode,word)
 T[mode]+=1;L[mode]+=int(n)
print('types',sum(T.values()),sorted(T.items()))
print('labels',sum(L.values()),sorted(L.items()))
assert sum(T.values())==40 and sum(L.values())==427
