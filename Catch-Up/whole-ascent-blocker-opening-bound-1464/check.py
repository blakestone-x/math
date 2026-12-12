"""Independent exact finite checks of the whole-chain blocker inequalities."""
from fractions import Fraction as Q
from functools import lru_cache
from itertools import combinations
from math import ceil


def guards():
    slope=Q(9,22)
    gap=Q(5,12)-slope
    assert gap==Q(1,132)
    assert (Q(332,2000)+Q(357,4000000))/22<gap
    assert (Q(166,1000)+Q(523,2000000))/22<gap
    for N in (560000,10**6,10**9):
        print('N',N,'1451',ceil(Q(36,85)*N+6),'new',ceil(slope*N+6))
    totals=[0,0,0]
    for b in [*range(1,501),10000,100000]:
        for special in (False,True):
            cases=[(0,0)] if special else [(0,0),(1,0),(0,1),(2,3),(10,11),(b//8,b//9),(b,0),(0,b)]
            for l,g in cases:
                h=l+g
                if special:
                    x=(9*b+110+12)//13
                    K=(b+1)//2
                    F=0
                    C=3
                    assert x>=4 and 2*x>b+3
                    assert x-2-(b-1)//2>1
                    assert 26*x>=18*b+63+13*11
                    assert 6*x>=4*b+27
                    assert 22*(x+1)>=9*(x+b)+132
                else:
                    x=(9*b+144*h-50*l+97+12)//13
                    F=1+l+2*g
                    K=b//2+F
                    C=h+F+1
                    assert 22*x>=9*(x+b)+144*h-50*l+97
                    assert 2*x>b+2*F
                    assert 26*x>=18*b+100*F+10*h-23+13*(2*C+5+2*l)
                    assert 6*x>=4*b+6*F+10*l+2*C+19
                    assert x-1-b//2-h>F
                    # Missing case at the worst one-pick transfer.
                    if h>=l+1:
                        X=(9*b+166*h+191+12)//13
                        assert X>2*(l+1)
                        assert 22*(X-l-1)>=9*(X+b)+144*(h+1)+97-50
                        totals[2]+=1
                for s in range(b):
                    t=x+s
                    if t<=2*x-2*l-3:
                        j=(t-1)//2-l
                        assert j<t-j<x
                        if special:
                            assert 2*j>min(b+3,2*s+6)
                        else:
                            assert j>min(K,s+2*F)
                        totals[0]+=1
                        continue
                    A=t-2*x+2*l+5
                    B=min(x-1,t-2*K-2*l-5)
                    assert A>=3 and B>=max(2*A,A+b-s)
                    assert (t-B-1)//2-l-1>K and t-A<=2*x-2*l-5
                    if B<x-1:
                        p=B+1
                        R=(b-int(special))//2+C-p
                        assert t-p<=2*x-3-2*R
                    totals[1]+=1
    print('critical arithmetic [pair, triple, missing]',totals)


def subsets(items,max_size):
    return [frozenset(c) for r in range(max_size+1) for c in combinations(items,r)]


def chains(special,maxb):
    # Work at x=2b+10: a candidate prefix of total <w-t cannot touch x
    # or a larger label. Enumerate ALL tied minimum-total subsets, not
    # just singleton choices. High labels/holes are offsets from x.
    stats=[0]*8
    for b in range(1,maxb+1):
        H=frozenset(range(1,b+1))
        choices=[None]+[[] for _ in range(b)]
        def enumerate_costs(i,total,pick):
            for d in range(i,b-total+1):
                Y=pick|{d}
                choices[total+d].append(Y)
                enumerate_costs(d+1,total+d,Y)
        enumerate_costs(1,0,frozenset())
        for hi in ([{1}] if special else subsets(H,3)):
            for lo in ([{1}] if special else subsets(H,2)):
                F=1+len(lo)+2*len(hi)
                K=(b+1)//2 if special else b//2+F
                assert 2*b+10>K
                def walk(t,high,deleted,rows):
                    q=len(rows)
                    stats[0]+=1
                    if special:
                        assert 48*q<23*b-17
                    else:
                        assert 48*q<23*b+58*F-24
                    assert 2*q<=b
                    V=0
                    for M in range(1,min(2*b+9,2*b if special else b+2*F)+1):
                        V+=M not in deleted
                        assert 12*q+M<6*b+(-2 if special else 18*F-12)+12*V
                        stats[1]+=1
                    if q:
                        u,w,D,Y=rows[-1]
                        stats[2]+=len(Y)>1
                        stats[3]+=any(C==D for _,_,C,_ in rows[:-1])
                        stats[4]=max(stats[4],len(Y))
                        assert D<=K
                        for d in Y:
                            stats[5]+=1
                            assert 6*q+d<=3*b+(-1 if special else 3*F)
                            blocked={v-d for _,v,c,_ in rows[:-1] if c>d}
                            stats[6]+=bool(blocked)
                            stats[7]+=len(Y)>1 and bool(blocked)
                            U={a for a,_,_,_ in rows}
                            assert not (blocked&U)
                            assert len(blocked)>=q-d+int(special)
                            assert blocked<=hi|{v for _,v,_,_ in rows}
                            assert all(v<=b-d for v in blocked|U)
                            assert all(v>=d-1 if special else v>d-2*F for v in blocked)
                    for w in high:
                        for D in range(1,w-t):
                            u=w-D
                            if u not in high:continue
                            valid=[Y for Y in choices[D] if not Y&deleted]
                            if not valid:continue
                            for Y in valid:
                                walk(u,{v for v in high if v>u and v!=w},deleted|Y,rows+[(u,w,D,Y)])
                            break
                walk(0,H-hi,lo,[])
    print('opening' if special else 'punctured','through b='+str(maxb),stats)
    if not special:
        assert stats[2]>0 and stats[3]>0
    return stats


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
    counts=[[0,0,0] for _ in range(4)]
    for N in range(1,18):
        full=(1<<N)-1
        for r in range(1,N+1):
            if 22*r>=9*N+97:
                v=value(full,r)
                assert v>=0
                counts[0][v+1]+=1
            if 22*r>=9*N+132:
                mask=full^(1<<(r-1))
                for j,v in enumerate((value(mask,r),value(mask^1,r-1)),1):
                    assert v>=0
                    counts[j][v+1]+=1
            for hole in range(1,N+1):
                if hole!=r and 22*r>=9*N+144-50*int(hole<r)+97:
                    v=value(full^(1<<(hole-1)),r)
                    assert v>=0
                    counts[3][v+1]+=1
    print('minimax through N=17 [intact, after r, after 1 and r, one hole] [loss,draw,win]',counts)


if __name__=='__main__':
    guards()
    print('chain stats: nodes, depletion tests, nonsingletons, repeated cost, max picks, individual counters, positive blocker sets, last in nonsingletons')
    chains(False,9)
    chains(True,20)
    games()
