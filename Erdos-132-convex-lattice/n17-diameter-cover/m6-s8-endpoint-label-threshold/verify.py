
from itertools import product
from collections import Counter
def graph(w):
 a=0;b=1;g=[(a,b)];n=2
 for x in w:
  if x!='R':a=n;n+=1
  if x!='L':b=n;n+=1
  g.append((a,b))
 return g,n
def canon(w):
 q=w.split('B')
 def sw(x):return x.translate(str.maketrans('LR','RL'))
 A=[]
 for _ in range(4):
  z='B'.join(q);A.extend((z,z[::-1]));q=q[1:]+[sw(q[0])]
 return min(A)
R=set()
for z in product('LRB',repeat=5):
 w=''.join(z)
 if w.count('B')!=1:continue
 P,n=graph(w)
 if max(Counter(x for e in P for x in e).values())>3:continue
 from itertools import combinations
 if not any(len(set(z for e in X for z in e))==8 for X in combinations(P,4)):continue
 R.add(canon(w))
assert R=={'BLRLR','BLRRL','LRBLR'}
print('canonical m6/s8 words',sorted(R))

for w in sorted(R):
 x=w.replace('B','')
 assert len(x)==4 and x[0]!=x[1] and x[2]!=x[3]
 print(w,graph(w)[0],'disjoint switch pairs',x[:2],x[2:])
def polyprod(a,b):
 out=[0]*(len(a)+len(b)-1)
 for i,u in enumerate(a):
  for j,v in enumerate(b):out[i+j]+=u*v
 return out
for w,factor in [('BLRLR',[1,0,1]),('BLRRL',[1,0,-1])]:
 coeff=[-1 if x=='L' else 1 for x in w if x!='B']
 assert coeff==polyprod([-1,1],factor)
 print(w,'midpoint coefficient factor',coeff,'= (q-1) times',factor)

