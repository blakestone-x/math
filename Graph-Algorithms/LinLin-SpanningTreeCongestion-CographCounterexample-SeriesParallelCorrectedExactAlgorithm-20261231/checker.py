import random,itertools,math
NEG=-math.inf; INF=math.inf
def evaldp(E,K):
 if isinstance(E,int): return (K-E if K>=E else NEG,E)
 op,A,B=E; c,a=evaldp(A,K); d,b=evaldp(B,K)
 if op=='S':
  return min(c,d),min(b if b<INF and c>=b else INF,a if a<INF and d>=a else INF)
 vals=[v-w for v,w in [(c,b),(d,a)] if v>=0 and w<INF and v>=w]
 return max(vals,default=NEG),a+b
def graph(E):
 es=[]; n=2
 def visit(E,s,t):
  nonlocal n
  if isinstance(E,int): es.append((s,t,E)); return
  op,A,B=E
  if op=='S':
   u=n;n+=1;visit(A,s,u);visit(B,u,t)
  else: visit(A,s,t);visit(B,s,t)
 visit(E,0,1);return n,es
def brute(E,K):
 n,es=graph(E); m=len(es); c=NEG; f=INF; checks=0
 def comps(I,skip=-1):
  g=list(range(n))
  def root(x):
   while g[x]!=x:x=g[x]
   return x
  for i in I:
   if i==skip:continue
   u,v,w=es[i];u=root(u);v=root(v)
   if u==v:return None
   g[u]=v
  return tuple(root(i) for i in range(n))
 def cut(S):return sum(w for u,v,w in es if (u in S)!=(v in S))
 for count in [n-1,n-2]:
  for I in itertools.combinations(range(m),count):
   p=comps(I)
   if p is None:continue
   if count==n-2 and p[0]==p[1]:continue
   checks+=1
   path=[];off=[]
   for i in I:
    u,v,w=es[i]; q=comps(I,i)
    if count==n-1:
     S={j for j in range(n) if q[j]==q[u]}
     (path if q[0]!=q[1] else off).append(cut(S))
    else:
     a=q[u] if q[u] not in (q[0],q[1]) else q[v]
     assert a not in (q[0],q[1])
     S={j for j in range(n) if q[j]==a}
     off.append(cut(S))
   if max(off,default=0)>K:continue
   if count==n-1:
    c=max(c,K-max(path)) if K>=max(path) else c
   else:f=min(f,cut({j for j in range(n) if p[j]==p[0]}))
 return (c,f),checks
rng=random.Random(991)
def gen(m):
 if m==1:return rng.randrange(0,5)
 k=rng.randrange(1,m);return (rng.choice(['S','P']),gen(k),gen(m-k))
count=0; checks=0
for t in range(400):
 E=gen(rng.randrange(1,10))
 for K in range(sum(w for u,v,w in graph(E)[1])+1):
  bf,q=brute(E,K); dp=evaldp(E,K)
  assert bf==dp, (E,K,bf,dp)
  count+=1;checks+=q
print("PASS",count,"thresholds",checks,"forest and tree witnesses")
H=('P',1,('S',1,('P',('S',1,1),('S',1,1))))
G1=('S',1,H);G=('P',G1,1)
print("counterexample", [next(K for K in range(20) if evaldp(E,K)[0]>=0) for E in [G1,1,G]])
