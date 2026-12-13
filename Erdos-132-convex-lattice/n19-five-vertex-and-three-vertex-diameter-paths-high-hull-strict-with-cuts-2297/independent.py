"""Independent exact diagnostics for the P5 + P3 strict cut proof.

Rederive local bans by six-letter subsets, allow both actual endpoint
arm subsets when c=2, assign every optional matched active directly,
then recover the actual path-step distances by breadth-first search.
"""
from collections import Counter
from fractions import Fraction as Q
from itertools import combinations, product, permutations

if not __debug__:
    raise RuntimeError("assertions required")

V = tuple("01234567")


def pair(x, y):
    return "".join(sorted([x, y]))


def substrings(t, r):
    return [t[i:i+r] for i in range(len(t)+1-r)]


D = {pair(*xy) for p in ("04152","637") for xy in substrings(p,2)}
N = {x: {y for y in V if pair(x,y) in D} for x in V}
G = [pair(V[i-1], V[i%8]) for i in range(1,9)]
jumps = [("23","56"), ("34","07")]
legs = [{"26","35"}, {"03","47"}]
slots = {"05","24"} | legs[0] | legs[1]
piv = {a+b:next(iter(N[a]&N[b])) for a,b in G if N[a]&N[b]}


def subsets(S):
    t = list(sorted(S))
    for v in range(1<<len(t)):
        yield {x for j,x in enumerate(t) if (v>>j)&1}


def readings():
    rules = set()
    used = {"701345", "107543", "456013", "123456", "321654", "543216"}
    seen = set()
    for raw in combinations(V,6):
        for circum in (raw, raw[::-1]):
            for q in range(6):
                a,b,k,f,g,r = circum[q:]+circum[:q]
                if {pair(a,f),pair(b,g),pair(k,r)} <= D:
                    need = {pair(a,b),pair(f,g),pair(b,k)}
                    loss = {pair(a,g),pair(b,f)} & slots
                    name = a+b+k+f+g+r
                    if name in used and need <= set(G) and loss:
                        seen.add(name)
                        rules.add((tuple(sorted(need)),tuple(sorted(loss))))
    assert seen == used and len(rules)==6
    for need, loss in sorted(rules):
        print("junctions", *need, "ban", *loss)
    return rules


def shapes(rules):
    for case in ((0,), (1,), (0,1)):
        r=len(case)
        forbidden = {x for j in case for x in jumps[j]}
        legal = slots - {x for j in case for x in legs[j]}
        for selected in subsets(set(G)-forbidden):
            s=len(selected & set(piv))
            o=len(selected)-s
            eps=0 if "67" in selected and s>1 else 1
            for i in range(4):
                b=11-i
                for c in range(2*r,b-s-o+1):
                    for k in range(1,b+1):
                        for q in range(s,min(8,b-c-o)+1):
                            if eps+q+b-k+3*i+(i==3)<20:
                                continue
                            # Independently choose actual arm slots for the sole
                            # cut when c=2. For c>2 only the count matters.
                            for M in subsets(legal):
                                spare = len(M)+4*r+(c-r)+b-c+s+o-20
                                if spare<0:
                                    continue
                                configurations = subsets(range(4)) if c==2 else range(4*r+1)
                                for arms in configurations:
                                    f=4-len(arms) if c==2 else 4*r-arms
                                    if f>spare:
                                        continue
                                    if c<=3:
                                        possible=[selected]
                                        if c==2:
                                            for j,slot in enumerate(jumps[case[0]]):
                                                if {2*j,2*j+1}<=arms:
                                                    possible.append(selected|{slot})
                                        if any(set(req)<=T and M & set(ban)
                                               for T in possible for req,ban in rules):
                                            continue
                                    assert f==spare==0 and M==legal
                                    assert (r,c) in ((1,2),(1,3),(2,4))
                                    assert q==b-c-o
                                    yield case,i,c,k,selected


def arrangements(case,i,c,k,selected):
    # Each record: active contacts as a string, matched letter or "",
    # cut tag or "". Record tokens by their positions on the active arcs.
    fixed = [(x,piv.get(x,""),"") for x in selected]
    used = {m for _,m,_ in fixed}
    available = sorted(set(V)-used)
    for choices in product(*(sorted(N[z])+[""] for z in available)):
        single = [(v,z,"") for v,z in zip(choices,available) if v]
        if len(single)+len(fixed)+c!=11-i:
            continue
        for split in (jumps[case[0]] if c==3 else ("",)):
            actual = single.copy()
            actual += fixed
            for jump in case:
                for side,x in enumerate(jumps[jump]):
                    label=str(2*jump+side)
                    for support in (x if x==split else [x]):
                        actual.append((support,"",label))
            places = []
            for z,gap in zip(V,G):
                R = [t for t in actual if t[0]==z]
                places.append(list(permutations(R)))
                extra = [t for t in actual if t[0]==gap]
                if extra:
                    assert len(extra)==1
                    places.append([extra])
            for pieces in product(*places):
                row = [record for s in pieces for record in s]
                assert len(row)==11-i
                yield row


def diagnostic(row,k,count,defects):
    count["words"]+=1
    b=len(row)
    matched={v:j for j,(_,v,_) in enumerate(row) if v}
    cutpairs={(x,y) for x,y in combinations(range(b),2)
              if row[x][2] and row[y][2] and (int(row[x][2])^int(row[y][2]))==1}
    constraints={(matched[z],y) for y,(contacts,_,_) in enumerate(row)
                 for z in contacts if z in matched}
    for intact in combinations(range(b),b-k):
        count["forests"]+=1
        adj=[set() for _ in row]
        for x in intact:
            y=(x+1)%b
            adj[x].add(y)
            adj[y].add(x)
        dist=[]
        for root in range(b):
            reached={root:0}
            queue=[root]
            for a in queue:
                for s in adj[a]:
                    if s not in reached:
                        reached[s]=reached[a]+1
                        queue.append(s)
            dist.append(reached)
        if any(dist[x].get(y,b) < 6 for x,y in cutpairs):
            continue
        count["cut separated"]+=1
        if any(dist[x].get(y,b) < 5 for x,y in constraints):
            continue
        count["support separated"]+=1
        hits=[]
        for path in ("0415","4152"):
            if not set(path)<=matched.keys():
                continue
            x,y,u,v=map(matched.get,path)
            if (u in adj[x] and v in adj[y] and
                all(path[1] in row[t][0] for t in (x,u)) and
                all(path[2] in row[t][0] for t in (y,v))):
                hits.append(path)
        defects[tuple(hits)]+=1
        if not hits:
            count["survived"]+=1


def exact():
    assert (Q(4,3)-Q(".18"))**2<Q(4,3)<Q("1.16")**2
    margin = 2*Q("2.16")**2*Q(".18")
    assert margin==Q(104976,62500) and margin**2<3
    # The signed-vector identity is quadratic coordinate by coordinate.
    # Evaluations on e_i and e_i+e_j determine all coefficients.
    for x in range(4):
        for y in range(x,4):
            P,U,Z,R=[int(i==x or i==y) for i in range(4)]
            assert (P-U)**2+(Z-R)**2-(U-Z)**2-(P-R)**2==2*(P-Z)*(R-U)
    # Clear 2D^2. Both sides are quadratic in D^2 and m^2.
    for d2,m2 in product(range(3),repeat=2):
        assert (d2+1-m2)**2-4*d2+m2==(d2-1-m2)**2-3*m2


def geometry():
    def separated(x, y, z, w, order):
        if len({x,y,z,w})!=4:
            return True
        i,j=sorted([order.index(x),order.index(y)])
        arc=set(order[i+1:j])
        return (z in arc)!=(w in arc)

    anchored=[]
    for suffix in permutations(V[1:]):
        word=("0",)+suffix
        if all(separated(x,y,s,t,word) for (x,y),(s,t) in combinations(D,2)):
            anchored.append(word)
    assert len(anchored)==8
    allowed = set()
    for a,b in combinations(V,2):
        if a+b in D:
            continue
        for x,y in D:
            if not separated(a,b,x,y,V):
                t=sorted([a,b,x,y])
                if pair(t[0],t[2]) not in D or pair(t[1],t[3]) not in D:
                    break
        else:
            allowed.add(a+b)
    assert allowed==slots
    augmented = [token for x,y in zip(V,G) for token in (x,y)]
    jump_set = set()
    for g,h in combinations(G,2):
        if not all(separated(g,h,x,y,augmented) for x,y in D):
            continue
        j = jumps.index((g,h))
        jump_set.add(j)
        assert {x+y for x,y in slots if not separated(g,h,x,y,augmented)}==legs[j]
        for side,other in ((g,h),(h,g)):
            arm = {z for z in V if all(separated(side,z,x,y,augmented) for x,y in D)}
            assert arm==set(other)
    assert jump_set=={0,1}
    print("anchored orders",len(anchored),"marks",len(allowed),"jumps",len(jump_set))

geometry()
exact()
rules=readings()
profiles=Counter()
count=Counter()
defects=Counter()
for case,i,c,k,S in shapes(rules):
    profiles[i,c,k]+=1
    for row in arrangements(case,i,c,k,S):
        diagnostic(row,k,count,defects)
print("masks (i,c,k):",sorted(profiles.items()))
print("traces:",sorted(count.items()))
print("actual double hinges:",sorted(defects.items()))
assert sum(profiles.values())==17
assert [count[key] for key in ("words","forests","cut separated","support separated","survived")]==[553,5375,528,19,0]
