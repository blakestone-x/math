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
                        yield G,M,A,V,T,J,j

def orientations(y):
    for i in range(len(y)):
        for sign in (1,-1):
            yield tuple(y[(i+sign*k)%len(y)] for k in range(len(y)))

def test(G,M,A,V,T,J,j):
    assert len(G)==4 and 1<=j<=2
    H=G|M
    if j==1:
        for word in orientations(range(9)):
            B,P,K,L,E,F,Q,X,R=word
            if {X,K,L}!=V or X!=0:continue
            B0={pair(B,F),pair(P,Q),pair(R,E)}
            M0={pair(B,Q),pair(P,F),pair(X,P),pair(X,E),pair(X,K),pair(X,L),pair(Q,K),pair(R,L)}
            if J!={pair(B,P),pair(F,Q)} or T:continue
            for mode in range(2):
                d,m=(pair(B,E),pair(F,R)) if mode else (pair(F,R),pair(B,E))
                if G==B0|{d} and M==M0|{m}:return 'one'+str(mode),word
    assert j==2
    for B,P,F,Q in orientations(sum(sorted(J),())):
        if pair(B,P) not in J or pair(F,Q) not in J:continue
        if pair(B,F) not in G or pair(P,Q) not in G or pair(B,Q) not in M:continue
        if pair(P,F) in M:
            for E in sorted((A|V)-{B,P,F,Q}):
                if (B,P,E,F,Q) not in orientations(sorted([B,P,E,F,Q])):continue
                for U in sorted(V-{B,P,E,F,Q}):
                    if pair(E,U) not in M:continue
                    word=(B,P,E,F,Q,U)
                    for mode in range(3):
                        Ds={pair(B,F),pair(P,Q)}
                        Ms={pair(B,Q),pair(P,F),pair(E,U)}
                        (Ds if mode==0 else Ms).add(pair(B,E))
                        if mode==2:Ms.add(pair(U,F))
                        if G&edges(word)==Ds and M&edges(word)==Ms:return 'full'+str(mode),word
        elif not T and pair(P,F) not in H:
            for word in orientations(sorted(A)):
                R,b,p,U,f,q=word
                if (b,p,f,q)!=(B,P,F,Q):continue
                if pair(R,U) not in G or any(pair(word[i-1],word[i]) in H for i in range(6)):continue
                for mode,(o,r) in enumerate(((B,R),(P,U))):
                    if pair(o,0) in M and pair(r,0) in M:return 'half'+str(mode),word
    raise AssertionError((G,M,J,j))

counts=Counter(); shapes=Counter()
for G,M,A,V,T,J,j in masks():
    shapes[len(G),len(M)]+=1
    if j>len(J):continue
    name,word=test(G,M,A,V,T,J,j)
    counts[name]+=1
    print(show(G),show(M),show(J),j,name,''.join(map(str,word)))
print('hull counts',sorted(shapes.items()))
print('tests',sorted(counts.items()))
