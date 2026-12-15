"""Alternate full-depth matrices, literal short cutoffs and local trace checks."""
from itertools import permutations
from verify import joint, PENALTY, H, CAPS, threshold

def reverse_score(q,n,D,m=27):
    """Keep a real bit for skipping the prefix. Fold the digits right to left."""
    d = q-1 if q>1 else 9
    banned = set(range(q,8))
    letters = sorted(set(range(1,10))-banned, reverse=True)
    flag = {x:2<<i for i,x in enumerate(letters)}
    # Bit 1 makes a position score zero until it is retired.
    N = 2<<len(letters)
    edges = [(s,t) for s in range(N) for t in range(N) if s|t==s]
    mid = {(s,t):[i for i in range(t,s+1) if (s|i)==s and (i&t)==t]
           for s,t in edges}
    # State u before a block can decrease to v at either outer edge.
    def compose(first,last):
        out = {}
        for (s,t),choices in mid.items():
            best = first[s,t]+last[t,t]
            for i in choices:
                z = first[s,i]+last[i,t]
                if z>best:
                    best = z
            out[s,t] = best
        return out

    # For a prefix hit on letter r, fold that selector into the skip bit.
    maps = {r:[((s^f)|1 if s&f else s) for s in range(N)]
            for r,f in flag.items()}
    rows = {p:{(s,t): (0 if t&1 else D-n) for s,t in edges}
            for p in [0]+letters}
    # Counts by predecessor type for the all-negative branches.
    ways = [(1,1)]*N
    for _ in range(m):
        dead = {(s,t): 0 if s&1 else -n*ways[s][1] for s,t in edges}
        def part(a):
            return dead if a in banned else rows[a]
        # Only digit d itself depends on the preceding digit.
        def fold(chars):
            out = part(chars[-1])
            for a in chars[-2::-1]:
                out = compose(part(a),out)
            return out
        left = fold(list(range(d)))
        right = fold(list(range(d+1,10))) if d<9 else None
        branch = rows[d]
        updated = {}
        for p in [0]+letters:
            child = branch
            if p:
                v = maps[p]
                child = {(s,t):branch[v[s],v[t]] for s,t in edges}
            merged = compose(left,child)
            updated[p] = compose(merged,right) if d<9 else merged
        rows = updated
        # A continuation may start after a selector that bars d, or not.
        new = []
        for s,(f,g) in enumerate(ways):
            k = len(banned)+(s>>1).bit_count()
            v = k*g+(10-k)*f
            new.append((v,v-(g if s&flag[d] else f)))
        ways = new
    initial = N-1 if q>1 else (N-1)^flag[9]
    return rows[9][initial,0]


def literal(q,n,D,m):
    """Read every leaf in decreasing order, using all nine actual selectors."""
    d = str(q-1 if q>1 else 9)
    omit = set(map(str,range(q,8)))
    dp = [0]*512
    ans = 0
    for x in range(10**m-1,-1,-1):
        s = "99"+str(x).zfill(m)
        v = -n if omit.intersection(s) else D-n
        hit = sum(1<<(i-1) for i in range(1,10) if str(i)+d in s)
        dp = [a if t&hit else a+v for t,a in enumerate(dp)]
        # Subset maxima. Towards smaller numbers selectors may be added.
        for j in range(9):
            b = 1<<j
            for i in range(b,512,2*b):
                for k in range(i,i+b):
                    if dp[k]<dp[k-b]:
                        dp[k] = dp[k-b]
        ans = max(ans,dp[-1])
    return ans


def local():
    B = 8*10**29
    W = B-100
    words = {str(i) for i in range(1,100) if i%10}
    def labels(x):
        return {w for w in words if w in str(x)}
    common = {"7","9","79","99"}
    for t in range(10):
        extra = set() if t in (0,9) else {str(t),"9"+str(t)}
        assert labels(B-10+t)==common|extra
    for r in range(9):
        v = W+10*r
        diff = labels(v+9)-labels(v)
        assert diff==(set() if r in (0,7) else {f"{r}9"})
        for t in (1,2,3):
            extra = {str(t),f"{r}{t}"} & words
            assert (labels(v+t)-labels(v)) <= extra
        if r in (5,6,8):
            assert (labels(v+9)-common-{f"{r}9"})=={str(r),f"9{r}"}
    assert all(threshold(b)[0]>999*CAPS[1]+63000 for b in (3,4))
    # Order of the ten values under the trace, ignoring intervening outputs.
    orders = set()
    for a,b,c in permutations([5,6,8]):
        order = (4,0,7,1,a,2,b,3,c,9)
        assert sorted(order)==list(range(10))
        assert all(t==min(order[i:]) for i,t in enumerate(order)
                   if t in (0,1,2,3,9))
        orders.add(order)
    print("Row labels checked for 9 rows. Candidate orders",len(orders))


if __name__=="__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    count = total = 0
    for q,(n,D) in enumerate(PENALTY,1):
        for j in (1,2,3):
            # Substantial negative penalties even at a short length.
            a,b = (1,3) if j<3 else (2,5)
            assert literal(q,a,b,j)==joint(q,a,b,j)==reverse_score(q,a,b,j)
            count += 1
        score = reverse_score(q,n,D)
        total += (n*H+score)//D
        assert total == CAPS[q-1]
        print("reverse q score cap",q,score,total)
    print("all-nine-selector literal comparisons",count)
    local()
