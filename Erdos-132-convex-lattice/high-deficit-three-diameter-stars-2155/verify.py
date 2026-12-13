"""Exhaust the endpoint masks in theorem.md and filters.md.
Pure integer incidence; Python >=3.8, assertions enabled. No coordinates.
"""
from itertools import combinations, product
from collections import Counter

if not __debug__:
    raise RuntimeError("Run without optimization")

# In block order. Letters in opposite blocks are diameter neighbors.
templates = {
    "F": ("PQ","A","B","U","a","b"),
    "H": ("PQ","RS","B","U","V","b"),
    "K": ("PQ","V","B","U","RS","b"),
}
no_cut = {"F": 13, "F-": 18, "H": 16, "K": 14}

def edge(x,y):
    assert x != y
    return frozenset((x,y))

def masks(loss):
    # J or j: junction in first or second gap of a vacant jump.
    # Suffix L or R: lost first- or second-gap-origin leg. X: lost junction.
    # Occupied: all, skip (one simultaneous step), or a single missing
    # contact L,R on first gap or l,r on second (first or last cut).
    for occ in product((0,1),repeat=3):
        choices=[("all","skip","L","R","l","r") if o
                 else ("J","j","X","JL","JR","jL","jR") for o in occ]
        for tags in product(*choices):
            if sum(t not in ("J","j","all") for t in tags)!=loss:
                continue
            for sizes in product(*[(1,2) if o else (0,) for o in occ*2]):
                if any(tags[i] in ("all","skip") and sizes[i]+sizes[i+3]==2
                       for i in range(3)):
                    continue
                if any(tags[i]=="skip" and min(sizes[i],sizes[i+3])==1
                       for i in range(3)):
                    continue
                yield tags,sizes

def check(case,tags,sizes):
    W=templates[case[0]]
    A=list("".join(W))
    D={edge(x,y) for i in range(3) for x in W[i] for y in W[i+3]}
    C=[[str(i)+"f",str(i)+"l"][:s] for i,s in enumerate(sizes)]
    q=sum(bool(c) for c in C[:3])
    H=sum((list(w)+c for w,c in zip(W,C)),[])
    n=len(H)
    def step(x,k):
        return H[(H.index(x)+k)%n]
    def mates(x):
        return [y for y in A if x!=y and edge(x,y) in D]
    high=D.copy()    # all D or unit polygon pairs except cut-cut
    internal=set()
    out_cut=set()
    special=[]
    missing=[]
    for i in range(6):
        t=tags[i%3]
        x,y=W[i][-1],W[(i+1)%6][0]
        u,v=W[(i+3)%6][-1],W[(i+4)%6][0]
        internal.update(edge(a,b) for a in [x]+C[i]+[y]
                        for b in [u]+C[(i+3)%6]+[v])
        if not C[i]:
            if t.endswith("L" if i<3 else "R"):
                missing.append((x,v))
            else:
                high.add(edge(x,v))
            if t.startswith("J" if i<3 else "j"):
                special.append((x,y))
        else:
            for w,z,side,omit in [(u,C[i][0],-1,"L" if i<3 else "l"),
                                  (v,C[i][-1],1,"R" if i<3 else "r")]:
                if t==omit:
                    missing.append((w,z))
                else:
                    high.add(edge(w,z))
                    out_cut.add(edge(z,step(w,side)))
    assert len(missing)<=1

    # Polygon flanks, excluding all internal pairs. At a cut vertex only
    # a contact extending its row/column to the active boundary can lead out.
    flank={}
    for x in H:
        if x in A:
            flank[x]={step(z,k) for z in H if z!=x and edge(x,z) in high
                      for k in (-1,1) if step(z,k)!=x and edge(x,step(z,k)) not in high}
        else:
            flank[x]={y for y in H if x!=y and edge(x,y) in out_cut}
    out=[(x,y) for x,y in combinations(H,2) if edge(x,y) not in internal
         and x in flank[y] and y in flank[x]]
    # Overestimate: erase every cut in the opposite gap when testing a
    # unit list against a cut target, even if its distance may be <1.
    cut_possible={edge(x,y) for i in range(3) for x in C[i] for y in C[i+3]}

    # Opposite-end tilt test from the strict polygon order.
    def allowed(x,y):
        before=lambda z:(H.index(z)-H.index(x))%n
        return len({before(z)<before(y) for z in H
                    if z!=x and z!=y and edge(y,z) in high})<=1
    eligible=[x for x in A if all(allowed(x,y) for y in mates(x))]
    if case=="F":
        assert eligible==["U"]

    for counts in product(range(3),repeat=len(eligible)):
        # Two representatives stand for any two or more singles:
        # the first and last in increasing angular order.
        supports={u+v:[u,v] for u,v in special}
        supports.update({w+str(i):[w] for w,m in zip(eligible,counts) for i in range(m)})
        E=list(supports)
        visible=high | cut_possible | {edge(z,w) for z in E for w in supports[z]}
        def big(x,y):
            return x!=y and edge(x,y) in visible

        # All unit lists viewed from the active centers, from their next
        # polygon ray toward their previous polygon ray.
        lists={}
        for w in A:
            p,r=step(w,-1),step(w,1)
            def arm(k):
                a=[x for x in H if x!=w and edge(w,x) in high-D
                   and step(x,-k) in mates(w)]
                assert len(a)<=1
                return a
            lists[w]=(arm(-1)+[z for z in E if supports[z]==[p,w]]
                      +[z for z in E if supports[z]==[w]]
                      +[z for z in E if supports[z]==[w,r]]+arm(1))
            assert sorted(lists[w])==sorted(x for x in H+E if big(x,w)
                                             and edge(x,w) not in D)
        def endpoint(x,y):
            for w,L in lists.items():
                if x not in L: continue
                R=[z for z in L if not big(z,y)]
                if not R or x not in (R[0],R[-1]): return False
                if y==step(w,1) and x!=R[-1]: return False
                if y==step(w,-1) and x!=R[0]: return False
            return True
        def both(x,y):
            return endpoint(x,y) and endpoint(y,x)
        poly=[p for p in out+missing if both(*p)]
        mixed=[(x,y) for x in E for y in
               (step(supports[x][0],-1),step(supports[x][-1],1)) if both(x,y)]
        ee=[p for p in combinations(E,2) if both(*p)]
        pool=poly+mixed+ee
        assert len(pool)==len({edge(*p) for p in pool})
        assert not any(big(*p) for p in pool)

        # Each E pin has at most two d-neighbors within E.
        cap=len(poly)+len(mixed)+sum(min(2,sum(x in p for p in ee)) for x in E)//2
        if not q:
            assert cap<=no_cut[case]
            yield q,cap,0
            continue

        # Required bound for pairs not already paid by c-q, before
        # adding the unsupported point. Case F saves the stated reserve.
        reserve=0
        if case=="F":
            reserve=3 if tags==("j","all","J") else 2
        target=len(A)+len(E)+q-reserve

        def middle(z,l,r):
            if z not in A and z not in E: return False  # cut witness
            if z in A and any(big(z,y) for y in H+E if y not in A):
                return False  # inactive witness
            for w in A:
                if not big(w,z): continue
                if edge(w,z) in D:
                    if not (big(w,l) and big(w,r)): return False
                elif not any(frozenset((w,y)) in D for y in (l,r)):
                    return False
            return True

        def passes(pairs):
            for x in H+E:
                T=[u if x==v else v for u,v in pairs if x in (u,v)]
                if len(T)<=2: continue
                if not any(all(middle(z,l,r) for z in T if z not in (l,r))
                           for l,r in combinations(T,2)):
                    return False
            return True

        tested=0
        if cap>target:
            for chosen in combinations(pool,target+1):
                tested+=1
                assert not passes(chosen),(case,tags,sizes,counts,chosen)
        yield q,None,tested

for case in no_cut:
    rows=Counter()
    tested=0
    maximum=0
    for tags,sizes in masks(int(case=="F-")):
        for q,cap,k in check(case,tags,sizes):
            rows[q]+=1
            tested+=k
            if q==0: maximum=max(maximum,cap)
    print(case,"masks per q:",[rows[i] for i in range(4)],
          "no-cut cap:",maximum,"oversized subsets rejected:",tested)
