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

def arms(G,C,J,M):
    Q,=set.intersection(*map(set,M))
    for P in sorted(C):
        if pair(P,Q) not in G:continue
        for e in sorted(M):
            B=sum(e)-Q
            U=sum(next(iter(M-{e})))-Q
            if not {pair(P,B),pair(P,U)}<=J:continue
            for F in sorted(C):
                if pair(B,F) not in G or pair(Q,F) not in J:continue
                labels=(B,P,U,F,Q)
                if len(set(labels))!=5:continue
                if {e for e in G if set(e)<=set(labels)}!={pair(P,Q),pair(B,F)}:continue
                def ordered(w):
                    s=[(i-w[0])%9 for i in w]
                    return sorted(s)==s
                if ordered(labels) or ordered(labels[::-1]):yield labels

def analyze(s,n):
    G=graph(s)
    C=set(range(n))
    J={pair(i,(i+1)%n) for i in C if n==8 or i!=4}
    initial=disjoint=removed=0
    residual=[]
    for M in candidates(G,C):
        if list(cells(G,M)):continue
        initial+=1
        if len(set.union(*map(set,M)))==4:
            disjoint+=1
            continue
        w=list(arms(G,C,J,M))
        name=' '.join(str(i)+str(j) for i,j in sorted(M))
        if {row[0] for row in w}==set.symmetric_difference(*map(set,M)):
            removed+=1
            print(name,':',' '.join(''.join(map(str,row)) for row in w))
        else:residual.append(name)
    print('D',s,'initial',initial,'disjoint',disjoint,'excluded',removed,'remain',initial-removed)
    print('other shared:',', '.join(residual))
    assert initial-removed==len(residual)+disjoint

analyze('04 05 16 27 38',9)
for s in ('04 15 26 37','04 15 26 37 38','04 15 26 37 48'):
    analyze(s,8)
