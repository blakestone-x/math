from itertools import combinations_with_replacement, product
from collections import defaultdict
from fractions import Fraction as Q

def canon(a,b):
    return tuple(sorted((a,b)))

def word(lengths, flips):
    # One lifted half-list, followed by the first cell with exchanged endpoints.
    blocks=[]
    rows=([],[])
    D=set();U=set();ordinary=defaultdict(set)
    for j,(m,f) in enumerate(zip(lengths,flips)):
        C=[]
        for i in range(m-1):
            a,b=(j,i),(j,i+1)
            D.add(canon(a,b))
            x,y=(b,a)if (i+f)%2 else (a,b)
            C.append((x,y))
            for row,p in zip(rows,(x,y)):
                if not row or row[-1]!=p:row.append(p)
        for i in range(m-3):U.add(canon((j,i),(j,i+3)))
        blocks.append(C)
    for j,C in enumerate(blocks):
        W,R=C[-1]
        N,S=(blocks[j+1][0] if j+1<len(blocks) else blocks[0][0][::-1])
        for a,b in ((W,S),(R,N)):U.add(canon(a,b))
        for a,b in ((W,N),(R,S)):ordinary[a].add(b);ordinary[b].add(a)
    active=rows[0]+rows[1]
    n=len(active)
    assert n==len(set(active))==sum(lengths)
    Nbr={p:(active[(i-1)%n],active[(i+1)%n]) for i,p in enumerate(active)}
    A={p:active[i+1:]+active[:i] for i,p in enumerate(active)}
    DM={p:{b for b in active if canon(p,b)in D}for p in active}
    edges={p:{b for b in active if canon(p,b)in U}for p in active}
    block={};flanks={}
    for W in active:
        I=[i for i,p in enumerate(A[W])if p in DM[W] or p in edges[W]]
        if I!=list(range(I[0],I[-1]+1)):
            raise AssertionError(("nonconsecutive high block",lengths,flips,W,A[W],I))
        block[W]=(A[W][I[0]],A[W][I[-1]])
        flanks[W]={A[W][j]for j in (I[0]-1,I[-1]+1)if 0<=j<n-1}
        assert ordinary[W]<=set(Nbr[W])
    t=0;moves=0;exclude=0;short=0;records=defaultdict(set)
    for W in active:
        j,i=W
        for X,Y in zip(block[W],Nbr[W][::-1]):
            if canon(W,X)not in U:continue
            assert Y in Nbr[W]
            if X==Y or canon(X,Y)in U or canon(X,Y)in D:continue
            if any(canon(Y,P)not in U|D for P in DM[W]):continue
            # If X is earliest high, its active contact is across the
            # other slot at W. It must independently flank at X and Y.
            if Y not in flanks[X] or X not in flanks[Y]:
                exclude+=1;continue
            owner,target=W,Y
            if lengths[j]>=4 and i in (0,lengths[j]-1) and X[0]==j:
                # Internal switch at a terminal leaf: move its mate to owner.
                owner=next(iter(DM[W]));target=X
                assert X[1]==i+(3 if i==0 else -3)
                assert Y[0]!=j and canon(Y,owner)in U and target in Nbr[owner]
                moves+=1
            records[owner].add(target)
            t+=1
    for W,F in records.items():
        j,i=W;m=lengths[j]
        if m==2:continue
        assert len(F)==1 and len(ordinary[W])==1,(lengths,flips,W,F,ordinary[W])
        assert m!=3 or i!=1
        target=next(iter(F))
        assert target!=next(iter(ordinary[W])) and target in Nbr[W]
    return t,moves,exclude,len(records)

def inventory():
    total=[0,0,0,0]; configs=0
    for k in range(5,8):
        for extra in range(3):
            for shape in combinations_with_replacement(range(1,k),extra):
                lengths=[2]+[3]*(k-1)
                for j in shape:lengths[j]+=1
                for f in product((0,1),repeat=k):
                    u=word(lengths,f)
                    total=[a+b for a,b in zip(total,u)]
                    configs+=1
    return configs,total

result=inventory()
assert result==(5408,[113664,15872,0,86976])
print("Exact local mark/slot regressions:", result)
assert Q(13,12)**2<2*Q(119,144)
assert Q(119,144)>Q(81,100)
assert 2*Q(5,12)>Q(3,10) and Q(17,10)**2<3
for k in range(5,50):
    for excess in range(3):
        for e in range(3-excess):
            a3=k-1-excess
            assert e-a3+2<=5-k<=0
print("Strict scale and exact support-budget inequalities checked.")
