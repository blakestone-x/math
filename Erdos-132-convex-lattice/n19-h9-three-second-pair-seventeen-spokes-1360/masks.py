"""H=0,...,8 in hull order. Edge words ab denote unordered pairs."""
from itertools import combinations

V=range(9)
pairs=set(combinations(V,2))
def graph(s):
    return {tuple(map(int,e)) for e in s.split()}
def pair(a,b):
    return tuple(sorted((a,b)))
def diagonal(e,f,G,need):
    if set(e)&set(f): return True
    a,b,c,d=sorted(e+f)
    diag={(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def candidates(G,C):
    for edges in combinations(sorted(pairs-G),3):
        M=set(edges)
        if not all(diagonal(e,f,G,2) for e in M for f in G):continue
        if any(not diagonal(e,f,G,1) for e,f in combinations(edges,2)):continue
        # Only nonsterile neighbors are forbidden in intermediate positions.
        for i in V:
            L=sorted((sum(e)-i for e in G|M if i in e),key=lambda j:(j-i)%9)
            if any(j in C and pair(i,j) in M for j in L[1:-1]):break
        else:
            if not any(8 in e for e in G) and sum(8 in e for e in M)>=2:continue
            yield M

def witnesses(n,G,M,J):
    for edge in sorted(M):
        for B,Q in (edge,edge[::-1]):
            if B>=n or Q>=n:continue
            for s in (1,-1):
                A,P,F=(B-s)%n,(B+s)%n,(Q-s)%n
                vertices=(A,B,P,F,Q)
                if len(set(vertices))!=5:continue
                ordered=[((v-A)*s)%n for v in vertices]
                if sorted(ordered)!=ordered:continue
                hh={pair(i,j) for i,j in combinations(vertices,2)}
                if hh&G!={pair(B,F),pair(P,Q)} or hh&M!={pair(B,Q)}:continue
                known={pair(A,B),pair(B,P),pair(F,Q)}
                if not known<=J:continue
                T=(P+s)%n
                if T in vertices or pair(P,T) not in J:continue
                yield ''.join(map(str,vertices))+' '+str(P)+str(T)

def full(n,G,M,J):
    for B,F in combinations(range(n),2):
        P,Q=(B+1)%n,(F+1)%n
        corners=(B,P,F,Q)
        S,C,E,T=(B-1)%n,(P+1)%n,(F-1)%n,(Q+1)%n
        if len(set(corners+(S,C,E,T)))!=8:continue
        core={pair(i,j) for i,j in combinations(corners,2)}
        if core&G!={pair(B,F),pair(P,Q)} or core&M!={pair(B,Q),pair(P,F)}:continue
        if not {pair(B,P),pair(F,Q),pair(S,B),pair(P,C),pair(E,F),pair(Q,T)}<=J:continue
        for u,v in ((C,E),(S,T)):
            if any(pair(i,j) in G|M for i in (u,v) for j in corners):continue
            yield ''.join(map(str,corners))+' '+str(u)+str(v)

def run(s,n,expected):
    G=graph(s)
    J={pair(i,(i+1)%n) for i in range(n) if n==8 or i!=4}
    wing=joint=0
    print('D:',s)
    for M in candidates(G,set(range(n))):
        w=next(witnesses(n,G,M,J),None)
        if w:
            wing+=1
            kind='wing'
        else:
            w=next(full(n,G,M,J),None)
            assert w
            joint+=1
            kind='joint'
        print(' '.join(str(a)+str(b) for a,b in sorted(M)),kind,w)
    print('eligible',wing+joint,'wing',wing,'joint',joint)
    assert (wing,joint)==expected

run('04 05 16 27 38',9,(54,2))
run('04 15 26 37',8,(104,8))
for extra in ('38','48'):
    run('04 15 26 37 '+extra,8,(53,3))
