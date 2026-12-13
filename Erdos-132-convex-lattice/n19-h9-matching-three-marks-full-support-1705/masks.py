"""Matched six, k=3, eight or nine diameter endpoints. Run with assertions enabled."""
import sys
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

stats=Counter();rows=[]
for G in extensions(set(),list(combinations(B,2))):
 S={u:{v for v in B if tuple(sorted((u,v)))in G}for u in B}
 active={u for u in B if S[u]}
 if len(active)<8:continue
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
    if x!=3:continue
    if n>=9 and z<2:continue
    T={v:{i for i in C if tuple(sorted((v,i)))in M}for v in V}
    J={i:v for i in range(6)for v in V if not N[v] and T[v]=={C[i],C[(i+1)%6]}}
    if sum(len(T[v])>=2 for v in V if not N[v])!=len(J):continue
    ks={i for i in range(6) if tuple(sorted((C[i],C[(i+2)%6]))) in M}
    assert len(ks)==x
    if len({i%2 for i in ks})==1:continue
    for j in range(max(0,10-n),5):
     for gaps in combinations(range(6),6-j):
      if not set(J)<=set(gaps):continue
      W={v for v in V if any((v-C[g])%9<(C[(g+1)%6]-C[g])%9 for g in gaps)}
      if any(not N[v] and tuple(sorted((v,w)))in M|G for v in V for w in set(V)-W):continue
      H=set(J)|(set(range(6))-set(gaps))
      assert 0<=n+j-10<=x-1
      stats["base"]+=1

      if any(N[v] for v in set(V)-W):continue
      stats["outside"]+=1
      def low(a,b):
       return a not in J or b not in J or tuple(sorted((J[a],J[b])))not in G|M
      if any((i+3)%6 not in ks and {(i+2)%6,(i+5)%6}<=H and low((i+2)%6,(i+5)%6)
             and any(low(h,(i+2)%6) and low(h,(i+5)%6) for h in H-{(i+2)%6,(i+5)%6}) for i in ks):continue
      stats["single"]+=1
      if any((i+3)%6 in ks and {(i+2)%6,(i+5)%6}<=H for i in ks):continue
      stats["full"]+=1
      typ='123' if len({i%3 for i in ks})==2 else '114'
      rows.append((typ,len(active),n,j,len(H),V,G,M,gaps,ks,H,J))

def show(e):return ''.join(''.join(map(str,x)) for x in sorted(e))
def digits(s):return ''.join(map(str,sorted(s)))
def label(row):
 typ,na,n,j,h,V,G,M,gaps,ks,H,J=row
 C=[i for i in B if i not in V]
 slots={tuple(sorted((C[i],C[(i+1)%6]))) for i in range(6) if i not in gaps}
 return digits(V),show(G),show(M),show(slots)
def pairs(s):return {tuple(map(int,s[i:i+2]))for i in range(0,len(s),2)}
def classify(row):
 typ,na,n,j,h,V,G,M,gaps,ks,H,J=row
 v,g,marks,dbl=label(row)
 if g=="151626273748":
  assert (v,marks,dbl)==("025","04051417253658","18346778")
  return "1697.4"
 if v=="015":
  if g=="1525263748":
   def refl(edges):return {tuple(sorted((1-i)%9 for i in e)) for e in edges}
   G,M=refl(G),refl(M)
  m={e for e in M if set(e)&set(V)}
  assert show(G)=="0526374858" and show(m)=="0406151625" and (2,8) in pairs(dbl)
  assert M-m<=pairs("27363847")
  return "1684.0" if (2,7)in M else "1684.1"
 assert v=="025"
 m={e for e in M if set(e)&set(V)}
 if na==9:
  assert g=="051516263748" and show(m)=="0406252758" and show(M-m)=="363847"
  assert (6,7) in pairs(dbl)
  return "1689.9"
 assert g=="1516263748" and show(m)=="0405252758" and M-m<=pairs("14363847")
 assert {(6,7),(7,8)}&pairs(dbl)
 return "1689.8"
assert len(set(map(label,rows)))==len(rows)
assert all(r[2]+r[3] in (10,11) for r in rows)
excess=Counter(classify(r) for r in rows if r[2]+r[3]==11)
left=[r for r in rows if r[2]+r[3]==10]
print("stages",dict(stats))
print("surplus transfers",sorted(excess.items()))
print("left",len(left),"by gaps, endpoints, marks, actual")
print(sorted(Counter((r[0],r[1],r[2],r[4])for r in left).items()))
assert len(left)==1112 and sum(excess.values())==43
if "--left" in sys.argv:
 for item in sorted(map(label,left)):print(*item)
