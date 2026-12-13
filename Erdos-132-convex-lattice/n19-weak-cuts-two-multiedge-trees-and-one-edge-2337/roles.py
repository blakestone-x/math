"""Independent incidence and projective-order diagnostic for 2337."""
from fractions import Fraction as Q
from collections import Counter
from itertools import combinations,product
assert __debug__
p=Q(1,8)
assert 8-p>Q(14,5)**2
U=(2-p-p*Q(14,5))/(2*(1+p))
assert U<Q(7,10) and Q(7,10)**2<Q(1,2)
print('strict cosine upper bound at p=1/8:',U)

def E(*v):return frozenset(v)
def clique(ls):return {E(*v) for v in combinations(ls,2)}
def block(id,t,step):
    lanes=[[id+'0'],[id+'1']]
    cells=[(lanes[0][0],lanes[1][0])]
    for j in range(1,t):
        lanes[step].append(id+str(1+j))
        step=1-step
        cells.append(tuple(w[-1] for w in lanes))
    return lanes,cells
def jump(j,s,t,word):
    if isinstance(word,int):
        # Both selected, one leg unit.
        return [[],[]],{E(s[word],t[1-word])}|{E(j+str(q),v[q]) for v in [s,t] for q in [0,1]}
    ls=[[j+'0'],[j+'1']]
    marked={E(s[0],j+'1'),E(s[1],j+'0'),E(j+'0',j+'1')}
    for i,b in enumerate(word,2):
        ls[b].append(j+str(i))
        marked.add(E(ls[0][-1],ls[1][-1]))
    marked.update(E(t[1-b],ls[b][-1]) for b in range(2))
    return ls,marked
def corner(cells):
    return {E(*((set(q)|set(s))-set(r))) for q,r,s in zip(cells,cells[1:],cells[2:])}

bytype=Counter()
single=Counter()
projective=Counter()
lengths=set()
for a,b in product(range(2,8),repeat=2):
    if max(a,b)<4 or a+b>9:continue
    lengths.add((max(a,b),min(a,b)))
    words=[w for k in range(10-a-b) for w in product(range(2),repeat=k)]
    options=[0,1]+words
    for gap in product(options,repeat=3):
        if all(isinstance(w,int) for w in gap[:2]):continue
        if sum(len(w) for w in gap if not isinstance(w,int))>9-a-b:continue
        for q,r in product(range(2),repeat=2):
            L,lc=block('L',a,q);R,rc=block('P',b,r)
            D={E(*v) for v in lc+rc+[('W','R')]}
            c=['W','R']
            f,fu=jump('f',lc[-1],c,gap[0])
            g,gu=jump('g',c,rc[0],gap[1])
            h,hu=jump('h',rc[-1],lc[0][::-1],gap[2])
            U=fu|gu|hu|corner(lc)|corner(rc)
            assert not D&U
            lanes=[L[t]+f[t]+[c[t]]+g[t]+R[t]+h[t] for t in [0,1]]
            cyc=lanes[0]+lanes[1]
            occ=sum(not isinstance(w,int) for w in gap[:2])
            readings=0
            for rev in [0,1]:
                if isinstance(gap[rev],int):continue
                for t in [0,1]:
                    W,X=c[t],c[1-t]
                    H=(cyc[::-1] if rev else cyc)[:]
                    H=H[H.index(W):]+H[:H.index(W)]
                    prev=g if rev else f
                    nxt=f if rev else g
                    Z,T=prev[t][0 if rev else -1],prev[1-t][0 if rev else -1]
                    units={E(W,T),E(X,Z),E(Z,T)}
                    if occ==1:
                        nxtcell=lc[-1] if rev else rc[0]
                        N,S=nxtcell[t],nxtcell[1-t]
                        if E(W,S) not in U:continue
                        s='f' if rev else 'g'
                        P,Q=s+str(t),s+str(1-t)
                        six=[W,N,T,X,S,Z]
                        assert [v for v in H if v in six]==six
                        pairs=clique(six+[P,Q])
                        assert D&pairs=={E(W,X),E(N,S)}
                        assert U&pairs==units|{E(W,S),E(P,W),E(P,N),E(Q,X),E(Q,S)}
                        assert len(pairs-D-U)==18
                    else:
                        if len(prev[1-t])!=1:continue
                        N,S=nxt[t][-1 if rev else 0],nxt[1-t][-1 if rev else 0]
                        old=rc[0] if rev else lc[-1]
                        A,B=old[t],old[1-t]
                        seven=[W,N,T,X,S,A,Z]
                        assert [v for v in H if v in seven]==seven
                        pairs=clique(seven)
                        assert D&pairs=={E(W,X)}
                        assert U&pairs==units|{E(A,T),E(N,S),E(W,S),E(X,N)}
                        assert len(pairs-D-U)==13
                        assert clique(seven+[B])&D=={E(A,B),E(W,X)}
                        # Every choice on the other path, even when both paths are long.
                        for long0,short0 in [(lc,rc),(rc,lc)]:
                            if len(long0)<max(a,b):continue
                            for short in short0:
                                four=[long0[0],long0[-1],short,c]
                                endpoints=[v for chord in four for v in chord]
                                assert len(set(endpoints))==8
                                assert D&clique(endpoints)=={E(*z) for z in four}
                                kinds={v:k for k,chord in enumerate(four+[(Z,T),(N,S)]) for v in chord}
                                ords=[kinds[v] for v in H if v in kinds]
                                assert ords[:6]==ords[6:]
                                assert ords[:2]==[3,5] and ords[5]==4
                                assert set(ords[2:5])=={0,1,2}
                                projective[tuple(ords[:6])]+=1
                    readings+=1
                    bytype[occ,rev,t]+=1
            if occ==2:
                n=sum(len(v)==1 for v in f+g)
                assert 0<n==readings
                single[n]+=1
            else:assert readings==1
print('length pairs',sorted(lengths))
print('actual incidence charts by adjacent occupied count, reversal, chain:',sorted(bytype.items()))
print('adjacent singleton histograms:',sorted(single.items()))
print('projective orders',len(projective),'incidences',sum(projective.values()))
