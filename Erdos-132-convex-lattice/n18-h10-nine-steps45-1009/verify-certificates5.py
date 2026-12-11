"""Independent standard-library determinant-certificate verification.
Uses the 5x5 Cayley--Menger determinant, not the scout's 3x3 Gram determinant.
"""
import json,itertools,hashlib
from collections import defaultdict
E=list(itertools.combinations(range(10),2));I={e:i for i,e in enumerate(E)}
Q=list(itertools.combinations(range(10),4));TR=list(itertools.combinations_with_replacement(range(9),3))
perms=[]
for p in itertools.permutations(range(5)):
 sign=(-1)**sum(p[i]>p[j] for i in range(5) for j in range(i+1,5));perms.append((p,sign))
def mul(A,B):
 C=defaultdict(int)
 for a,x in A.items():
  for b,y in B.items():C[tuple(sorted(a+b))]+=x*y
 return {m:c for m,c in C.items() if c}
def cm(w,q):
 M=[[{}for j in range(5)]for i in range(5)]
 for i in range(4):M[i][4]=M[4][i]={():1}
 for i,j in itertools.combinations(range(4),2):M[i][j]=M[j][i]={(k,):1 for k in range(w[I[tuple(sorted((q[i],q[j])))]] )}
 P=defaultdict(int)
 for p,sign in perms:
  v={():sign}
  for i,j in enumerate(p):
   if not M[i][j]:v={};break
   v=mul(v,M[i][j])
  for m,c in v.items():P[m]+=c
 return {m:c for m,c in P.items() if c}
C=json.load(open('cm-cone-certs-5.json'))
for ci,c in enumerate(C):
 P=defaultdict(int);w=c['word'];weights=[0]*len(Q)
 for index,value in c['weights_sparse']:weights[index]=value
 c['weights']=weights;assert len(weights)==len(Q)
 for q,t in zip(Q,c['weights']):
  if t:
   for m,a in cm(w,q).items():P[m]+=t*a
 coeff=[P[m] for m in TR]
 assert min(coeff)>=0 and max(coeff)>0
 assert hashlib.sha256(json.dumps(coeff,separators=(',',':')).encode()).hexdigest()==c['coefficient_sha256']
 assert all(len(m)==3 for m,v in P.items() if v)
print('PASS independent 5x5 Cayley-Menger certificates',len(C))
A=json.load(open('angle-certs-5.json'))
for c in A:
 w=c['word']
 def rank(a,b):return w[I[tuple(sorted((a,b)))]]-1
 rows=[]
 for p in range(10):
  sites=sorted((i for i in range(10) if i!=p and rank(i,p)==7),key=lambda i:(i-p)%10)
  for a,b,d in itertools.combinations(sites,3):
   row=[0]*9
   for x,y,t in [(a,b,1),(b,d,1),(a,d,-1)]:row[rank(x,y)]+=t
   rows.append(row)
 assert len(rows)==len(c['weights'])
 v=[sum(t*row[j] for t,row in zip(c['weights'],rows)) for j in range(9)]
 gaps=[sum(v[j:])for j in range(9)]
 assert gaps==c['coefficients'] and min(gaps)>=0 and max(gaps)>0
print('PASS exact angle-gap certificates',len(A))
words={tuple(w)for r in json.load(open('masks-10-5.json.million-terminal'))for w in r['words']}
closed={tuple(c['word'])for c in C+A};remaining={tuple(w)for w in json.load(open('cm-cone-open-5.json'))}
assert closed.isdisjoint(remaining) and words==closed|remaining
print('PASS complete step5 word partition',len(words),len(closed),len(remaining))
