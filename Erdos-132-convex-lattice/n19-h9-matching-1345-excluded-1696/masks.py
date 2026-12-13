"""Repeat the 1689 census, then classify the remaining 29. Python 3, assertions on."""
from itertools import combinations
from collections import Counter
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

cases=Counter();surv=0;stats=Counter();counts=Counter();rows=[]
for G in extensions(set(),list(combinations(B,2))):
 S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
 active={u for u in B if S[u]}
 if len(active)<6:continue
 exc=set().union(*(set(sorted(S[i],key=lambda t:(t-i)%9)[1:-1]) for i in B))
 for V in Vsets:
  C=[i for i in B if i not in V]
  if not set(C)<=active-exc:continue
  g={(C.index(i),C.index(j))for i,j in G if i in C and j in C}
  if g!={(0,3),(1,4),(2,5)}:continue
  N={v:set(C)&S[v]for v in B}
  Z=set(B)-active;z=len(Z)
  cand=[e for e in combinations(B,2)if e not in G and all(possible(e,f,G,2)for f in G)]

  for n in range(6,len(cand)+1):
   for M in clique(cand,n,G):
    x=sum(set(e)<=set(C)for e in M)
    q=sum(sum(v in e and bool(set(e)&set(C)) for e in M)==2 for v in Z)
    if not 1<=x<=2:continue
    if n>=9 and z<2:continue
    T={v:{i for i in C if tuple(sorted((v,i)))in M}for v in V}
    J={i:v for i in range(6)for v in V if not N[v] and T[v]=={C[i],C[(i+1)%6]}}
    if sum(len(T[v])>=2 for v in V if not N[v])!=len(J):continue
    ks={i for i in range(6) if tuple(sorted((C[i],C[(i+2)%6]))) in M}
    assert len(ks)==x
    for j in range(max(0,10-n),5):
     for gaps in combinations(range(6),6-j):
      if not set(J)<=set(gaps):continue
      W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in gaps)}
      if any(not N[v] and tuple(sorted((v,w)))in M|G for v in V for w in set(V)-W):continue
      eff=set(range(6))-set(gaps)|{i for i in J if J[i]in Z}
      def kill(h):
       return any({(i+1)%6,(i+4)%6}&ks and {(i+t)%6 for t in [-1,0,1,3]}<=h or {(i+1)%6,(i+4)%6}<=ks and {(i+t)%6 for t in [-1,0,1,2,4]}<=h for i in range(6))

      if kill(eff):continue

      if any(kill(eff|{i})for i in J):continue
      H=set(J)|(set(range(6))-set(gaps))
      assert 0<=n+j-10<=x-1
      stats[x,0]+=1
      # With only one center mark, actual junctions are pairwise low.
      if x==1 and any(tuple(sorted((v,w)))in M|G for v,w in combinations(J.values(),2)):continue
      stats[x,1]+=1
      if any(N[v] for v in set(V)-W):continue
      stats[x,2]+=1
      if z==2 and tuple(sorted(Z))not in M:continue
      stats[x,3]+=1
      counts[x,n,j,len(H),len(active)]+=1
      if x==2 and n+j==10:
       if any(tuple(sorted((v,w)))in M|G for v,w in combinations(J.values(),2)):continue
       surv+=1
       if all((i+3)%6 in ks for i in ks):continue
       i=min(ks)
       dist=min(max(ks)-i,6+i-max(ks))
       code=min(''.join(map(str,sorted((w*a+b-(w<0))%6 for a in H)))
                for w in (1,-1) for b in range(6)
                if {(w*a+b-2*(w<0))%6 for a in ks}=={0,dist})
       rows.append((dist,len(active),n,code,V,G,M,gaps,ks,H,J))
stats=Counter()
openwords=Counter()
for dist,active,n,code,V,G,M,gaps,ks,H,J in rows:
 assert len(H)>=3
 hits={i for i in ks if {(i+2)%6,(i+5)%6}<=H}
 stats[dist,len(hits)]+=1
 if not hits:openwords[dist,code]+=1
assert surv==1085 and len(rows)==685 and sum(openwords.values())==93
print('all low',surv,'nonopposite',len(rows))
print('by step separation and qualifying mark count',sorted(stats.items()))
print('no qualifying mark',sum(openwords.values()),sorted(openwords.items()))
def show(E):return ''.join(str(a)+str(b) for a,b in sorted(E))


base={'AU','BF','BR','FL','PQ'}
marks={'AF','BQ','LU'}
modes=[(base,marks|{'LR','PR'}),(base,marks|{'PR'}),
       (base|{'PR'},marks|{'LR'}),(base,marks|{'LR'})]
hist=Counter();tail=[]
for dist,active,n,code,V,G,M,gaps,ks,H,J in rows:
 if any({(i+2)%6,(i+5)%6}<=H for i in ks) or V==(0,1,5) or V==(0,2,5)and n==7:continue
 assert active==8 and len(H)==4 and len(J)==n-6
 C=[i for i in B if i not in V]
 if (dist,code)!=(1,'1345'):
  assert V==(0,2,5) and n==6
  tail.append((show(G),show(M),show({tuple(sorted((C[i],C[(i+1)%6]))) for i in H})))
  continue
 found=set()
 for w in (1,-1):
  for b in range(6):
   if {(w*i+b-(w<0))%6 for i in H}!={0,2,3,4}:continue
   if {(w*i+b-2*(w<0))%6 for i in ks}!={0,5}:continue
   k={v:'QABPUF'[(w*i+b)%6]for i,v in enumerate(C)}
   def words(E):return {''.join(sorted([k[a],k[d]]))for a,d in E}
   for t in V:
    if any(t in e for e in G):continue
    a,r=[v for v in V if v!=t]
    for x,y in [(a,r),(r,a)]:
     k[x],k[y],k[t]='LRT'
     order=''.join(k[(C[(-w*b)%6]+w*i)%9] for i in B)
     if order.replace('T','')!='QALBPUFR':continue
     assert set(J.values())<={t}
     if J: assert not {'LT','RT'}&words(M)
     core=(words(G),{e for e in words(M) if 'T' not in e})
     if core in modes:found.add(modes.index(core))
 assert len(found)==1
 hist[found.pop(),len(J)]+=1
print('1345 by mode and hull occupants',sorted(hist.items()))
print('remaining 025: diameter, marks, occupied pairs')
for item in sorted(tail):print(*item)
assert sum(hist.values())==22 and len(set(tail))==len(tail)==7