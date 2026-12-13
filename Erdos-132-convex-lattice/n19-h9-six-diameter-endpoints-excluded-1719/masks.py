from itertools import combinations,permutations
from collections import Counter

def pair(a,b):return tuple(sorted((a,b)))
def edges(v):return set(combinations(sorted(v),2))
def show(G):return ''.join(str(i)+str(j) for i,j in sorted(G))

def ok(e,f,G,r):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    return e in {(a,c),(b,d)} or len({(a,c),(b,d)}&G)>=r

def masks():
    H=set(range(9))
    for v in range(2,5):
        V={0,v,v+1}; A=H-V
        inc={(0,v),(0,v+1)}
        pos=[e for e in sorted(edges(A)) if all(ok(e,f,set(),3) for f in inc)]
        for k in [4,5]:
            for E in combinations(pos,k):
                G=set(E)
                if not all(ok(e,f,G,3) for e,f in combinations(E,2)):continue
                N={i:{a+b-i for a,b in G if i in (a,b)} for i in A}
                if not all(N.values()):continue
                T={j for i in A for j in sorted(N[i],key=lambda j:(j-i)%9)[1:-1]}
                B=A-T
                slots=set()
                for chain in [sorted(i for i in B if i<v),sorted(i for i in B if i>v)]:
                    assert chain
                    slots.update(zip(chain,chain[1:]))
                flanks={pair(*q) for i in B if len(q:=N[i]-T)==2}
                assert flanks<=slots
                J=slots-flanks
                assert len(J)==10-2*k
                cand=[e for e in sorted(edges(H)-G-edges(V)) if all(ok(e,f,G,2) for f in G) and all(ok(e,f,G,1) for f in inc)]
                for a in range(len(cand)+1):
                    for Z in combinations(cand,a):
                        M=set(Z)|inc
                        if not all(ok(e,f,G,1) for e,f in combinations(Z,2)):continue
                        if sum(0 in z for z in Z)>2:continue
                        if any(sum(i in z for z in Z)>1 for i in [v,v+1]):continue
                        j=10-len(M)
                        yield G,M,A,V,T,slots,j

def chart(G,M,A,V,T,J):
    for sign in (1,-1):
        order=[(i*sign)%9 for i in range(9)]
        X,Q,C=order[0],order[1],order[-1]
        w=min(i for i in range(1,9) if order[i] in V)
        a,E,F,b=order[w-1:w+3]
        word=(X,Q,a,E,F,b,C)
        assert {X,E,F}==V
        assert len(set(word))==7
        assert G&edges(word)=={pair(a,C),pair(b,Q)}
        extra={pair(a,b),pair(C,Q)}
        assert (M&edges(word))-extra=={pair(X,i) for i in [a,b,E,F]}|{pair(E,C),pair(F,Q)}
        out=sorted(A-set(word))
        Jb=[i for i in out if pair(b,i) in J]
        Jc=[i for i in out if pair(C,i) in J]
        for kind in (1,0):
            if kind and pair(Q,a) not in J:continue
            if not kind and not (Jb and Jc):continue
            for k in ([b,C] if kind else [C]):
                for R in (Jb if k==b else Jc):
                    if not order.index(b)<order.index(R)<order.index(C):continue
                    if not {pair(R,Q),pair(R,a)}&G:continue
                    if any(pair(R,i) in G|M for i in (X,b,C,E,F)):continue
                    keys=[pair(k,R),pair(Q,a) if kind else pair(b,Jb[0])]
                    return kind,''.join(map(str,word+(k,R))),show(keys)
    raise AssertionError((G,M,J))

ct=Counter(); kinds=Counter()
for G,M,A,V,T,S,jmin in masks():
    N={i:set().union(*(set(z)-{i} for z in G if i in z)) for i in A}
    if max(map(len,N.values()))<=2:
        if len(G)==5:continue # P6
        if any(len(N[i])==len(N[k])==2 for i,k in G):continue # P4+P2
    for j in range(jmin+1,len(S)+1):
        for q in combinations(sorted(S),j):
            if set().union(*q)==A:continue
            assert j-jmin==1 and j==3 and len(M)==8
            kind,word,keys=chart(G,M,A,V,T,set(q))
            print(show(G),show(M),show(q),kind,word,keys)
            kinds[kind]+=1
            leaves={i for i in A if len(N[i])==1}
            assert sum(max(0,len(z&leaves)-1) for z in N.values())<=2
            assert any(not set(i)&set(k) for i,k in combinations(G,2))
            ct[len(G),''.join(map(str,sorted(map(len,N.values()))))]+=1
print('profiles',sorted(ct.items()),'kinds',sorted(kinds.items()))
