from itertools import product
from math import prod
inputs=outputs=triples=0
for n in range(1,12):
 M=3**n;m=M//3;A=(M-1)//2;iv5=pow(5,-1,M);iv7=pow(7,-1,M)
 ds=[bytearray(3*M) for _ in range(5)]
 for i in range(3):
  for t in range(M):
   b=((t*iv7) if i==0 else (-(t+1)*iv5) if i==1 else ((A-t)*iv5))%M
   a=((b+t)%M)//m
   vals=[a*M+b]+[((a+e*i)%3)*M+((b+d*t)%M) for e,d in product((-1,1),repeat=2)]
   for s,j in zip(ds,vals):
    if s[j]:raise AssertionError((n,i,t,j))
    s[j]=1
 assert all(sum(s)==3*M for s in ds)
 inputs+=3*M;outputs+=15*M
for n in range(1,13):
 M=3**n;m=M//3;A=(M-1)//2
 for x in range(M):
  a=[x//m,((A*x-1)%M)//m,((A*x+A)%M)//m]
  assert sorted(a)==[0,1,2],(n,x,a)
 triples+=M
B=((0,-1,1),(0,1,1),(1,0,0))
def F(exps,x):
 r=len(exps)
 if r==2 and min(exps)==1:
  idx=exps.index(1);jdx=1-idx;i,t=x[idx],x[jdx];M=3**exps[jdx];m=M//3;A=(M-1)//2
  b=((t*pow(7,-1,M)) if i==0 else (-(t+1)*pow(5,-1,M)) if i==1 else ((A-t)*pow(5,-1,M)))%M
  a=((b+t)%M)//m;y=[0,0];y[idx]=a;y[jdx]=b;return tuple(y)
 if r==3 and all(e==1 for e in exps):return tuple(sum(B[i][j]*x[j] for j in range(3))%3 for i in range(3))
 if r==3: p=next(i for i,e in enumerate(exps) if e>1);sel=[p,next(i for i in range(r) if i!=p)]
 else:sel=[0,1]
 qex=[e-(i in sel) for i,e in enumerate(exps)];qm=[3**e for e in qex]
 q=[x[i]%qm[i] for i in range(r) if qex[i]>0];eq=[e for e in qex if e>0]
 h=[x[i]//qm[i] for i in sel];g=F([1,1],h);out=F(eq,q);y=[0]*r;j=0
 for i,e in enumerate(qex):
  if e:y[i]=out[j];j+=1
 for k,i in enumerate(sel):y[i]+=qm[i]*g[k]
 return tuple(y)
mi=mo=0
for exps in ([1,3],[2,3],[2,2],[1,1,2],[1,2,3],[1,1,1,1],[1,2,2,1],[1,1,1,1,1],[2,2,2],[1,1,2,3]):
 mod=[3**e for e in exps];xs=list(product(*(range(m) for m in mod)));fs=[F(exps,x) for x in xs];N=len(xs)
 assert len(set(fs))==N
 signs=list(product((-1,1),repeat=len(mod)))
 for sig in signs:
  out={tuple((y[i]+sig[i]*x[i])%mod[i] for i in range(len(mod))) for x,y in zip(xs,fs)}
  assert len(out)==N,(exps,sig)
 mi+=N;mo+=(1+len(signs))*N
print(dict(rank2_inputs=inputs,rank2_outputs=outputs,interval_triples=triples,mixed_types=10,mixed_inputs=mi,mixed_outputs=mo))
