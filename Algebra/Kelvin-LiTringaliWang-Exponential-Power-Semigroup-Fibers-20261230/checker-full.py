from itertools import product
from collections import defaultdict
import random
X=range(6)
A=((1,0,3,2,4,5),(2,3,0,1,4,5))
B=((0,1,3,2,5,4),(1,0,2,3,5,4))
def group(g):
 a,b=g
 return [tuple(X),a,b,tuple(a[b[x]] for x in X)]
gs={0:group(A),1:group(B)}
def act(g,k,S):return frozenset(gs[g][k][x] for x in S)
subs=[frozenset(x for x in X if mask>>x&1) for mask in range(64)]
def orbit_groups(g):
 seen=set();d=defaultdict(list)
 for s in subs:
  if s in seen:continue
  orb={act(g,k,s) for k in range(4)};seen |= orb
  stab=tuple(k for k in range(4) if act(g,k,s)==s)
  d[stab].append(s)
 return d
def maps(a,b):
 ga,gb=orbit_groups(a),orbit_groups(b); f={}
 for stab,ss in ga.items():
  for s,t in zip(ss,gb[stab]):
   for k in range(4):f[act(a,k,s)]=act(b,k,t)
 assert f[frozenset()]==frozenset() and len(set(f.values()))==64
 return f
F={(a,b):maps(a,b) for a,b in product(range(2),repeat=2)}
def labels(m,mark,pad=0):
 z=[('0',)]
 for i in range(m):
  z += [(i,t,x) for t in ['a','b'] for x in X]
  z += [(i,t,k) for t in ['p','q'] for k in range(4)]
  z += [(i,t,k,x) for t in ['c','d','e'] for k in range(4) for x in X]
 for i in range(m-1):z += [('bridge',i),('z',i)]
 if mark:z += [('mark',),('mz',)]
 z += [('pad',j) for j in range(pad)]
 return z
def operation(w,x,y):
 if len(x)==3 and x[1] in ('a','b'):
  i,t,u=x
  if len(y)==3 and y[0]==i and y[1] in ('p','q'):
   _,v,k=y
   if t=='a':return (i,'c' if v=='p' else 'd',k,u)
   return (i,'e',k,u) if v=='p' else (i,'c',k,gs[w[i]][k][u])
  if y[0]=='bridge' and i in (y[1],y[1]+1):return ('z',y[1])
  if y==('mark',) and i==0:return ('mz',)
 return ('0',)
def transform(w,v,S):
 out={x for x in S if not (isinstance(x[0],int) and x[1] in ('a','b','c','d','e'))}
 for i,(a,b) in enumerate(zip(w,v)):
  f=F[a,b]
  for t in ['a','b']:
   U=f[frozenset(x for x in X if (i,t,x) in S)]
   out|={(i,t,x) for x in U}
  for k in range(4):
   D=frozenset(x for x in X if (i,'d',k,x) in S)
   E=frozenset(x for x in X if (i,'e',k,x) in S)
   C=f[frozenset(x for x in X if (i,'c',k,x) in S)]
   u=f[D|act(a,k,E)];q=f[D]|act(b,k,f[E])
   if C==u:C=q
   elif C==q:C=u
   for t,W in [('c',C),('d',f[D]),('e',f[E])]:out|={(i,t,k,x) for x in W}
 return out
def prod(w,Y,Z):return {operation(w,x,y) for x in Y for y in Z}
rng=random.Random(260122)
checks=0
for m in range(1,5):
 for mark in (False,True):
  S=labels(m,mark,3); rows=[x for x in S if len(x)==3 and x[1] in ('a','b')]; cols=[x for x in S if (len(x)==3 and x[1] in ('p','q')) or x[0] in ('bridge','mark')]
  for w in product(range(2),repeat=m):
   v=tuple(1-x for x in w)
   for j in range(120):
    # Target zero absent as well as zero present; local and bridge-only products.
    if j%3==0:
     i=rng.randrange(m);Y=set(rng.sample([x for x in rows if x[0]==i],rng.randrange(1,13))); allow=[x for x in cols if operation(w,next(iter(Y)),x)!=('0',)];Z=set(rng.sample(allow,rng.randrange(1,len(allow)+1)))
    elif j%3==1:
     Y=set(rng.sample(rows,rng.randint(1,min(12,len(rows)))));Z=set(rng.sample(cols,rng.randint(1,min(10,len(cols)))))
    else:
     Y=set(rng.sample(S,rng.randrange(1,30)));Z=set(rng.sample(S,rng.randrange(1,30)))
    assert transform(w,v,prod(w,Y,Z))==prod(v,transform(w,v,Y),transform(w,v,Z))
    assert transform(v,w,transform(w,v,Y))==Y
    checks+=1
print('PASS',checks,'deterministic subset product comparisons and inverse checks')
