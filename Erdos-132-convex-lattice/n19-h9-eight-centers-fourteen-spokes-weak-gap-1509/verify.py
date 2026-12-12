"""Hinge choices under full support with six singles. No marks used."""
from itertools import combinations
from collections import Counter
import sys
H,C,T=range(9),set(range(8)),8
edges=list(combinations(H,2))
J0={(0,7)}|{(i,i+1) for i in range(7)}

def pair(i,j):return min(i,j),max(i,j)
def word(*v):return ''.join(map(str,v))
def show(E):return ''.join(word(*k) for k in sorted(E)) or '-'
def hull(v):return set(combinations(sorted(v),2))
def ordered(v,s):
    u=[s*(i-v[0])%9 for i in v]
    return u==sorted(u) and len(u)==len(set(u))

def graphs(G,tail):
    N=[{u+v-i for u,v in G if i in (u,v)} for i in H]
    if all(N[i] for i in C):
        if all(x==T for i in H for x in sorted(N[i],key=lambda v:(v-i)%9)[1:-1]):
            yield set(G),N
    for k,(i,j) in enumerate(tail):
        if len((N[i]|{j})&C)>2 or len((N[j]|{i})&C)>2:continue
        after=[(u,v) for u,v in tail[k+1:]
               if {u,v}&{i,j} or (i<u<j)!=(i<v<j)]
        yield from graphs(G+((i,j),),after)

cnt=Counter()
for G,N in graphs((),edges):
    A={i for i in H if N[i]}
    B={i for i in A if len(N[i]&C)==2}
    hinges=[(i,j) for i,j in edges if j-i in (1,8) and N[i]==N[j] and len(N[i])==1]
    active=T in A
    cnt[active,'graphs']+=1
    assert len(hinges)<=3
    for k in range(2,len(hinges)+1):
        for M in combinations(hinges,k):
            assert active or k==2
            cnt[active,'through M',k]+=1
            if active and 6+len(B)<11-k:continue
            if active and sum(N[i]=={T} for i in A)>k-2:continue
            cnt[active,'pass',k]+=1
            if '--ledger' in sys.argv:
                print('active' if active else 'inactive',show(G),show(M),word(*sorted(B)))
            F={tuple(sorted(N[i]&C)) for i in B}
            if active and k==2:
                assert len(B)==len(F)==4
                assert any(i in B&C and j in B&C for i,j in G)
                assert F&set(M) or set(M)=={(0,8),(7,8)} and (0,7) in F
            elif any(len(n)==3 for n in N):
                assert active and k==3 and len(B)==2
                assert {(0,8),(7,8)}<=set(M) and (0,7) in F and F&set(M)
                assert any(n=={0,7,8} for n in N)
                cnt[True,'star']+=1
            else:
                hubs={i for i in A if len(N[i])==2}
                assert len(hubs)==k and B<=hubs and len(B)==2
                assert all(len(N[i])==1 for i in A-hubs)
                assert all(N[i]<=A-hubs for i in hubs)
                assert {tuple(sorted(N[i])) for i in hubs}==set(M)
                assert F<=set(M)
                assert len(A)==3*k+(0 if active else 2)
print(sorted(cnt.items()))
assert cnt[False,'pass',2]==12 and cnt[True,'pass',2]==6 and cnt[True,'pass',3]==12
