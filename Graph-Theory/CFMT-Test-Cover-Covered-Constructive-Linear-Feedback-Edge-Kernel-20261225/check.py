import random,itertools
rng=random.Random(122525)
def subsets(xs):
    xs=list(xs)
    return [set(xs[i] for i in range(len(xs)) if mask>>i&1) for mask in range(1<<len(xs))]
def compatible(rows,h):
    rows=list(map(frozenset,rows))
    return len(set(rows))==len(rows) and (not h or all(rows))
def rows(I,T,E,B,A,ext,H,X):
    return [{t for t in X if (i,t) in E|H}|A.get(i,set()) for i in I]+[a|(d&X) for a,d in ext]
def compress(A,ext):
    marked={frozenset()}|set(map(frozenset,A.values()))
    groups={a:{} for a in marked}
    for a,d in ext:
        a,d=frozenset(a),frozenset(d)
        m=groups.setdefault(a,{})
        m[d]=min(2,m.get(d,0)+1)
    keep={}; seen=set()
    for a,m in groups.items():
        v=frozenset(m.items())
        if a in marked or v not in seen: keep[a]=m; seen.add(v) if a not in marked else None
    labels={a: ({('anon',j)} if a else set()) for j,a in enumerate(keep)}
    return {i:labels[frozenset(a)] for i,a in A.items()},[(labels[a],set(d)) for a,m in keep.items() for d,n in m.items() for _ in range(n)]
comp=cap=transfer=0
for _ in range(1200):
    I=list(range(rng.randrange(5))); T=list(range(10,10+rng.randrange(5)))
    E={(i,t) for i in I for t in T if rng.random()<.4}
    B=set(rng.sample(I+T,rng.randrange(min(2,len(I+T))+1)))
    S=B&set(T); J=B&set(I)
    H={(i,t) for i in J for t in S if rng.random()<.4}
    R=rng.choice(subsets(S)); L=list(range(100,104))
    A={i:rng.choice(subsets(L)) for i in J}
    ext=[(rng.choice(subsets(L)),rng.choice(subsets(S))) for j in range(rng.randrange(8))]
    A2,ext2=compress(A,ext)
    for h in [0,1]:
        base=[len(X) for X in subsets(T) if compatible(rows([i for i in I if i not in J],T,E,B,{},[],set(),X),h)]
        full=[]
        for X in subsets(T):
            if not R<=X: continue
            a=compatible(rows(I,T,E,B,A,ext,H,X),h)
            b=compatible(rows(I,T,E,B,A2,ext2,H,X),h)
            assert a==b
            comp+=1
            if a: full.append(len(X))
        if full:
            b=len(B)
            assert base and min(base)<=min(full)<=min(base)+3*b+2**b+b*(b-1)//2
            cap+=1
    # Transfer to larger piece; choose new boundary across old and rest
    IR=list(range(20,20+rng.randrange(4))); TR=list(range(30,30+rng.randrange(4)))
    EJ={(i,t) for i in list(J)+IR for t in list(S)+TR if rng.random()<.4}
    II=I+IR; TT=T+TR; BB=set(rng.sample(list(B)+IR+TR,rng.randrange(min(2,len(B)+len(IR)+len(TR))+1)))
    SS=BB&set(TT); JJ=BB&set(II)
    HH={(i,t) for i in JJ for t in SS if rng.random()<.4}
    AA={i:rng.choice(subsets(L)) for i in JJ}
    extNew=[(rng.choice(subsets(L)),rng.choice(subsets(SS))) for j in range(rng.randrange(6))]
    U=rng.choice(subsets(TR)); EK=EJ|HH
    AOld={i: {t for t in U if (i,t) in EK}|AA.get(i,set()) for i in J}
    extOld=[(a|(d&U),d&S) for a,d in extNew]+[({t for t in U if (i,t) in EK}|AA.get(i,set()),{t for t in S if (i,t) in EK}) for i in IR]
    HOld={(i,t) for i,t in EK if i in J and t in S}
    for X in subsets(T):
        a=rows(II,TT,E|EJ,BB,AA,extNew,HH,X|U)
        b=rows(I,T,E,B,AOld,extOld,HOld,X)
        from collections import Counter
        assert Counter(map(frozenset,a))==Counter(map(frozenset,b))
        transfer+=1
print('PASS compression',comp,'finite range',cap,'transfer',transfer)
