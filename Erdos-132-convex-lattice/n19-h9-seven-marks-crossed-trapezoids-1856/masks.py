from itertools import *
from collections import Counter,defaultdict
def edge(i,j):return tuple(sorted((i,j)))
def rec(e):return ''.join(f'{i}{j}'for i,j in sorted(e))
def parse(s):return {tuple(map(int,s[i:i+2]))for i in range(0,len(s),2)}
import sys
from pathlib import Path
from hashlib import sha256
p=Path(sys.argv[1]) if len(sys.argv)>1 else Path('../n19-h9-seven-marks-weak-gap-contact-reduction-1848/replay.txt')
data=p.read_bytes()
assert sha256(data).hexdigest()=='8c51eaa41ea5157cd380fbbd271f3e6e168c139055ba249b8b22986226f24d5b'
def rows():
 for n,row in enumerate(data.decode().splitlines()[19:],1):
  ng,a,v,g,m,wt=row.split()
  assert int(ng)>4 and len(parse(g))==int(ng)
  yield n,int(a),parse(v),parse(g),parse(m)
def which(a,g,m,v,d=6):
 for U in combinations(range(a),d):
  for i in range(d):
   for sign in [1,-1]:
    s=[U[(i+sign*k)%d] for k in range(d)]
    def sel(e):return {edge(s.index(x),s.index(y))for x,y in e if x in s and y in s}
    yield ''.join(map(str,s)),sel(g),sel(m),sel(v)
def fourth(g):
 for E in combinations(g,4):
  U=set().union(*E)
  if len(U)==8 and sum(set(x)<=U for x in g)<=5:return True
 return False

def blocks(g):
 return len(g)==5 and all(set(e)&set(f) or sum(set(x)<=set(e+f) for x in g)==2 for e,f in combinations(g,2)) and any(len(set().union(*E))==6 for E in combinations(g,3))

def choices(a,g,m,v):
 assert fourth(g) or blocks(g)
 path=a==9 and len(g)==5 and fourth(g)
 for w,d,u,z in which(a,g,m,v):
  if rec(d)!='031425' or rec(u)!='02041335' or (0,1) not in z:continue
  if (2,3) in z:yield 0,w
  b,p,k,f,q,r=map(int,w)
  for y in set(range(a))-set(map(int,w)):
   if path:
    if edge(y,r)in v:yield 1,w+str(y)
    if edge(y,q)in v:yield 2,w+str(y)
   if not fourth(g):continue
   for mode,E,H,C,O in [(3,p,q,r,k),(4,q,p,k,r)]:
    if edge(y,C)not in v:continue
    if {j for j in map(int,w)if edge(y,j)in g}!={E}:continue
    if {j for j in map(int,w)if edge(y,j)in m}-{O}:continue
    sign=1 if (p-b)%a<(k-b)%a else -1
    if 0<(sign*(y-H))%a<(sign*(C-H))%a:yield mode,w+str(y)

ct=Counter()
for n,a,v,g,m in rows():
 mode,w=min(choices(a,g,m,v),default=(5,'-'))
 print(n,mode if mode<5 else 'open',w)
 ct[mode]+=1
print([ct[i]for i in range(6)])
assert n==41
