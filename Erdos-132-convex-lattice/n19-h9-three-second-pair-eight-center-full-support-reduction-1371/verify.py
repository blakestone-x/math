"""Nine strict hull vertices, 8 sterile. C=0,...,7; 17 spokes and t=0."""
from itertools import combinations, combinations_with_replacement
from collections import Counter
H,C,T=range(9),range(8),8
edges=list(combinations(H,2))
J0={(0,7)}|{(i,i+1) for i in range(7)}
def pair(i,j):
    return min(i,j),max(i,j)
def cross(e,f):
    a,b=e
    c,d=f
    return a<c<b<d or c<a<d<b

def diameter_graphs(G,tail):
    N=[{a+b-i for a,b in G if i in (a,b)} for i in H]
    if all(N[i] for i in C):
        if all(x==T for i in H for x in
               sorted(N[i],key=lambda j:(j-i)%9)[1:-1]):
            yield set(G),N
    for k,e in enumerate(tail):
        a,b=e
        if len((N[a]|{b})-{T})>2 or len((N[b]|{a})-{T})>2:continue
        later=[f for f in tail[k+1:] if set(e)&set(f) or cross(e,f)]
        yield from diameter_graphs(G+[e],later)

def assignment(N,M,J,S,all_inner):
    # Slots 0..6 are junctions, 7..9 are open-arc singles.
    sites=[set(e) for e in sorted(J)]+[{c} for c in S]
    options={}
    for i in H:
        allowed={c for c in C if c!=i and pair(i,c) not in M
                 and all(c in N[i] or c in N[v] for v in N[i])}
        choices=[]
        for k,contacts in enumerate(sites):
            if not contacts<=allowed:continue
            if all_inner and k>=7:
                c=S[k-7]
                if pair(c,i) in J and S.count(c)<3:continue
                if any(pair(c,j) in J and pair(i,j) in M for j in C) and S.count(c)<2:continue
            choices.append(k)
        options[i]=choices
    cap=len(M)-(1 if all_inner else 2)
    if sum(not x for x in options.values())>cap:return False
    order=sorted(H,key=lambda i:len(options[i]))
    def extend(k,miss,out):
        if miss>cap:return False
        if k==9:
            if all_inner:
                for i,j in M:
                    if i not in out or j not in out:continue
                    v,=N[i]
                    if sites[out[i]]==sites[out[j]]=={v} and S.count(v)==2:
                        if any(pair(a,b) not in M for u in out
                               for a,b in combinations(N[u]&set(C),2)):
                            return False
            return True
        i=order[k]
        for s in options[i]:
            if any(t==s and (j in N[i] or N[i]&N[j]) for j,t in out.items()):continue
            if extend(k+1,miss,out|{i:s}):return True
        return extend(k+1,miss+1,out)
    return extend(0,0,{})

def active(N,count):
    possible=[e for e in edges if e[1]-e[0] in (1,8)
              and N[e[0]]==N[e[1]] and len(N[e[0]])==1]
    assert len(possible)<=3
    for k in range(1,len(possible)+1):
        for subset in combinations(possible,k):
            for gap in sorted(J0):
                for S in combinations_with_replacement(C,3):
                    for all_inner in (True,False):
                        if k==1 and not all_inner:continue
                        count[k,all_inner]+=1
                        assert not assignment(N,set(subset),J0-{gap},S,all_inner)

def diagonal(e,f,G,need):
    if set(e)&set(f):return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def triples(G,gap):
    for E in combinations([e for e in edges if e not in G],3):
        if not all(diagonal(e,f,G,2) for e in E for f in G):continue
        if not all(diagonal(e,f,G,1) for e,f in combinations(E,2)):continue
        M=set(E)
        for i in H:
            L=sorted((sum(e)-i for e in G|M if i in e),key=lambda j:(j-i)%9)
            if any(j!=T and pair(i,j) in M for j in L[1:-1]):break
        else:
            if not any(T in e for e in G):
                hits={sum(e)-T for e in E if T in e}
                if len(hits)>=2 and hits!=set(gap):continue
            yield M

def word(*v):return ''.join(map(str,v))
def witness(G,M,J):
    n=8
    for edge in sorted(M):
        for B,Q in (edge,edge[::-1]):
            if T in edge:continue
            for s in (1,-1):
                A,P,F=(B-s)%n,(B+s)%n,(Q-s)%n
                vertices=(A,B,P,F,Q)
                if len(set(vertices))!=5:continue
                ordered=[((v-A)*s)%n for v in vertices]
                if sorted(ordered)!=ordered:continue
                hh={pair(i,j) for i,j in combinations(vertices,2)}
                if hh&G!={pair(B,F),pair(P,Q)}:continue
                if hh&M not in ({pair(B,Q)},{pair(B,Q),pair(A,F)}):continue
                if not {pair(A,B),pair(B,P),pair(F,Q)}<=J:continue
                for K,L in ((P,(P+s)%n),(F,(F-s)%n)):
                    if L in vertices or pair(K,L) not in J:continue
                    return 'single',word(*vertices),word(K,L)
    for B in C:
        for F in C:
            P,Q=(B+1)%n,(F+1)%n
            corners=(B,P,F,Q)
            S,U,E,R=(B-1)%n,(P+1)%n,(F-1)%n,(Q+1)%n
            if len(set(corners+(S,U)))!=6 or E in corners or R in corners or E==R:continue
            hh={pair(i,j) for i,j in combinations(corners,2)}
            if hh&G!={pair(B,F),pair(P,Q)} or hh&M!={pair(B,Q),pair(P,F)}:continue
            if not {pair(S,B),pair(B,P),pair(P,U)}<=J:continue
            if len({pair(E,F),pair(F,Q),pair(Q,R)}&J)<2:continue
            for k in (S,U):
                if k not in (E,R) and all(pair(k,i) not in G|M for i in corners):
                    return 'full',word(B,P,F,Q),word(k)
    return ('open',)

def show(G):return ' '.join(word(*e) for e in sorted(G))
def run(ledger=False):
    masks=Counter()
    counts=Counter()
    total=Counter()
    slots=0
    for G,N in diameter_graphs([],edges):
        masks[bool(N[T]),max(map(len,N))]+=1
        if N[T]:active(N,counts)
        flanks={tuple(sorted(v-{T})) for v in N if len(v-{T})==2}
        assert flanks<=J0
        if len(flanks)>1:continue
        c=Counter()
        for gap in sorted(flanks or J0):
            slots+=1
            for M in triples(G,gap):
                w=witness(G,M,J0-{gap})
                c[w[0]]+=1
                if ledger or w[0]=='open':print('gap',word(*gap),'marks',show(M),*w)
        print('D',show(G),'gaps',len(flanks or J0),'single',c['single'],'full',c['full'],'open',c['open'])
        total.update(c)
    print('diameters by active T and max degree',sorted(masks.items()))
    print('assignment tests by k and all_inner',sorted(counts.items()))
    print('graph-gap pairs',slots,'triples',sum(total.values()),sorted(total.items()))
if __name__=='__main__':
    import sys
    run('--ledger' in sys.argv)
