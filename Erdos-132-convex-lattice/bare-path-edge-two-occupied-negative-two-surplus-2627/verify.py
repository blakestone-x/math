from fractions import Fraction as F
from itertools import combinations, product


def scale():
    q = F(9, 50)
    assert F(17, 10)**2 < 3 < F(7, 4)**2
    assert q*q + F(17, 10)*q > F(1, 3)
    assert F(7, 4)+q < 2
    assert F(4, 3) < 2*(1-q)**2
    assert F(17, 10)-q == F(38, 25) and F(38, 25)**2 > 2
    assert F(7, 6)+3*q == F(128, 75) and F(128, 75)**2 < 3
    assert q/F(17, 10) < F(1, 4)
    print("strict rational scale guards: pass")


def pins():
    excess=[]
    n=0
    for i in range(1,4):
        es=list(combinations(range(i),2))
        best=0
        for mask in range(1<<len(es)):
            G=[es[j] for j in range(len(es)) if mask>>j&1]
            cover=min(k for k in range(i+1)
                      if any(all(a in S or b in S for a,b in G)
                             for S in combinations(range(i),k)))
            best=max(best,len(G)-cover)
            n+=1
        excess.append(best)
    assert excess==[0,0,1] and n==11
    assert all(2*i+excess[i-1]<=7 for i in range(1,4))
    print(f"pin graphs: {n}; edge-minus-cover maxima {tuple(excess)}")


def roles():
    projected=set()
    allocations=0
    boards=0
    arc_separation=0
    # The two jump presentations may reverse the A/B labels.
    for e0,e1 in product((0,1),repeat=2):
        E1,E2=("A","B") if e0==0 else ("B","A")
        F1,F2=("A","B") if e1==0 else ("B","A")
        # Cyclic actual support order W,N,R,S; path at W,R.
        shore_order={0:("leaf",E1,"pivot",E2), 1:("leaf",F1,"pivot",F2)}
        arms=[(jump,v) for jump in range(2) for v in shore_order[jump]]
        arm_pair={a:(a[0],shore_order[a[0]][(shore_order[a[0]].index(a[1])+2)%4])
                  for a in arms}
        for i,g1,g2,ka,kb in product(range(1,4),range(1,4),range(1,4),range(3),range(3)):
            g=g1+g2
            if i+g+ka+kb!=5: continue
            if g==2 and i>=2: assert ka<=1
            ii=0 if g==2 else i*(i-1)//2
            assert 3-g+ii<=1
            projected.add((i,g,ka+kb))
            allocations+=1
            for holes in combinations(arms,ka):
                missing=set(holes)
                boards+=1
                path_debits=[]
                unmatched=0
                for j in range(2):
                    if (j,"pivot") in missing:
                        if (j,"leaf") in missing:
                            unmatched+=1
                        else:
                            path_debits.append(("column",j,"pivot"))
                assert len(path_debits)==len(set(path_debits))
                same_end_savings=sum(set((a,arm_pair[a])) == missing for a in missing)//2
                assert unmatched<=same_end_savings
                edge_tie_allowed=any(v=="A" for _,v in missing) and any(v=="B" for _,v in missing)
                AB_debit = ("AB","combined")
                if edge_tie_allowed:
                    assert any((j,"B") not in missing for j in range(2))
                    assert AB_debit not in path_debits
                if ka==2:
                    assert i==1 and g==2
                    (j,U),(k,V)=holes
                    if j==k and ((U in ("A","B")) != (V in ("A","B"))):
                        # Different ends: on opposite shores the two intact
                        # support arcs sit between the missing labels in
                        # one cyclic direction. Same-shore roles need no such test.
                        cyc=shore_order[j]
                        iu,iv=cyc.index(U),cyc.index(V)
                        if iu//2 != iv//2:
                            remaining={0,1,2,3}-{iu,iv}
                            inside={(iu+r)%4 for r in range(1,(iv-iu)%4)}
                            assert inside <= remaining
                            assert sorted((len(inside),len(remaining-inside)))==[0,2]
                            assert all((j,cyc[x]) not in missing for x in remaining)
                            arc_separation+=1
                # Each cut blocker is a missing arm allowance; its matched
                # opposite support is a different active center.
                blockers=[("unused arm d allowance",a) for a in missing]
                assert len(set(blockers))==len(missing)
                assert all(arm_pair[a]!=a for a in missing)
                retained_overrun=3-g+ii+unmatched-same_end_savings
                assert retained_overrun<=1
    assert projected=={(1,2,2),(1,3,1),(1,4,0),(2,2,1),(2,3,0),(3,2,0)}
    print(f"exact incidence profiles {len(projected)}, signed allocations {allocations}, marked arm boards {boards}")
    print(f"opposite-shore cross-component boards checked {arc_separation}")


if __name__ == "__main__":
    scale()
    pins()
    roles()
