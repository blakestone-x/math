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
    for edges in combinations(sorted(pairs-G),2):
        M=set(edges)
        if not all(diagonal(e,f,G,2) for e in M for f in G):continue
        if not diagonal(*edges,G,1):continue
        # Only nonsterile neighbors are forbidden in intermediate positions.
        for i in V:
            L=sorted((sum(e)-i for e in G|M if i in e),key=lambda j:(j-i)%9)
            if any(j in C and pair(i,j) in M for j in L[1:-1]):break
        else:
            if not any(8 in e for e in G) and all(8 in e for e in M):continue
            yield M

def cells(G,M):
    for e,f in combinations(sorted(G),2):
        if set(e)&set(f):continue
        a,b,c,d=sorted(e+f)
        if {(a,b),(c,d)}==M or {pair(a,d),(b,c)}==M:
            yield e,f

def join(C,G,J,B,P,F,Q):
    # Ordered B,P,F,Q after rotations; both apex choices and both senses.
    n=len(C)
    assert (B+1)%n==P and (F+1)%n==Q
    corners=[B,P,F,Q]
    outer=[(B-1)%n,(P+1)%n,(F-1)%n,(Q+1)%n]
    assert len(set(corners+outer))==8
    used={pair(B,P),pair(F,Q)}|{pair(i,j) for i,j in zip(corners,outer)}
    assert used<=J and len(used)==6
    for u in outer:
        assert all(pair(u,v) not in G for v in corners)
    return 'joint'

def analyze(G,C,J):
    by={}
    count=0
    for M in candidates(G,C):
        count+=1
        full=list(cells(G,M))
        if not full:continue
        assert len(full)==1
        if len(C)==9 and ((0,4) in full[0] or (0,5) in full[0]):
            # After at most one reflection about 0.
            flip=lambda i:i if (0,4) in full[0] else (-i)%9
            B,P,F,Q,A,U=map(flip,[0,8,4,3,5,2])
            assert {pair(B,F),pair(B,A),pair(P,Q)}<=G
            assert {pair(B,Q),pair(P,F)}==M
            assert {pair(B,P),pair(F,Q),pair(Q,U)}<=J
            assert len({B,P,F,Q,A,U})==6
            typ='wing'
        else:
            n=len(C)
            which=[]
            for B in range(n):
                for F in range(B+1,n):
                    P,Q=(B+1)%n,(F+1)%n
                    if {pair(B,F),pair(P,Q)}==set(full[0]) and {pair(B,Q),pair(P,F)}==M:
                        which.append(join(C,G,J,B,P,F,Q))
            if not which:
                assert len(C)==8
                flip=lambda i:i if (3,8) in G else (7-i)%9
                B,P,F,Q,A,L=map(flip,[3,4,8,0,7,5])
                assert {pair(B,F),pair(B,A),pair(P,Q)}<=G
                assert {pair(B,Q),pair(P,F)}==M
                assert {pair(B,P),pair(A,Q),pair(P,L)}<=J
                assert len({B,P,F,Q,A,L})==6 and F==8
                typ='sterile'
            else:
                assert which==['joint']
                typ=which[0]
        by[' '.join(str(i)+str(j) for i,j in sorted(M))]=typ
    print('c',len(C),'D',' '.join(str(i)+str(j) for i,j in sorted(G)),
          'eligible',count,'full',len(by),'remaining',count-len(by))
    for M,test in by.items():print(' ',M,test)

analyze(graph('04 05 16 27 38'),set(V),{pair(i,(i+1)%9) for i in V if i!=4})
for add in ('','38','48'):
    analyze(graph('04 15 26 37 '+add),set(range(8)),{pair(i,(i+1)%8) for i in range(8)})
