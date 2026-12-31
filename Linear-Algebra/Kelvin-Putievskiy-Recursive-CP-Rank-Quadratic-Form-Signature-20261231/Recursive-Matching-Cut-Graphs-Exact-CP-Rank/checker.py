"""Exact modular constructive checks on matching-cut graphs; endpoint-share routine from the forest companion."""
from itertools import product
from random import Random
from collections import Counter
from functools import lru_cache
rng=Random(26124901)
def tr(M):return [list(z) for z in zip(*M)]
def cat(Ms,n):return [sum((M[i] for M in Ms),[]) for i in range(n)]
def rref(M,p):
 M=[list(z) for z in M];n=len(M[0]) if M else 0;m=len(M);J=[]
 for j in range(n):
  k=next((k for k in range(len(J),m) if M[k][j]%p),None)
  if k is None:continue
  i=len(J);M[i],M[k]=M[k],M[i];v=pow(M[i][j]%p,-1,p);M[i]=[z*v%p for z in M[i]]
  for k in range(m):
   if k!=i:
    v=M[k][j];M[k]=[(a-v*b)%p for a,b in zip(M[k],M[i])]
  J.append(j)
  if len(J)==m:break
 return M,J
def rank(M,p):return len(rref(M,p)[1])
def solve(M,b,p):
 n=len(M[0]);R,J=rref([a+[z] for a,z in zip(M,b)],p)
 if n in J:return None,None
 x=[0]*n
 for i,j in enumerate(J):x[j]=R[i][-1]
 K=[]
 for k in range(n):
  if k not in J:
   z=[0]*n;z[k]=1
   for i,j in enumerate(J):z[j]=-R[i][k]%p
   K.append(z)
 return x,K
def factor(A,p):
 J=rref(A,p)[1];L=[[a[j] for j in J] for a in A]
 R=[solve(L,b,p)[0] for b in tr(A)] if J else [[] for a in A[0]]
 return L,R
def dot(a,b,p):return sum(x*y for x,y in zip(a,b))%p
def plus(a,b,p):return [(x+y)%p for x,y in zip(a,b)]
def evaluate(q,c,a,edges,p,construct=False):
 n=len(q);F=[(i,j,*factor(A,p)) for i,j,A in edges];inc=[[]for _ in q]
 for e,(i,j,L,R) in enumerate(F):inc[i].append((e,L));inc[j].append((e,R))
 bases=[];nulls=[];bad=[];offset={}
 for i in range(n):
  t=0
  for e,M in inc[i]:offset[i,e]=(t,t+len(M[0]));t+=len(M[0])
  M=cat([M for e,M in inc[i]],q[i])
  x,K=solve(M,a[i],p)
  if x is None:bad.append(i);x=[0]*t;K=[]
  bases.append(x);nulls.append(K)
 def scalar(Z):
  return sum(dot(Z[i][slice(*offset[i,e])],Z[j][slice(*offset[j,e])],p) for e,(i,j,L,R) in enumerate(F))%p
 kap=scalar(bases);allK=False;Z=[x[:] for x in bases]
 if not bad:
  # Search nonzero derivative at zero or one neighboring-vertex parameter.
  params=[(i,k) for i in range(n) for k in range(len(nulls[i]))]
  for i,k in params:
   for j,l in [(i,-1)]+[(j,l) for j,l in params if j!=i]:
    Y=[x[:] for x in bases]
    if l>=0:Y[j]=plus(Y[j],nulls[j][l],p)
    C0=scalar(Y);Y[i]=plus(Y[i],nulls[i][k],p);der=(scalar(Y)-C0)%p
    if der:
     allK=True
     Y[i]=plus(Y[i],[z*((c-C0)*pow(der,-1,p)-1) for z in nulls[i][k]],p)
     assert scalar(Y)==c;Z=Y;break
   if allK:break
 ebase=sum(len(L[0]) for i,j,L,R in F)
 value=ebase+len(bad) if bad else ebase+int(not allK and kap!=c)
 if not construct:return value,ebase,len(bad),allK,kap
 terms=[]
 for e,(i,j,L,R) in enumerate(F):
  ui=Z[i][slice(*offset[i,e])];uj=Z[j][slice(*offset[j,e])]
  for k in range(len(L[0])):
   T=[[1]+[0]*q[l] for l in range(n)];T[i]=[uj[k]]+[z[k] for z in L];T[j]=[ui[k]]+[z[k] for z in R];terms.append(T)
 extra=(c-scalar(Z))%p
 if bad:
  for i in bad:
   T=[[1]+[0]*q[l] for l in range(n)];T[i]=[extra]+a[i];extra=0;terms.append(T)
 elif extra:
  T=[[1]+[0]*q[l] for l in range(n)];T[0][0]=extra;terms.append(T)
 assert len(terms)==value
 return value,ebase,len(bad),allK,kap,terms
def check_entries(q,c,a,edges,p,terms):
    dims=[z+1 for z in q];total=1
    for z in dims:total*=z
    idx={(i,j):M for i,j,M in edges}
    if total<=2500:
        I=product(*map(range,dims))
    else:
        low=[tuple(0 for _ in q)]
        for i in range(len(q)):
            for u in range(1,dims[i]):
                x=[0]*len(q);x[i]=u;low.append(tuple(x))
        for i in range(len(q)):
            for j in range(i+1,len(q)):
                for u in range(1,dims[i]):
                    for v in range(1,dims[j]):
                        x=[0]*len(q);x[i]=u;x[j]=v;low.append(tuple(x))
        I=low+[tuple(rng.randrange(z) for z in dims) for _ in range(100)]
    n=0
    for ix in I:
        active=[i for i,z in enumerate(ix) if z]
        want=c if not active else a[active[0]][ix[active[0]]-1] if len(active)==1 else idx[tuple(active)][ix[active[0]]-1][ix[active[1]]-1] if tuple(active) in idx else 0
        got=0
        for T in terms:
            z=1
            for j,k in enumerate(ix):z=z*T[j][k]%p
            got=(got+z)%p
        assert got==want,(ix,want,got)
        n+=1
    return n

def cycle(n):return sorted({tuple(sorted((i,(i+1)%n))) for i in range(n)})
def cube(d):return [(i,i^(1<<k))for i in range(1<<d)for k in range(d)if not(i>>k&1)]
def grid(m,n):return [(i*n+j,(i+1)*n+j)for i in range(m-1)for j in range(n)]+[(i*n+j,i*n+j+1)for i in range(m)for j in range(n-1)]
def test_graph(p,n,edges,case,ports=False):
    deg=[sum(i in e for e in edges)for i in range(n)]
    q=[max(1,d) for d in deg] if ports else [rng.randint(1,3) for _ in range(n)]
    if ports:
        nxt=[0]*n;AA=[]
        for i,j in edges:
            D=[[0]*q[j]for _ in range(q[i])];D[nxt[i]][nxt[j]]=1;nxt[i]+=1;nxt[j]+=1;AA.append((i,j,D))
        a=[[1]*z if deg[i] else [0]*z for i,z in enumerate(q)]
        c=(len(edges)+case)%p
    else:
        AA=[]
        for i,j in edges:
            M=[[rng.randrange(p)for y in range(q[j])]for x in range(q[i])]
            if not rank(M,p): M[0][0]=1
            AA.append((i,j,M))
        a=[[rng.randrange(p)for _ in range(qi)]for qi in q]
        c=rng.randrange(p)
        if case%2==0:
            a=[[0]*qi for qi in q]
            for i,j,M in AA:
                L,R=factor(M,p)
                for k,U in [(i,L),(j,R)]:
                    t=[rng.randrange(p)for _ in range(len(U[0]))]
                    a[k]=plus(a[k],[dot(row,t,p)for row in U],p)
    ans=evaluate(q,c,a,AA,p,True)
    if ports:
        assert ans[0]==len(edges)+int(case!=0) and not ans[2] and not ans[3] and ans[4]==len(edges)%p
    cnt['generator_cases']+=1
    cnt['singleton_scalar_matches']+=not ans[2] and not ans[3] and c==ans[4]
    cnt['singleton_scalar_mismatches']+=not ans[2] and not ans[3] and c!=ans[4]
    cnt['all_scalar_cases']+=bool(ans[3]);cnt['defect_cases']+=bool(ans[2])
    # Test significance compression with nonzero capacity scale; choose scale -1
    # also to cover zero sigma even where a particular radix shape lacks it.
    for depth in (1,2,3):
        scales=[pow(p-1,s,p)for s in range(depth)];sig=sum(scales)%p
        qq=[depth*z for z in q]
        aa=[[(ls*t)%p for ls in scales for t in v]for v in a]
        BB=[]
        for i,j,M in AA:
            D=[[0]*qq[j] for _ in range(qq[i])]
            for s,ls in enumerate(scales):
                for u in range(q[i]):
                    for v in range(q[j]): D[s*q[i]+u][s*q[j]+v]=ls*M[u][v]%p
            BB.append((i,j,D))
        rr=evaluate(qq,sig*c%p,aa,BB,p,True)
        expected=depth*ans[1]+ans[2] if ans[2] else depth*ans[1]+int(not ans[3] and sig*(c-ans[4])%p!=0)
        assert rr[0]==expected
        cnt['block_cases']+=1;cnt['zero_sigma']+=not sig
        cnt['coefficient_checks']+=check_entries(qq,sig*c%p,aa,BB,p,rr[-1])

cnt=Counter()
for p in (2,3,5,7):
    for n,edges in [(4,cycle(4)),(5,cycle(5)),(6,grid(2,3)),(8,cube(3)),(8,cycle(4)+[(3,4),(4,5),(5,6),(6,7),(4,7)])]:
        for case in range(6):
            test_graph(p,n,edges,case)
        for case in (0,1):test_graph(p,n,edges,case,ports=True)
print('PASS',dict(cnt))
