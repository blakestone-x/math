import numpy as np, math, json, time
n=8
def calc(missing):
 edges=[(i,j) for i in range(n) for j in range(i+1,n) if (i,j) not in missing]
 m=len(edges);M=1<<m
 N=sum(math.comb(sum(v in e for e in edges),2) for v in range(n))
 w=np.ones(M,dtype=np.int32)
 for S in range(1,1<<n,2):
  if S==(1<<n)-1:continue
  cut=sum(1<<i for i,(u,v) in enumerate(edges) if ((S>>u)^(S>>v))&1)
  ind=np.array([cut],dtype=np.uint32)
  for i in range(m):
   if not (cut>>i)&1:ind=np.concatenate((ind,ind|np.uint32(1<<i)))
  w[ind]=0
 count=int(w.sum(dtype=np.int64))
 print("connected deletion masks",missing,count,flush=True)
 for i in range(m):
  a=w.reshape(-1,2,1<<i);a[:,0,:]-=a[:,1,:]
 print("mobius complete",time.time(),flush=True)
 a=np.zeros(M,dtype=np.uint8);pc=np.array([x.bit_count() for x in range(1<<16)],dtype=np.uint8)
 B=1<<20
 for i,(u,v) in enumerate(edges):
  base=1<<i;A=sum(1<<j for j,(x,y) in enumerate(edges[:i]) if u in (x,y) or v in (x,y))
  for lo in range(0,base,B):
   hi=min(base,lo+B);r=np.arange(lo,hi,dtype=np.uint32)&np.uint32(A)
   a[base+lo:base+hi]=a[lo:hi]+pc[r&0xffff]+pc[r>>16]
 print("adj complete",time.time(),flush=True)
 W=np.zeros(N+1,dtype=np.int64)
 for lo in range(0,M,B):
  hi=min(M,lo+B);np.add.at(W,a[lo:hi],w[lo:hi].astype(np.int64))
 W=[int(v) for v in W]
 Q=[sum(W[k]*math.comb(k,j) for k in range(j,N+1)) for j in range(N+1)]
 while Q and Q[-1]==0:Q.pop()
 assert Q[0]==1 and min(Q)>=0
 print("done",N,len(Q),Q[:8],flush=True)
 return N,Q,W,count
M=calc({(0,1),(2,3)});A=calc({(0,1),(0,2)})
N,Q,_W,_=M;N2,Q2,_W2,_=A
assert N2==N+1
P=[0]*(len(Q)+1)
for j,t in enumerate(Q):P[j]+=t;P[j+1]+=t
for j,t in enumerate(Q2):P[j]-=t
while P and P[-1]==0:P.pop()
assert len(P)==88 and P[:3]==[0,0,0] and min(P[3:])>0
print(json.dumps({"matching":{"N":N,"Q":[str(x) for x in Q],"W":_W,"connectedMasks":M[3]},"adjacent":{"N":N2,"Q":[str(x) for x in Q2],"W":_W2,"connectedMasks":A[3]},"difference":[str(x) for x in P],"negIndices":[i for i,t in enumerate(P) if t<0]}),flush=True)
