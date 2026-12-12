"""Repeat 1644, then classify k=2, e+j=10. Python 3, assertions on."""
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
       if not all((i+3)%6 in ks for i in ks):continue
       i=min(ks)
       bases={(i+2)%6,(i+5)%6}
       if bases<=H:
        stats['two']+=1
        continue
       code=min(''.join(map(str,sorted((w*a+b-(w<0))%6 for a in H)))
                for w in (1,-1) for b in range(6)
                if {(w*a+b-2*(w<0))%6 for a in ks}=={0,3})
       if any((q+1)%6 in H or (q-1)%6 in H for q in bases&H):
        assert any(not N[v] for v in V)
        cases[code]+=1
       else:
        stats['rest',code]+=1
        slots={tuple(sorted((C[i],C[(i+1)%6]))) for i in range(6) if i not in gaps}
        def enc(E,rev=False):
         def f(i):return (1-i)%9 if rev else i
         return ''.join(sorted(''.join(map(str,sorted((f(a),f(b))))) for a,b in E))
        flip=V==(0,1,5) and (enc(G)=='1525263748' or enc(G)=='263748' and (3,8) in M)
        fields=tuple(enc(L,flip) for L in (G,M,slots))
        print(code,''.join(map(str,V)),enc(G),enc(M),enc(slots),int(flip),*fields)
        rows.append(fields)
rest=sorted((k[1],v) for k,v in stats.items() if k[0]=='rest')
print('low',surv,'double bases',stats['two'])
print('one base and adjacent',sum(cases.values()),sorted(cases.items()))
print('other opposite',sum(v for k,v in rest),rest)
print('remaining',surv-stats['two']-sum(cases.values()))
assert surv==1085 and stats['two']==197 and sum(cases.values())==194
assert Counter(rows)=={
 ('0526374858','04061516252736','283478'):2,
 ('0526374858','04061516253847','232867'):2,
 ('263748','0405151625273658','3478'):2,
 ('263748','0405151625273658','3467'):2,
 ('1516263748','04052527384758','183467'):1,
}
print('remaining after nine',surv-stats['two']-sum(cases.values())-len(rows))
