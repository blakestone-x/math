from itertools import combinations
from collections import Counter
def pairs(v):return set(combinations(sorted(v),2))
def link(i,j):return tuple(sorted((i,j)))
def crossing(e,f):
 if set(e)&set(f):return True
 a,b,c,d=sorted(e+f)
 return e in {(a,c),(b,d)}
def possible(e,f,G,k):
 if crossing(e,f):return True
 a,b,c,d=sorted(e+f)
 return len({(a,c),(b,d)}&G)>=k
def layout():
 H=set(range(9))
 for y in range(2,5):
  V={0,y};D=H-V
  edges=[e for e in sorted(pairs(D))if crossing(e,(0,y))]
  for k in (4,5,6):
   for sub in combinations(edges,k):
    G=set(sub)
    if not all(crossing(e,f)for e,f in combinations(G,2)):continue
    N={i:{u+v-i for u,v in G if i in(u,v)}for i in H}
    if not all(N[i]for i in D):continue
    for T in combinations(sorted(D),2):
     C=sorted(D-set(T))
     if any(set(sorted(N[i],key=lambda v:(v-i)%9)[1:-1])&set(C)for i in D):continue
     deg=tuple(sorted(len(N[i]-set(T))for i in C))
     slots={link(i,j):set(t for t in H if 0<(t-i)%9<(j-i)%9)for i,j in zip(C,C[1:]+C[:1])}
     gaps={e for e,z in slots.items() if z&V}
     assert len(gaps)==2
     flanks={tuple(sorted(N[i]-set(T)))for i in D if len(N[i]-set(T))==2}
     assert not gaps&flanks and flanks<=set(slots)
     cand=set(e for e in pairs(H)-{(0,y)}-G if all(possible(e,f,G,2)for f in G)and possible(e,(0,y),G,1))
     yield G,C,N,T,slots,flanks,gaps,cand,deg,y

import sys
def show(g):return ''.join(str(i)+str(j)for i,j in sorted(g))
stats=Counter()
cases=Counter()
for G,C,N,T,slots,flanks,gaps,cand,deg,y in layout():
    assert any(not (set(e)&set(f)) for e,f in combinations(G,2))
    cap=sum(max(0,len([u for u in n if len(N[u])==1])-1)for n in N.values())
    stats[cap]+=1
    if cap<2:continue
    assert y in (3,4) and len(cand)==6
    legs=[y-1,y+1,8,1]
    B,P,F,Q=legs
    base=set(legs)|{0,y}
    assert pairs(base)&G=={link(B,F),link(P,Q)}
    M=cand|{(0,y)}
    assert (pairs(base)&M)-{link(B,P),link(F,Q)}=={(0,y),link(0,B),link(0,P),link(y,F),link(y,Q)}
    J=set(slots)-gaps
    assert len(J)==3
    assert J&pairs(legs)<={link(B,Q),link(P,F)}
    assert len([e for e in J if set(e)&set(legs)])>=2
    choices=[]
    for j,L in enumerate(legs):
        for E in C:
            if E in legs or link(L,E) not in J:continue
            a,b=(Q,B) if j in (0,3) else (P,F)
            assert a<E<b and link(E,a) not in G|M and link(E,b) not in G|M
            assert link(E,0) not in G|M and link(E,y) not in G|M
            opp=set(legs)-{a,b}
            assert opp&N[E]
            if opp<=N[E]:assert link(*opp) in J
            assert any(i!=j and any(legs[i] in e for e in J)
                       for i in range(4))
            choices.append((L,E))
    assert choices
    cases[y,cap]+=1
    if '--ledger' in sys.argv:print(y,T,show(G),show(M),show(J),cap,choices)
print('profiles by minimum cap',sorted(stats.items()))
print('chart profiles by inactive label and cap',sorted(cases.items()))
assert sum(stats.values())==290 and sum(cases.values())==29
