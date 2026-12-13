"""At least eight diameter endpoints on a strict nonagon; seven marks."""
from itertools import combinations
from collections import Counter


H=range(9)
edges=list(combinations(H,2))
D9=[tuple((k+s*i)%9 for i in H) for k in H for s in (1,-1)]

def perm(E,v):
    return tuple(sorted(tuple(sorted((v[i],v[j]))) for i,j in E))

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def graphs(G,tail):
    A={i for e in G for i in e}
    if len(A)>=8 and tuple(sorted(G))==min(perm(G,v) for v in D9):
        yield G,A
    for k,e in enumerate(tail):
        after=[f for f in tail[k+1:] if diagonal(e,f,set(),1)]
        yield from graphs(G|{e},after)

def marks(G):
    cand=[e for e in edges if e not in G and all(diagonal(e,f,G,2) for f in G)]
    auto=[v for v in D9 if perm(G,v)==tuple(sorted(G))]
    for n in [7]:
        for U in combinations(cand,n):
            if not all(diagonal(e,f,G,1) for e,f in combinations(U,2)):continue
            if U==min(perm(U,v) for v in auto):yield set(U)


def pair(i,j):return tuple(sorted((i,j)))

def rows():
 for G,A in graphs(set(),edges):

  N={i:{sum(e)-i for e in G if i in e} for i in H}
  T={j for i in A for j in sorted(N[i],key=lambda j:(j-i)%9)[1:-1]}
  B=sorted(A-T)
  if len(B)<6:continue
  assert all(not (N[i]&N[j]) for i,j in G)
  assert all(len(N[i]&N[j])<=1 for i,j in combinations(A,2))
  for M in marks(G):
   forbid={j for i in A for j in sorted(N[i]|{sum(e)-i for e in M if i in e},key=lambda j:(j-i)%9)[1:-1]if pair(i,j) in M}
   flanks={pair(*(N[i]-T)) for i in B if len(N[i]-T)==2}
   for J0 in combinations([pair(i,j)for i,j in zip(B,B[1:]+B[:1])],3):
    J=set(J0)
    C=sorted(set(B)-forbid) # eligible; not a choice of exactly six centers
    if len(C)<6 or not set().union(*J)<=set(C):continue
    X=set(H)-A
    if X:
     hits=tuple(sorted(sum(e)-i for i in X for e in M if i in e))
     if not set(hits)<=set(B):continue
     if len(hits)>2 or len(hits)==2 and (hits in J or hits not in {pair(i,j) for i,j in zip(B,B[1:]+B[:1])}):continue
    if any(e in flanks-M for e in J):continue
    if X and len(hits)==2 and hits in flanks-M:continue
    yield G,A,C,J,M


def s(E):return ''.join(str(i)+str(j)for i,j in sorted(E))
def letters(L):return ''.join(map(str,L))

from sys import argv

def sub(U,E):return {e for e in E if set(e)<=set(U)}

def rotations(U):
 for i in range(len(U)):
  for t in [1,-1]:
   yield [U[(i+h*t)%len(U)] for h in range(len(U))]

previous1803={tuple(line.split()[:2]) for line in """01072356 0305162527 16
01072356 0305162536 16
01072356 0314162527 16
01072356 0314162536 16
01072356 0314162736 16
01072356 0314252736 16
01072356 0316252747 16
01072356 0316253647 16
01072356 1416252736 16
01072356 1416252747 16
01072356 1416253647 16
01234567 0305162527 16
01234567 0305162536 8
01234567 0305162547 8
01234567 0305162747 8
""".splitlines()}
def norm(U,*E):
 return min(tuple(s({pair(seq.index(i),seq.index(j)) for i,j in sub(seq,W)}) for W in E) for seq in rotations(sorted(U)))

def stage(G,A,M,V):
 for X in combinations(sorted(G),4):
  U=sorted(set().union(*X))
  if len(U)!=8 or len(sub(U,G))!=4:continue
  if len(sub(U,M))>=6 and len(sub(U,V))>=3:
   return '1794',letters(U)
 if len(G)==4:
  assert len(V)==4 and len(sub(A,M))==5
  if norm(A,V,M) not in previous1803:return '1803',letters(sorted(A))
 score=0
 good=[]
 triples=[]
 for X in combinations(sorted(G),3):
  U=sorted(set().union(*X))
  if len(U)!=6:continue
  score=max(score,sum(len(sub(u+v,G))==2 for u,v in combinations(X,2)))
  clean=len(sub(U,G))==3
  if clean:good.append(set(X))
  for seq in rotations(U):
   b,p,k,f,q,o=seq
   assert {pair(b,f),pair(p,q),pair(k,o)}==set(X)
   needed={pair(b,p),pair(p,k),pair(f,q)}
   if needed<=V-M-G and {pair(b,q),pair(p,f)}&M:
    triples.append(('1832' if clean else '1838',letters(seq)))
 if triples:
  tag,t=min(triples)
  assert tag=='1832' or score>=2
  return tag,t
 clip=len(G)==4 or any(len(R&T)==2 and len(set().union(*(R^T)))==3 for R,T in combinations(good,2))
 modes={'04131524':0,'0204131524':1,'0413152435':2,
        '041324':3,'04132435':4,
        '041315':5,'04131535':6,'02041315':7,'0413':8}
 charts=[]
 for X in good:
  for seq in rotations(sorted(set().union(*X))):
   def rec(E):return s({pair(seq.index(a),seq.index(b))for a,b in sub(seq,E)})
   assert rec(G)=='031425'
   m=rec(M)
   if m not in modes:continue
   needed={(0,1),(1,2)}
   if modes[m]==8:needed.add((4,5))
   if not {pair(seq[x],seq[y]) for x,y in needed}<=V-M-G:continue
   charts.append((modes[m],letters(seq)))
 if not charts or not clip:
  full=False
  cand=[]
  for X in combinations(sorted(G),2):
   U=set().union(*X)
   if len(U)!=4:continue
   for b,i,f,q in rotations(sorted(U)):
    assert {pair(b,f),pair(i,q)}==set(X)
    if not {pair(b,i),pair(f,q)}<=V-M-G:continue
    if not {pair(b,q),pair(i,f)}<=M:continue
    full=True
    for e in A-U:
     if pair(e,b)not in G|M:continue
     if any(pair(e,u)in G|M for u in [f,i,q]):continue
     if not any([b,i,e,f,q]==o for o in rotations(sorted(U|{e}))):continue
     for x in A-U-{e}:
      if pair(e,x) in V:cand.append(('1512D' if pair(e,b)in G else '1512U',letters([b,i,e,f,q,x])))
  if full:
   assert good or any(len(set().union(*X))==8 and len(sub(set().union(*X),G))<=7 for X in combinations(G,4))
   return min(cand)
  return 'open','-'
 mode,t=min(charts)
 if mode==8:
  assert len(A)==8 and len(G) in [4,5]
  assert all(pair(i,j) in G for i,j in zip(sorted(A)[:4],sorted(A)[4:]))
 return 'chart'+str(mode),t

ct=Counter(); residual=[]
for G,A,C,J,M in rows():
 E={i for e in M if set(e)-A for i in e if i in A}
 V=J|({tuple(sorted(E))}if len(E)==2 else set())
 tag,word=stage(G,A,M,V)
 if tag=='open':residual.append((G,A,C,J,M,V))
 ct[tag]+=1
 if '--ledger' in argv:
  print(s(G),s(M),letters(C),s(J),s(V),tag,word)
print('total',sum(ct.values()),'previous',[(k,ct[k]) for k in ('1794','1803','1832','1838','1512D','1512U')])
print('charts',[ct['chart'+str(i)]for i in range(9)])

stats=Counter()
for G,A,C,J,M,V in residual:
 if len(G)>4:
  assert len(set().union(*V))==2*len(V)
 else:
  assert len(V)==4
 stats[len(G),len(A),len(V),len(set().union(*V))]+=1
print('necessary',len(residual),sorted(stats.items()))
from collections import defaultdict
by=defaultdict(set)
words=Counter()
for G,A,C,J,M,V in residual:
 by[s(G),s(M)].add(frozenset(J))
 words[len(G),len(A),*norm(A,V,G,M)]+=1
tried=0
for key,family in by.items():
 for X in combinations(sorted(set().union(*family)),4):
  tried+=1
  assert not all(frozenset(Z) in family for Z in combinations(X,3))
print('four checks',tried,'words',len(words))
for k in sorted(words): print(*k,words[k])
