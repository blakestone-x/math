import itertools, math, numpy as np
from fractions import Fraction
def connected(m,E,w):
 seen={0}
 for _ in range(m):
  for (a,b),v in zip(E,w):
   if v and (a in seen or b in seen):seen|={a,b}
 return len(seen)==m
def test(m,w):
 E=list(itertools.combinations(range(m),2));d=[sum(w[k] for k,(a,b) in enumerate(E) if i in (a,b)) for i in range(m)]
 if not connected(m,E,w):return (0,0,0)
 # each orientation candidate and exact optimal split
 B=sum(w);Q=math.prod(d);indices=list(range(2*m));pairs=list(itertools.combinations(indices,2));W=np.zeros((2*m,2*m),dtype=np.int64)
 for i in range(m):
  W[i,i+m]=-2*d[i];W[i+m,i]=2*d[i]
 for (i,j),v in zip(E,w):W[i,j+m]=W[j,i+m]=2*v;W[j+m,i]=W[i+m,j]=-2*v
 perms=np.array(list(itertools.permutations(indices)),dtype=np.int16)
 pos=np.argsort(perms,axis=1)
 P=np.array([np.where(pos[:,i]>pos[:,j],W[i,j],W[j,i]) for i,j in pairs],dtype=np.int64).T
 vals=[];xs=[]
 for bits in itertools.product([0,1],repeat=len(E)):
  b=[0]*m
  for (i,j),v,t in zip(E,w,bits):b[j if t else i]+=v
  x=[b[i]*(Q//d[i]) for i in range(m)];xs.append(x+[Q-v for v in x]);vals.append(sum(b[i]*b[i]*(Q//d[i]) for i in range(m)))
 V=np.array([[x[i]*x[j] for i,j in pairs] for x in xs],dtype=np.int64).T
 got=(P@V).max();expected=2*max(vals)*Q
 assert got==expected,(m,w,got,expected)
 # ordinary x=1/2, scaled all ones and divisor4
 assert (P@np.ones(len(pairs),dtype=np.int64)).max()==4*B
 # all total order orientations directly
 M=max(vals);assert M<=B*Q and 3*(m-1)*M>=(2*m-1)*B*Q
 return 1,len(vals)*len(perms),len(perms)
tot=np.array([0,0,0],dtype=np.int64)
for m in (2,3):
 for w in itertools.product((0,1,2),repeat=m*(m-1)//2):tot+=test(m,w)
for w in [(1,1,1,1,1,1),(2,1,0,1,2,0),(1,0,0,1,0,1),(1,2,1,1,2,1),(0,2,2,2,2,0),(2,2,2,2,2,2)]:tot+=test(4,w)
print('PASS graphs, independent permutation x evaluations, ordinary permutations',*tot)
