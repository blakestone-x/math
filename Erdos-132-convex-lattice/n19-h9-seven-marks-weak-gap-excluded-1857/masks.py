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
 for w,d,u,z in which(a,g,m,v):
  if rec(d)!='031425':continue
  labels=['020413','02041324','020435']
  if rec(u) not in labels:continue
  mode=labels.index(rec(u))
  if mode in (0,2) and not fourth(g):continue
  if not parse('0134'if mode==2 else '0123')<=z:continue
  yield mode,w
r=Path(sys.argv[2]) if len(sys.argv)>2 else Path('../n19-h9-seven-marks-crossed-trapezoids-1856/replay.txt')
old=r.read_bytes()
assert sha256(old).hexdigest()=='9a3f42e41f542fc0093261b27722b986648a276e41a449413423043df7436108'
remain={int(row.split()[0])for row in old.decode().splitlines()[:41]if row.split()[1]=='open'}
assert remain=={3,9,10,11,12,17,22}
for n,a,v,g,m in rows():
 if n in remain:
  mode,w=min(choices(a,g,m,v))
  print(n,mode,w)
assert n==41
