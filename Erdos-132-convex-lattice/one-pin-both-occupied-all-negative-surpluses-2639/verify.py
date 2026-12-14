from itertools import combinations, product


def crossed(a,b,c,d):
    def between(x):
        return min(a,b)<x<max(a,b)
    return between(c) != between(d)


def slots_and_arms():
    arms=[(j,u) for j in range(2) for u in ("leaf","pivot","A","B")]
    boards=0
    for mask in range(1<<len(arms)):
        H={a for j,a in enumerate(arms) if mask>>j&1}
        inward={j for j in range(2) if (j,"pivot") in H and (j,"leaf") not in H}
        refunds={j for j in range(2) if {(j,"pivot"),(j,"leaf")} <= H}
        assert not inward.intersection(refunds)
        # One cross type per jump: pairings (W,S) and (N,R)
        # are disjoint, noncrossing in the cyclic order W,N,R,S.
        assert not crossed(0,3,1,2)
        for flips in product((0,1), repeat=2):
            choices=[]
            for j,flip in enumerate(flips):
                a,b=("B","A") if flip else ("A","B")
                choices.append([0]+[1 for path,other in (("leaf",b),("pivot",a))
                                    if {(j,path),(j,other)}<=H])
            for c0,c1 in product(*choices):
                assert c0+c1<=2 and 2*(c0+c1)<=len(H)
        ab_dir={v for j,v in H if v in ("A","B")}
        if ab_dir=={"A","B"}:
            intact=[a for a in arms if a[1] in ("A","B") and a not in H]
            if not intact:
                # The alternate three-target witness at the B-single
                # uses B, since both B-side arms are unmarked.
                assert (0,"B") in H and (1,"B") in H
        boards+=1
    slots=0
    for eA,eB,x,y in product(range(1,5),range(1,5),range(3),range(5)):
        if 2*x+y>4 or y>2*(eA+eB):continue
        deficit=2+eA+eB-x-y
        if eA>=2 and eB>=2:assert deficit>=2
        if deficit==0:assert (eA,eB,x,y)==(1,1,0,4)
        slots+=1
    print(f"arm boards {boards}; separate-edge slot cases {slots}; only (1,1,0,4) can saturate with tied singles")


def window():
    rows=direct=first=0
    for h in range(1,129):
        t=5*h+2
        for g in range(2,h+3):
            k=h+2-g
            for kb in range(k+1):
                ka=k-kb
                for u in range(1+min(2,ka//2)):
                    B=k-1+u
                    assert h+1>=B
                    if h==1:
                        assert u==0 and B<=0
                        first+=1
                    if B<=0:
                        direct+=1
                    else:
                        assert 2*(B-1)+3*kb<=5*k-2*ka-4<=5*h-4<t-5
                    rows+=1
    print(f"window margins on {rows} arithmetic rows; {direct} direct rows, all {first} h=1 rows direct; t-5 > 5h-4")


def fixture():
    n=41
    path=set(range(27))
    other={33,34}
    cut={28,31,36,39}
    outer=path|other|cut
    def sep(i,j):return min((i-j)%n,(j-i)%n)
    D={frozenset((i,j))for i,j in combinations(outer,2)if sep(i,j)==1}
    N={frozenset((i,j))for i,j in combinations(outer,2)if sep(i,j)==3}
    assert D=={frozenset((j,j+1))for j in range(26)}|{frozenset(other)}
    switches={frozenset((j,j+3))for j in range(24)}
    cuts={frozenset((28,31)),frozenset((36,39))}
    arms=set(map(frozenset,((28,25),(31,34),(36,33),(39,1))))
    assert N==switches|cuts|arms and len(N)==30
    assert (20*1)%41==20 and (20*3)%41==19
    assert len({(20*j)%41 for j in range(41)})==41
    seams=set(range(2,7))
    assert all({j-1,j+1}<=path for j in seams|{10})
    assert 10 not in seams and len(seams)==5
    nsites=len(outer)+len(seams)+1
    nunit=len(N)+2*len(seams)
    surplus=nunit-nsites
    h=len(seams)-surplus
    assert (nsites,nunit,surplus,h,len(path))==(39,40,1,4,27)
    assert len(path)>=5*h+2
    print("regular-41-gon fixture: t=27, n=39, units=40, lambda=1, h=4; exact modular marks")


if __name__=="__main__":
    slots_and_arms()
    window()
    fixture()
