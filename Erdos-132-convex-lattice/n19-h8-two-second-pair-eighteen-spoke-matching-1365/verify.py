"""Matching case at 18 spokes and exactly two hull marks. Python 3."""
from itertools import combinations

V = range(8)
pairs = set(combinations(V, 2))
G = {(0, 4), (1, 5), (2, 6), (3, 7)}

def pair(a,b):
    return tuple(sorted((a,b)))

def word(vs):
    return ''.join(map(str,vs))

def diagonal(e,f,need):
    if set(e)&set(f): return True
    a,b,c,d = sorted(e+f)
    diag = {(a,c),(b,d)}
    return e in diag or len(diag&G)>=need

def candidates():
    for edges in combinations(sorted(pairs-G),2):
        M = set(edges)
        if not all(diagonal(e,f,2) for e in M for f in G):continue
        if not diagonal(*edges,1):continue
        yield M

def wing(n,M,J,singles):
    for edge in sorted(M):
        for B,Q in (edge,edge[::-1]):
            if B>=n or Q>=n:continue
            for s in (1,-1):
                A,P,F = (B-s)%n,(B+s)%n,(Q-s)%n
                vertices = (A,B,P,F,Q)
                if len(set(vertices))!=5:continue
                ordered = [((v-A)*s)%n for v in vertices]
                if sorted(ordered)!=ordered:continue
                hh = {pair(i,j) for i,j in combinations(vertices,2)}
                if hh&G!={pair(B,F),pair(P,Q)} or hh&M!={pair(B,Q)}:continue
                if not {pair(A,B),pair(B,P),pair(F,Q)}<=J:continue
                T = (P+s)%n
                if T in vertices:continue
                if pair(P,T) in J or P in singles:
                    yield 'wing '+word(vertices)+' '+word((P,T))

def joint(n,M,J,singles):
    for B,F in combinations(range(n),2):
        P,Q = (B+1)%n,(F+1)%n
        corners = (B,P,F,Q)
        S,C,E,T = (B-1)%n,(P+1)%n,(F-1)%n,(Q+1)%n
        if len(set(corners))!=4 or not set(corners).isdisjoint((S,C,E,T)):continue
        core = {pair(i,j) for i,j in combinations(corners,2)}
        if core&G!={pair(B,F),pair(P,Q)} or core&M!={pair(B,Q),pair(P,F)}:continue
        if not {pair(B,P),pair(F,Q)}<=J:continue
        flanks = [(B,S),(P,C),(F,E),(Q,T)]
        if len({pair(*e) for e in flanks})!=4:continue
        if any(pair(i,j) not in J and i not in singles for i,j in flanks):continue
        for a,b,u,v in ((P,F,C,E),(B,Q,S,T)):
            if u==v or not {pair(a,u),pair(b,v)}<=J:continue
            if any(pair(i,j) in G|M for i in (u,v) for j in corners):continue
            # Neither selected center may support another flank.
            if any(j in (u,v) and i not in (a,b) for i,j in flanks):continue
            yield 'joint '+word(corners)+' '+word((u,v))

def test(n,M,J,singles):
    return next(wing(n,M,J,singles),None) or next(joint(n,M,J,singles),None)

rows = list(candidates())
assert len(rows)==28
assert {frozenset(M) for M in rows}=={frozenset(M) for M in combinations([pair(i,(i+3)%8) for i in V],2)}

for n,omit in [(8,-1),(8,7),(7,-1)]:
    J = {pair(i,(i+1)%n) for i in range(n) if i!=omit}
    print('centers',n,'omit',omit)
    counts = dict(wing=0,joint=0,corner=0,residual=0)
    for M in rows:
        label = ' '.join(map(word,sorted(M)))
        reason = test(n,M,J,set())
        if not reason and n==7 and all(3 in x for x in M):
            reason = 'corner 3'
        if not reason:
            reason = 'residual'
            for i in range(n):
                extension = test(n,M,J,{i})
                if extension:
                    reason += ' no-single '+str(i)+' via '+extension
        print(label,reason)
        counts[reason.split()[0]] += 1
    print(counts)
    assert tuple(counts.values())=={(8,-1):(24,4,0,0),(8,7):(22,1,0,5),(7,-1):(19,2,1,6)}[n,omit]

