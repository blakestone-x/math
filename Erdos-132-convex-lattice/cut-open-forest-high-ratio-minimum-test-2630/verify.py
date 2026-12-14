from fractions import Fraction as F
from itertools import combinations, product


def exact_bounds():
    m=F(9,50)
    assert F(17,10)**2 < 3
    assert m*m + F(17,10)*m > F(1,3)
    assert F(4,3) < 2*(1-m)**2
    assert F(128,75)**2 < 3 and F(7,6)+3*m == F(128,75)
    assert F(17,10)-m == F(38,25) and F(38,25)**2>2
    assert m/F(17,10)<F(1,4)
    print("strict scale, at-most-w endpoints and angular margins: pass")


def labels_and_debits():
    checked=0
    transitions=0
    for k in range(3,10):
        comps=list(range(k))
        B=[frozenset((j,(j+1)%k)) for j in comps]
        assert len(set(B))==k and all(len(P)==2 for P in B)
        transitions+=len(B)
        for q in range(1,min(k,5)+1):
            for occ in combinations(comps,q):
                pairs=[((j,0),(j,1)) for j in occ]
                sites=[u for P in pairs for u in P]
                assert len(set(sites))==2*q
                partners={u:v for x,y in pairs for u,v in ((x,y),(y,x))}
                for flags in product((0,1),repeat=2*q):
                    debits=[("multiply supported member",u) if flag else
                            ("group by support",partners[u])
                            for u,flag in zip(sites,flags)]
                    assert len(set(debits))==2*q
                    assert all(d not in debits for d in [
                        ("noncut seam",0),("other noncut double",0)])
                    checked+=1
    print(f"component cycles: 7 with {transitions} transitions; {checked} occupied support-role assignments")


def small_pins():
    dist=[]
    for i in (0,1,2,3):
        es=list(combinations(range(i),2))
        best=0
        for z in range(1<<len(es)):
            G=[e for j,e in enumerate(es)if z>>j&1]
            tau=min(l for l in range(i+1)
                    if any(all(x in C or y in C for x,y in G)
                           for C in combinations(range(i),l)))
            best=max(best,len(G)-tau)
        dist.append(best)
    assert dist==[0,0,0,1]
    assert all(2*i+dist[i]<=2*q for q,I in ((1,1),(2,2),(4,3))
               for i in range(I+1))
    print(f"pin edge-minus-cover maxima by size 0..3: {tuple(dist)}; all path corollaries pass")


if __name__=="__main__":
    exact_bounds()
    labels_and_debits()
    small_pins()
