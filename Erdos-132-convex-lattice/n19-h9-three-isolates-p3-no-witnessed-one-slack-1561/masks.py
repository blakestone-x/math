"""Three isolated centers and a P3: strict-gap census. Run with assertions enabled."""
from itertools import combinations
from collections import Counter
H=tuple(range(6))
def crosses(e,f):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 return e in {(a,c),(b,d)}
B=tuple(range(9))
def extensions(G,rest):
 yield G
 for t,e in enumerate(rest):
  yield from extensions(G|{e},[f for f in rest[t+1:]if crosses(e,f)])

def possible(e,f,G,need):
 if crosses(e,f):return True
 a,b,c,d=sorted(e+f)
 return len({(a,c),(b,d)}&G)>=need
def clique(rest,n,G):
 if n==0:
  yield set();return
 for j,e in enumerate(rest[:len(rest)-n+1]):
  tail=[f for f in rest[j+1:]if possible(e,f,G,1)]
  for Q in clique(tail,n-1,G):yield {e}|Q
Vsets=[(0,u,v)for u,v in combinations(range(1,9),2)if u<=v-u<=9-v]

ct=Counter();stats=Counter()
def both(u,v,items):
 a,b=sorted((u,v))
 return any(a<i<b for i in items) and any(i<a or b<i for i in items)

def matching(G):
 for Q in combinations(G,3):
  points=set().union(*Q)
  if len(points)==6 and sum(set(e)<=points for e in G)==3:
   return True
 return False

for G in extensions(set(),list(combinations(B,2))):
 S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
 active={u for u in B if S[u]}
 if len(active)<6:continue
 exc=set().union(*(set(sorted(S[i],key=lambda t:(t-i)%9)[1:-1]) for i in B))
 for V in Vsets:
  C=[i for i in B if i not in V]
  if not set(C)<=active-exc:continue
  g={(C.index(i),C.index(j))for i,j in G if i in C and j in C}
  if len(g)!=2 or len(set().union(*g))!=3:continue
  h=tuple(sorted(min(v-u,6-v+u) for u,v in g))
  N={v:set(C)&S[v]for v in B}
  F={i for i in C if not N[i]}
  Z=set(B)-active
  assert len(F)==3 and len(Z)<=1 and matching(G)
  assert not any(S[u]&S[v]for u,v in G)
  assert all(len(S[u]&S[v])<=1 for u,v in combinations(B,2))
  for u,v in combinations(F,2):
   if len(S[u])==len(S[v])==1 and tuple(sorted(S[u]|S[v])) in G:
    a,b=S[u]|S[v]
    assert not Z and both(a,b,C)
  M0={(v,(v+1)%9)for v in B if len(S[v])==1 and S[v]==S[(v+1)%9]}
  E={i for i in F if len(S[i])==1 and any(not both(P,R,set(C)-N[P])
                                             for P in S[i] for R in N[P]-{i})}
  k=len(M0)+len(E)+len(Z)
  assert k<=3 and not E and h in {(1,2),(2,3)}
  ct[h,k]+=1

  cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]
  for n in range(6,len(cand)+1):
   for M in clique(cand,n,G):
    T={v:{i for i in C if tuple(sorted((v,i)))in M}for v in B}
    if any(not N[v] and len(T[v])>2 for v in B):continue
    for j in range(max(0,10-n),6):
     for absent in combinations(H,6-j):
      if any(not N[v] and len(T[v])==2 and not any(T[v]=={C[g],C[(g+1)%6]} for g in absent)for v in B):continue
      W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in absent)}
      if any(len(N[i])<2 for v in set(V)-W for i in S[v]):continue
      if any(not N[v] and tuple(sorted((v,w)))in M for v in B for w in set(V)-W):continue
      strict=any(len(N[v])==2 and tuple(sorted(N[v])) not in M and
        any(N[v]=={C[t],C[(t+1)%6]} for t in set(H)-set(absent)) for v in B)
      b=n+j-10
      if not(strict and b==1 and k==3):continue
      def allows(f,z):
       if (f-z)%9 not in (1,8):return False
       return not any(tuple(sorted((z,R))) in M
         for P in S[f] for R in set(B)-{f,z,P}-S[f]-S[P])
      if Z and not any(allows(f,z)for f in F for z in Z):continue

      occupied={tuple(sorted((C[t],C[(t+1)%6])))for t in set(H)-set(absent)}
      sides={tuple(sorted(e)) for e in M0}
      root,={v for v in C if len(N[v])==2}
      piv={v for v in active-F if len(S[v])>=2}
      assert sides&occupied and root in piv and len(piv)==2
      other,=piv-{root}
      bad={v for v in piv if not (len(S[v])==2 and tuple(sorted(S[v])) in sides&occupied)}
      if bad and Z:stats['inactive']+=1;continue
      if other in bad:stats['other']+=1;continue
      triple=len(S[root])==3
      assert N[root]<=set(C) and len(N[root])==2
      assert S[other]==N[other] and len(S[other])==2
      assert tuple(sorted(N[root])) in occupied
      assert tuple(sorted(N[other])) in occupied
      if triple:
       assert not Z
       ends=N[root];a,=S[root]-ends
       assert a not in C and all(tuple(sorted((a,v))) in sides for v in ends)
      else:
       assert len(S[root])==2 and tuple(sorted(S[root])) in sides
      selected=N[root]|N[other]|{root,other}
      assert len(selected)==6
      cap={}
      for shift in (root,other):
       if triple and shift!=root:continue
       for sign in (1,-1):
        seq=sorted(selected,key=lambda x:sign*(x-shift)%9)
        if seq[1] not in piv:continue
        def idx(T):return tuple(sorted(''.join(map(str,sorted(seq.index(i) for i in pair)))for pair in T if set(pair)<=selected))
        assert idx(G)==('02','03','14','15')
        assert {'23','45'}<=set(idx(occupied))
        modes=[('04','13'),('01','25'),('01',),('25',),('04',)]
        if idx(M) in modes:
         q=modes.index(idx(M))
         if triple:
          assert q<=1
          q+=5
         cap[q]=seq
      assert cap
      stats[min(cap)]+=1
print('witnessed b=1',sum(stats.values()),'inactive',stats['inactive'],'second pivot',stats['other'])
print('chart labels',*[stats[q] for q in range(7)])
assert sum(stats.values())==140 and [stats[q]for q in range(7)]==[38,57,6,6,8,1,1]
