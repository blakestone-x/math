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

def run(s,n):
    G=graph(s)
    J={pair(i,(i+1)%n) for i in range(n) if n==8 or i!=4}
    total=shared=0
    print('diameters',s)
    for M in candidates(G,set(range(n))):
        if list(cells(G,M)):continue
        w=next(witnesses(n,G,M,J),None)
        assert w
        print(' '.join(str(i)+str(j) for i,j in sorted(M)),':',w)
        shared+=len(set.union(*map(set,M)))==3
        total+=1
    print('covered',total,'shared',shared,'disjoint',total-shared)
    return total

assert run('04 05 16 27 38',9)==24
for s,r in [('04 15 26 37',40),('04 15 26 37 38',24),('04 15 26 37 48',24)]:
    assert run(s,8)==r
