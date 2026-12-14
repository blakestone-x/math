from itertools import combinations, product


def arm_roles():
    # Each jump's cyclic order is (leaf,A,pivot,B) up to edge-label swaps.
    edges = ("leaf", "pivot"), ("A", "B")
    roles = tuple((j,x) for j in range(2) for x in ("leaf","pivot","A","B"))
    rows=set()
    boards=0
    triples=0
    for g0,g1,i in product(range(1,5),range(1,5),range(1,5)):
        g=g0+g1
        k=6-g-i
        if not 0<=k<=3: continue
        rows.add((g,i,k))
        for ka in range(k+1):
            kb=k-ka
            for hole_tuple in combinations(roles,ka):
                H=set(hole_tuple)
                boards+=1
                paired=sum(all((j,v) in H for v in x) for j in range(2) for x in edges)
                unmatched=sum(all((j,v) in H for v in ("leaf","pivot")) for j in range(2))
                assert unmatched<=paired
                cross=0
                for j,gj in enumerate((g0,g1)):
                    local={x for jj,x in H if jj==j}
                    has_opposite=("leaf" in local and "B" in local) or (
                                  "pivot" in local and "A" in local)
                    cross += bool(has_opposite and (gj>1 or len(local)>=3))
                assert cross<=1
                # A path pivot and the joint separate-edge payment are
                # distinct. At <=3 arm holes, an AB tie always has an
                # intact opposing arm at one of the endpoints.
                maybe_ab = any((j,"A") in H for j in range(2)) and \
                           any((j,"B") in H for j in range(2))
                if maybe_ab:
                    assert any((j,v) not in H for j in range(2) for v in ("A","B"))
                if i==1: pin_over=0
                elif g==2:
                    pin_over=int(i==2 and ka==2 and paired>0)
                elif g==3:
                    # One charged step refunds both sides, enough for i<=3.
                    assert ka<=1 and i<=3
                    pin_over=0
                else:
                    assert i<=2
                    pin_over=1
                b=4-g+unmatched-paired+cross+pin_over
                assert b<=3
                if b==3:
                    triples+=1
                    assert kb==0 and g==2
                    if i==2:
                        assert ka==2 and unmatched==1
                    else:
                        assert i==1 and ka==3 and unmatched==1 and cross==1
    assert rows=={(5,1,0),(4,1,1),(4,2,0),(3,1,2),(3,2,1),(3,3,0),
                  (2,4,0),(2,3,1),(2,2,2),(2,1,3)}
    print(f"retained incidence: {len(rows)} base rows, {boards} arm boards, {triples} +3 upper boards; all +3 have no switch hole")


def threshold_refund():
    checked=0
    for r,s in product(range(2,8),repeat=2):
        for a,b in product(range(1,r),range(1,s)):
            # Between the pin endpoints in the chosen cyclic direction:
            # G_after and L_before. The past/future cells cross.
            def side(k,j): return j>a if k=="G" else j<=b
            assert side("G",a)!=side("L",b)
            assert side("G",a+1)!=side("L",b+1)
            # Unlike the cut cells, the two turn flanks do not cross.
            assert side("G",a)==side("L",b+1)
            assert side("G",a+1)==side("L",b)
            assert side("G",a)!=side("G",a+1)
            checked+=1
    print(f"simultaneous thresholds: {checked} memberships; both flank cells stay on opposite open sides")


def window(t,slack,holes):
    return any(h not in slack and h+1 not in slack
               and not holes.intersection((h-2,h-1,h))
               for h in range(3,t-2))


def windows():
    tested=0
    for t in range(10,26):
        for d in range(3):
            for slack in combinations(range(3,t-1),d):
                assert window(t,set(slack),set())
                tested+=1
    bigger=0
    for t in range(17,24):
        for h in range(3,t-1):
            for k in range(4):
                for holes in combinations(range(1,t-2),k):
                    assert window(t,{h},set(holes))
                    bigger+=1
    assert 17-5>2+3*3 and 10-5>2*2
    print(f"saturated window checks: {tested} all-mark, {bigger} with up to three holes; monotone losses 2+9")


def high_pins():
    ends=[]
    for i in range(5):
        uv=list(combinations(range(i),2)); cap=0
        for z in range(1<<len(uv)):
            es=[e for n,e in enumerate(uv) if z>>n&1]
            if i==4 and len(es)==6: continue  # no four planar equidistant sites
            tau=min(r for r in range(i+1)
                    if any(all(a in C or b in C for a,b in es)
                           for C in combinations(range(i),r)))
            cap=max(cap,len(es)-tau)
        ends.append(cap)
    assert ends==[0,0,0,1,3]
    print(f"high pin edge-minus-cover maxima at sizes 0..4: {tuple(ends)}")


if __name__=="__main__":
    arm_roles()
    threshold_refund()
    windows()
    high_pins()
