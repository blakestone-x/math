"""Modular exact edge-share constructions on matrix-aware graphs. Routines adapted from forest and matching-cut companions."""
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
def all_sparse_coefficients(q,c,a,edges,p,terms):
    """Expand every nonzero product coordinate; compare exact sparse dictionaries."""
    from collections import defaultdict
    D=len(q);target=defaultdict(int);actual=defaultdict(int);zero=(0,)*D
    target[zero]=c
    for i,v in enumerate(a):
        for j,z in enumerate(v):
            key=list(zero);key[i]=j+1;target[tuple(key)]=z
    for i,j,M in edges:
        for u,row in enumerate(M):
            for v,z in enumerate(row):
                key=list(zero);key[i]=u+1;key[j]=v+1;target[tuple(key)]=z
    for T in terms:
        factors=[[(j,z) for j,z in enumerate(v) if z%p]for v in T]
        for coords in product(*factors):
            val=1
            for j,z in coords:val=val*z%p
            key=tuple(j for j,z in coords);actual[key]=(actual[key]+val)%p
    target={k:v%p for k,v in target.items() if v%p}
    assert {k:v for k,v in actual.items() if v}==target
    return len(actual),len(target)

def peel_eligible(q,edges,p,active,i):
    incident=[M if u==i else tr(M) for u,v,M in edges if i in (u,v) and u in active and v in active]
    if not incident:return True
    return rank(cat(incident,q[i]),p)==sum(rank(M,p)for M in incident)

def peel(q,edges,p):
    active=set(range(len(q)));order=[]
    while active:
        i=next((i for i in sorted(active) if peel_eligible(q,edges,p,active,i)),None)
        if i is None:return order
        order.append(i);active.remove(i)
    return order

def cut_independent(q,edges,p,X):
    X=set(X);cross=[(i,j,M)for i,j,M in edges if (i in X)!=(j in X)]
    active=set(range(len(q)))
    return all(peel_eligible(q,cross,p,active,i)for i in active)

def port_family(n,edges,p,one_side=None,extra=False):
    # Give independent rank-one or rank-two coordinate ports at each required side.
    ranks=[rng.choice((1,1,2))for e in edges]
    q=[0]*n
    for (i,j),r in zip(edges,ranks):
        q[i]+=r;q[j]+=r
    independent=set(range(n))if one_side is None else set(one_side)
    for i in range(n):
        if i not in independent:q[i]=2
        q[i]=max(q[i],1)+int(extra and i==0)
    nxt=[0]*n;AA=[]
    for (i,j),r in zip(edges,ranks):
        M=[[0]*q[j]for _ in range(q[i])]
        for k in range(r):
            ui=nxt[i]+k if i in independent else k
            vj=nxt[j]+k if j in independent else k
            M[ui][vj]=rng.randrange(1,p)
        if i in independent:nxt[i]+=r
        if j in independent:nxt[j]+=r
        AA.append((i,j,M))
    return q,AA

def separated_grid_example(p,extra):
    # Triangles exist. Every vertex has two identical internal-image ports,
    # so no initial peeling is legal. Across X|Y each edge has distinct ports.
    q=[5+int(extra and i==0)for i in range(8)];edges=[]
    for base in (0,4):
        for i,j in [(base,base+1),(base+1,base+2),(base+2,base+3),(base,base+3)]:
            M=[[0]*q[j]for _ in range(q[i])];M[0][0]=1;edges.append((i,j,M))
    for i in range(4):
        for j in range(4,8):
            M=[[0]*q[j]for _ in range(q[i])];M[1+j-4][1+i]=1;edges.append((i,j,M))
    assert not peel(q,edges,p)
    assert cut_independent(q,edges,p,range(4))
    return q,edges
def test(p,q,AA,case,kind):
    n=len(q);a=[[0]*v for v in q]
    for i,j,M in AA:
        L,R=factor(M,p)
        for k,U in [(i,L),(j,R)]:
            t=[rng.randrange(p)for _ in range(len(U[0]))]
            a[k]=plus(a[k],[dot(row,t,p)for row in U],p)
    if case%3==2: a[0][-1]=(a[0][-1]+1)%p # unused port in selected fixtures
    provisional=evaluate(q,0,a,AA,p)
    c=(provisional[4]+(case%2))%p
    ans=evaluate(q,c,a,AA,p)
    if kind=='separated_cut' and case%3!=2:
        assert ans[3] and not ans[2] and ans[0]==24
    if kind=='complete_ports' and case%3!=2:
        assert not ans[3] and not ans[2] and ans[0]==ans[1]+int(case%2)
    if case%3==2:
        assert ans[2]>0
    count['generator_cases']+=1;count[kind]+=1
    count['scalar_matches']+=not ans[2] and not ans[3] and c==ans[4]
    count['scalar_mismatches']+=not ans[2] and not ans[3] and c!=ans[4]
    count['all_scalar_cases']+=bool(ans[3]);count['defect_cases']+=bool(ans[2])
    for depth in (1,2,3):
        scales=[pow(p-1,s,p)for s in range(depth)];sig=sum(scales)%p
        qq=[depth*z for z in q];aa=[[(ls*t)%p for ls in scales for t in v]for v in a]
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
        if kind=='separated_cut':assert cut_independent(qq,BB,p,range(4)) and not peel(qq,BB,p)
        else:assert len(peel(qq,BB,p))==n
        count['block_cases']+=1;count['zero_sigma']+=not sig
        ct,st=all_sparse_coefficients(qq,sig*c%p,aa,BB,p,rr[-1])
        count['expanded_coefficient_records']+=ct;count['nonzero_target_records']+=st
count=Counter()
for p in (2,3,5,7):
    for case in range(9):
        q,AA=port_family(5,[(i,j)for i in range(5)for j in range(i+1,5)],p,extra=True)
        assert len(peel(q,AA,p))==5
        test(p,q,AA,case,'complete_ports')
        q,AA=port_family(6,[(i,j)for i in range(3)for j in range(3,6)],p,one_side=range(3),extra=True)
        assert len(peel(q,AA,p))==6
        test(p,q,AA,case,'one_side_ports')
        q,AA=separated_grid_example(p,extra=True)
        test(p,q,AA,case,'separated_cut')
print('PASS',dict(count))
