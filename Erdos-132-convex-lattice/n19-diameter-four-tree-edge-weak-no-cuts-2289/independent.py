from itertools import combinations,product

E=lambda x,y: tuple(sorted((x,y)))
trials=0
for a,b,c in product(range(1,14),repeat=3):
    n=a+b+c+4
    if not 8<=n<=19: continue
    B=a+c+2
    path=[(0,B)]
    for dx,dy in [(1,0)]*a+[(0,1)]*b+[(1,0)]*c+[(1,1)]:
        x,y=path[-1]
        path.append((x+dx,y+dy))
    D={E(x,y) for x,y in path}
    assert len(D)==n-2 and max(y for x,y in D)==n-1
    possible=set()
    for u,v in combinations(range(n),2):
        if (u,v) in D: continue
        for x,y in D:
            if len({u,v,x,y})<4: continue
            i,j,k,l=sorted((u,v,x,y))
            diag={(i,k),(j,l)}
            if (u,v) not in diag and not diag<=D: break
        else:
            possible.add((u,v))
    A,C,F,X,P,Q,Y=0,a,a+c,a+c+1,B,B+b,B+b+1
    gaps={E(F,X),E(Q,Y),E(X,P),E(Y,A)}
    legs={E(F,Y),E(Q,X),E(A,X),E(P,Y)}
    assert len(possible)==6 and legs<=possible and not gaps&(D|possible)
    assert E(A,C) not in possible and E(C,F) not in possible and E(P,Q) not in possible
    assert len(possible-legs)==2
    if n>=10: assert 6+19-n+4<20
    trials+=1

# Recompute all valid three-contact readings without using the theorem's table.
O=('1','5','X','2','4','Y')
S=lambda u,v: frozenset((u,v))
diam={S('1','2'),S('4','5'),S('X','Y')}
gaps={S('5','X'),S('4','Y'),S('X','2'),S('Y','1')}
legs={S('5','Y'),S('4','X'),S('1','X'),S('2','Y')}
uses={}
for o in (O,O[::-1]):
    for i in range(6):
        B,P,K,F,Q,C=o[i:]+o[:i]
        if {S(B,F),S(P,Q),S(K,C)}!=diam: continue
        found=frozenset((S(B,P),S(F,Q),S(P,K)))
        if not found<=gaps: continue
        out={S(B,Q),S(P,F)}
        assert len(out)==2 and out<=legs
        uses[found]=out
assert len(uses)==4
assert all(frozenset(t) in uses for t in combinations(gaps,3))
print(f'Actual fan-run expansions: {trials}; independent cyclic contact triples: {len(uses)}')
