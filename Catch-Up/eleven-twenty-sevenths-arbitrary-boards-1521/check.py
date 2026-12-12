"""Exact finite checks of two-family witness packing on arbitrary boards."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations


def guards():
    for new, old in ((11,9),(113,94),(173,144),(116,97),(200,166),(229,191)):
        assert Q(new,27) < Q(old,22)
    # threshold, reciprocal slack factor, all-turn scale, lower sqrt bound,
    # response scale, lower sqrt(response scale/2) bound.
    for alpha, L, n, a, m, d in [
        (Q(5,12),4,1300000,1140,640000,565),
        (Q(9,22),22,40000000,6300,20000000,3160)]:
        assert 27*alpha-11 == Q(1,L)
        assert a*a <= n and 2*d*d <= m
        for H,G,B in [(Q(2,a)+Q(1,n),Q(8,n),n),
                      (Q(1,d)+Q(2,m),Q(8,m),m)]:
            assert alpha-H > Q(1,3)
            assert L*(140*H+60*G+Q(229,B)) < 1
    pair = triple = transfer = 0
    for b in [*range(501),10000,100000]:
        for l,g in [(0,0),(1,0),(0,min(b,1)),(2,min(b,3)),(10,min(b,11)),
                    (b//8,b//9),(b,0),(0,b)]:
            h = l+g
            F, C = 1+l+2*g, 2+2*l+3*g
            K = b//2+F
            x = (11*b+113*l+173*g+116+15)//16
            assert 27*x >= 11*(x+b)+173*h-60*l+116
            assert 2*x > b+6*F+4*l+4
            assert 3*x >= 2*b+2*F+6*l+15
            assert 6*x >= 4*b+6*F+10*l+2*C+19
            assert x-1-b//2-h > F
            assert 16*x >= 11*b+60*F+5*h-16+8*(2*C+2*l+5)
            for G in (1,h+1):
                # Treat x as missing: h+1 original holes, h+2 after taking v.
                X = (11*b+140*(h+1)+229+60*G+15)//16
                assert X > 2*(h+1)
                assert 27*(X-h-1) >= 11*(X+b)+113*(h+2)+60*G+116
                transfer += 1
            for s in range(b):
                t = x+s
                if t <= 2*x-2*l-3:
                    j = (t-1)//2-l
                    assert min(K,s+2*F) < j < t-j < x
                    pair += 1
                else:
                    A, B = t-2*x+2*l+5, min(x-1,t-2*K-2*l-5)
                    assert A >= 3 and B >= max(2*A,A+b-s)
                    assert (t-B-1)//2-l-1 > K and t-A <= 2*x-2*l-5
                    if B < x-1:
                        p = B+1
                        R = b//2+C-p
                        assert t-p <= 2*x-3-2*R
                    triple += 1
    print('terminal pair, triple, missing transfer:',pair,triple,transfer)


def subsets(items,max_size):
    return [frozenset(c) for r in range(max_size+1) for c in combinations(items,r)]


def chains(maxb):
    # x=2b+10, high labels and holes are offsets from x.
    stats = [0]*10
    for b in range(1,maxb+1):
        H = frozenset(range(1,b+1))
        choices = [[] for _ in range(b+1)]
        def enumerate_costs(i,total,pick):
            for d in range(i,b-total+1):
                Y = pick | {d}
                choices[total+d].append(Y)
                enumerate_costs(d+1,total+d,Y)
        enumerate_costs(1,0,frozenset())
        for hi in subsets(H,3):
            for lo in subsets(H,2):
                l,g = len(lo),len(hi)
                F = 1+l+2*g
                K = b//2+F
                assert 2*b+10 > K
                def walk(t,high,deleted,rows):
                    q = len(rows)
                    stats[0] += 1
                    assert 45*q <= 11*b+21*K+31*F-24
                    V = 0
                    for M in range(1,min(2*b+9,b+2*F)+1):
                        V += M not in deleted
                        assert 21*q+3*M <= 11*b+24*V+31*F-24
                        stats[1] += 1
                    if q:
                        u,w,D,Y = rows[-1]
                        stats[2] += len(Y)>1
                        stats[3] += any(C==D for _,_,C,_ in rows[:-1])
                        U = {a for a,_,_,_ in rows}
                        W = {v:i for i,(_,v,_,_) in enumerate(rows)}
                        P = {d:i for i,(_,_,_,S) in enumerate(rows) for d in S}
                        multi = {d for d,i in P.items() if len(rows[i][3])>1}
                        assert len(multi) <= g and len(W.keys()|U)==2*q
                        # j=q: any candidate earlier j is itself a visited node.
                        for d in Y:
                            assert 6*q+d <= 3*b+3*F
                            blocks = {v-d for _,v,c,_ in rows[:-1] if c>d}
                            assert blocks <= hi | W.keys() and len(blocks)>=q-d
                            big = {v for _,v,c,_ in rows[:-1] if c>d and v<=b-d}
                            assert 3*len(big) >= 6*q-2*b-2*d-F
                            low = set()
                            for e in range(1,d):
                                if e+d not in deleted:
                                    continue
                                if {e,d+e}&lo:
                                    stats[4] += 1
                                    continue
                                if {e,d+e}&multi:
                                    stats[5] += 1
                                    continue
                                i = P[d+e]
                                assert i < q-1
                                z = rows[i][1]-d
                                if z in hi:
                                    stats[6] += 1
                                    continue
                                a = W[z]
                                f = P[e]
                                assert f < a < i and rows[f][2]==e
                                assert rows[f][1] < z <= b-d
                                low.add(rows[f][1])
                                stats[7] += 1
                            assert len(U|big|low) == q+len(big)+len(low)
                            assert max(U|big|low) <= b-d
                            stats[8] += bool(big and low)
                            stats[9] += bool(blocks & low)
                    for w in high:
                        for D in range(1,w-t):
                            u = w-D
                            if u not in high:
                                continue
                            valid = [Y for Y in choices[D] if not Y&deleted]
                            if not valid:
                                continue
                            for Y in valid:
                                walk(u,{v for v in high if v>u and v!=w},
                                     deleted|Y,rows+[(u,w,D,Y)])
                            break
                walk(0,H-hi,lo,[])
    print('chains through b =',maxb)
    print('nodes, depletion tests, nonsingletons, repeated total:',*stats[:4])
    print('e exceptions (low hole, multi, high hole), retained e, both families, overlaps:',*stats[4:])


@lru_cache(None)
def value(mask,x):
    if not mask:return -int(x>0)
    best=-1
    bits=mask
    while bits:
        bit=bits&-bits
        bits-=bit
        p=bit.bit_length()
        child=value(mask^bit,abs(x-p))
        best=max(best,child if p<x else -child)
        if best==1:break
    return best


def games():
    counts = [[0]*3 for _ in range(2)]
    for N in range(1,18):
        full = (1<<N)-1
        for holes in subsets(range(1,N+1),2):
            h = len(holes)
            mask = full ^ sum(1<<(v-1) for v in holes)
            for x in range(1,N+1):
                l = sum(v<x for v in holes)
                G = sum(v>x-h for v in holes)
                for j,guard in enumerate((
                    x not in holes and 27*x>=11*N+173*h-60*l+116,
                    x not in holes and 27*x>=11*N+140*h+60*G+229)):
                    if guard:
                        v = value(mask,x)
                        assert v>=0
                        counts[j][v+1] += 1
    print('minimax through N=17 [available, unrestricted present] [loss,draw,win]',counts)


def missing():
    cases = nontrivial = 0
    for N in range(1,71):
        for holes in subsets(range(1,N+1),3):
            h = len(holes)
            for x in holes:
                G = sum(v>x-h for v in holes)
                if 27*x < 11*N+140*h+60*G+229:
                    continue
                v = next(v for v in range(1,h+1) if v not in holes and x-v not in holes)
                assert 0 < v < x-v
                g = sum(w>x-v for w in holes|{v})
                assert g<=G and 27*(x-v)>=11*N+113*(h+1)+60*g+116
                cases += 1
                nontrivial += v>1
    print('actual missing transfers through N=70 (up to three holes), v>1:',cases,nontrivial)


if __name__=='__main__':
    guards()
    chains(9)
    games()
    missing()
