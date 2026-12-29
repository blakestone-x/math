from fractions import Fraction as F
from itertools import product
from math import comb
from random import Random
R=Random(2914)
def make(s):
 q=1<<(s+1);a=1<<s
 xm=[]
 for r in range(q):
  xm.append(sum(1<<x for x in range(a) if ((x&(r&(a-1))).bit_count()&1)==(r>>s)))
 masks=[]
 for t,x,y in product(range(2),range(q),range(q)):
  M=sum(1<<(i*a+j) for i in range(a) if xm[x]>>i&1 for j in range(a) if not t or xm[y]>>j&1)
  masks.append((t,x,y,M))
 return masks
def run(opts,s,n,hs):
 N=1<<n;full=(1<<(1<<(2*s)))-1
 ty=sum(t<<i for i,(t,x,y,M) in enumerate(opts))
 A=[full]*N
 for X in range(1,N):
  bit=X&-X;A[X]=A[X^bit]&opts[bit.bit_length()-1][3]
 P=[X for X in range(N) if not A[X] and all(A[X^(1<<i)] for i in range(n) if X>>i&1)]
 Nmax=[X for X in range(N) if A[X] and all(not A[X|(1<<i)] for i in range(n) if not(X>>i&1))]
 for X in P:
  assert X.bit_count()<=s+1
  a=b=0
  for i,(t,x,y,M) in enumerate(opts):
   if X>>i&1:a^=x;b^=y
  assert a==1<<s or (X&ty==X and b==1<<s)
 for X in Nmax:
  j=X.bit_count();j2=(X&ty).bit_count()
  assert A[X].bit_count()>=1<<(2*s-min(j,s)-min(j2,s))
  for i in range(n):
   if not (X>>i&1):assert A[X]&opts[i][3]==0
 outs=[]
 for h in hs:
  K=[X for X in range(N) if A[X] and (X.bit_count()==h or X.bit_count()<h and X in Nmax)]
  Fm=P+[X for X in K if not any(X&Y==X for Y in P)]
  assert all(X.bit_count()<=h for X in Fm)
  assert all(X&Y!=X and X&Y!=Y for i,X in enumerate(Fm) for Y in Fm[:i])
  assert all(any(X&Y==X or X&Y==Y for Y in Fm) for X in range(N))
  outs.append(sum(F(1,comb(n,X.bit_count())) for X in Fm))
 return ty,P,Nmax,A,outs
D=dict(fixtures=0,cap=0,subset=0,pos=0,negative=0,aggregate=0,conditional=0,random=0)
for n,s in [(5,0),(3,1),(2,2),(4,0),(2,1)]:
 if s>=n:continue
 O=make(s);N=1<<n;hs=list(range(s+1,n+1))
 count=[0]*N;pos=[[0]*N for _ in range(N)];neg=[[0]*N for _ in range(N)];sat=[[0]*N for _ in range(N)];tot=[[F(0)]*len(hs) for _ in range(N)]
 for opts in product(O,repeat=n):
  ty,P,M,A,outs=run(opts,s,n,hs);count[ty]+=1
  for X in P:pos[ty][X]+=1
  for X in M:neg[ty][X]+=1
  for X in range(N):sat[ty][X]+=bool(A[X])
  for i,v in enumerate(outs):tot[ty][i]+=v
  D['fixtures']+=1;D['cap']+=len(hs);D['subset']+=N*len(hs);D['pos']+=len(P);D['negative']+=len(M)
 for theta in [F(2,3),F(11,12),F(22859,25000),F(1)]:
  probs=[theta**T.bit_count()*(1-theta)**(n-T.bit_count()) for T in range(N)]
  p=F(1,2)-theta/4;b=1-p
  for X in range(N):
   j=X.bit_count();freqP=sum(probs[T]*F(pos[T][X],count[T]) for T in range(N));freqN=sum(probs[T]*F(neg[T][X],count[T]) for T in range(N));freqS=sum(probs[T]*F(sat[T][X],count[T]) for T in range(N))
   assert freqP<=F(1,1<<(s+1))*(1+theta**j)
   assert freqN<=b**(n-j)*F(1,1<<max(j-s,0))
   assert freqS<= (1<<(2*s))*p**j
   # Condition only on type inside S; outside indicator distribution preserved.
   Y=((1<<n)-1)^X;sub=Y
   # iterate all inside masks X∩T
   U=X
   while True:
    v=F(0);T=Y
    while True:
     w=theta**T.bit_count()*(1-theta)**(n-j-T.bit_count())
     v+=w*F(neg[U|T][X],count[U|T])
     if not T:break
     T=(T-1)&Y
    j2=U.bit_count()
    assert v<=b**(n-j)*F(1,1<<(max(j-s,0)+max(j2-s,0)));D['conditional']+=1
    if not U:break
    U=(U-1)&X
  for i,h in enumerate(hs):
   expected=sum(probs[T]*tot[T][i]/count[T] for T in range(N))
   bound=F(1,1<<(s+1))*(s+1+sum(theta**j for j in range(1,s+2)))+sum(b**(n-j)*F(1,1<<max(j-s,0)) for j in range(h))+(1<<(2*s))*p**h
   assert expected<=bound;D['aggregate']+=1
for _ in range(500):
 n=R.randint(2,8);s=R.randrange(min(n,4));O=make(s);hs=list(range(s+1,n+1));opts=[R.choice(O) for i in range(n)]
 T,P,M,A,Fm=run(opts,s,n,hs);D['random']+=1;D['cap']+=len(hs);D['subset']+=(1<<n)*len(hs);D['pos']+=len(P);D['negative']+=len(M)
print(D)
