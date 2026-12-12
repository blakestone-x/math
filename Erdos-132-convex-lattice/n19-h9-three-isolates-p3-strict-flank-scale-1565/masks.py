"""Three isolated centers and a P3: two-unit slack. Run with assertions enabled."""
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
      if strict and b<2:continue
      if not strict:stats['other']+=1;continue
      occupied={tuple(sorted((C[t],C[(t+1)%6])))for t in set(H)-set(absent)}
      sides={tuple(sorted(e)) for e in M0}
      piv={v for v in active-F if len(S[v])>=2}
      WT=sides&occupied
      def allows(f,z,thin):
       if (f-z)%9 not in (1,8):return False
       if thin:
        for P in S[f]:
         shift=1 if (z-f)%9==1 else -1
         chain=[i for i in B if 0<(shift*(i-z))%9<(shift*(P-z))%9]
         if any(S[i]-S[P] for i in chain):return False
       return not any(tuple(sorted((z,R))) in M
         for P in S[f] for R in set(B)-{f,z,P}-S[f]-S[P])
      zgood=any(allows(f,z,False) for f in F for z in Z)
      assert not any(allows(f,z,True) for f in F for z in Z)
      if k==3:assert Z and WT
      if b==3:stats['three']+=1;continue
      assert b==2
      def debt(bad):return min(len(bad)+1,len(bad|(set(C)-F)))
      small=len(WT)+1+int(bool(Z) and not zgood)<=k
      assert len(Z)+debt(piv)>k
      def can(v):
       if len(S[v])!=2 or tuple(sorted(S[v])) not in sides:return False
       return (tuple(sorted(S[v]))in occupied or
               any(all(tuple(sorted((z,R)))in M for R in S[v])for z in Z))
      bad={v for v in piv if not can(v)}
      equal=len(Z)+debt(bad)<=k
      if equal and k==3 and len(WT)==2:
       assert len(piv)==2 and not bad
       # Two disjoint occupied flanks in M0; both must attain m.
       assert debt({next(iter(piv))})==2
       assert {tuple(sorted(S[v]))for v in piv}==WT
       selected=piv|set().union(*WT)
       assert len(selected)==6
       hit=set()
       for shift in piv:
        for sign in (1,-1):
         seq=sorted(selected,key=lambda x:sign*(x-shift)%9)
         if seq[1] not in piv:continue
         def idx(T):return tuple(sorted(''.join(map(str,sorted(seq.index(i)for i in pair)))for pair in T if set(pair)<=selected))
         assert idx(G)==('02','03','14','15')
         assert {'23','45'}<=set(idx(occupied))
         modes=[('04','13'),('01','25'),('01',),('25',),('04',)]
         if idx(M) in modes:hit.add(modes.index(idx(M)))
       stats[min(hit)]+=1
       equal=False
      if not equal:continue
      assert len(Z)+1+len(bad)==k and len(bad|(set(C)-F))>len(bad)+1
      root,={v for v in C if len(N[v])==2}
      if k==1:
       assert not Z and not bad
       assert len(WT)==1 and S[root]==N[root] and tuple(sorted(N[root]))in WT
       assert all(S[i]=={root} for i in N[root])
       assert all(len(S[i])==1 and S[i]<=F for i in V)
       assert set().union(*(S[i]for i in V))==F
       assert j>=4
       stats['cap']+=1
      else:
       assert k==3 and len(WT)==1 and len(piv)==2
       assert {tuple(sorted(S[v]))for v in piv}==sides
       selected=piv|set().union(*sides)
       assert len(selected)==6
       hit=set()
       for shift in piv:
        for sign in (1,-1):
         seq=sorted(selected,key=lambda x:sign*(x-shift)%9)
         if seq[1] not in piv:continue
         def idx(T):return tuple(sorted(''.join(map(str,sorted(seq.index(i)for i in pair)))for pair in T if set(pair)<=selected))
         if '23' not in idx(occupied):continue
         assert idx(G)==('02','03','14','15')
         modes=[('04','13'),('01','25')]
         if idx(M) in modes:hit.add(modes.index(idx(M)))
       stats['new',min(hit)]+=1
      stats['both'if small else 'equal']+=1
print('equality only',stats['equal'],'both',stats['both'])
print('cap',stats['cap'],'one junction',stats['new',0],stats['new',1])
assert (stats['equal'],stats['both'])==(26,14)
assert (stats['cap'],stats['new',0],stats['new',1])==(26,6,8)
