import json,itertools
from collections import defaultdict,Counter
E=list(itertools.combinations(range(9),2));idx={e:i for i,e in enumerate(E)}
def determinant(w,Q):
 a,b,c,d=Q;K=max(w)
 def dist(a,b):return [int(j<w[idx[tuple(sorted((a,b)))]] ) for j in range(K)]
 A,B,C=dist(a,b),dist(a,c),dist(a,d);D,F,G=dist(b,c),dist(b,d),dist(c,d)
 X=[a+b-d for a,b,d in zip(A,B,D)];Y=[a+c-f for a,c,f in zip(A,C,F)];Z=[b+c-g for b,c,g in zip(B,C,G)]
 p=defaultdict(int)
 for fac,u,v,x in [(8,A,B,C),(2,X,Y,Z),(-2,A,Z,Z),(-2,B,Y,Y),(-2,C,X,X)]:
  for i,ci in enumerate(u):
   if ci:
    for j,cj in enumerate(v):
     if cj:
      for k,ck in enumerate(x):
       if ck:p[tuple(sorted((i,j,k)))]+=fac*ci*cj*ck
 return {m:c for m,c in p.items() if c}
if __name__=='__main__':
 W=json.load(open('/tmp/n18-c9/classes.json'));out=[];closed=0
 for i,row in enumerate(W):
  proof=None
  for Q in itertools.combinations(range(9),4):
   p=determinant(row['word'],Q)
   if p and (min(p.values())>0 or max(p.values())<0):proof=dict(Q=Q,terms=[[list(m),c] for m,c in p.items()]);break
  out.append(dict(index=i,proof=proof));closed+=proof is not None
 print('classes',len(W),'single_sign_closed',closed,'remain',len(W)-closed)
 json.dump(out,open('/tmp/n18-c9/gap-signs.json','w'))
