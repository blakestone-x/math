"""Independent actual-word ranks and a finite check of the final hundred."""
from itertools import combinations
from verify import A, X, B, L, free, lists


def rank(top, words):
    """Count valid strings of length 30 below top, allowing leading zeros."""
    allow = {u: [v for v in "0123456789" if v not in words and u+v not in words]
             for u in "0123456789"}
    ways = [dict.fromkeys(allow, 1)]
    for _ in range(29):
        ways.append({u: sum(ways[-1][v] for v in allow[u]) for u in allow})
    ans, prev = 0, "0"
    assert len(str(top)) == 30
    for rem, actual in zip(range(29, -1, -1), str(top)):
        ans += sum(ways[rem][v] for v in allow[prev] if v < actual)
        if actual not in allow[prev]:
            break
        prev = actual
    return ans


def verify_counts():
    ban = {str(j*10+7) for j in range(1,10)}
    done = set()
    cases = [("early9", 1)]
    cases += [(c,p) for p in (5,6) for c in ("ordinary","tight")]
    cases += [(c,p) for p in range(3,8) for c in ("ladder","single","row","eight")]
    for case,p in cases:
        for words in lists(case,p):
            done.add(tuple(sorted(words)))
    n = 0
    for words in sorted(done | {()}):
        for i,expected in enumerate(free(words)):
            masks = ban | set(words) | ({"8"} if i else set())
            base = rank(B-L, masks)
            assert rank(B-100, masks)-base == expected
            if not words:
                assert rank(B, masks)-base == (A,X)[i]
            n += 1
    print("full decimal rank comparisons", n)


def verify_tail():
    words = {str(z) for z in range(1,100) if z%10}
    traces = {i: {w for w in words if w in str(B-100+i)} for i in range(100)}
    common = {"7","9","79","99"}
    for j in range(10):
        extra = {str(j),"9"+str(j)} if j not in (0,9) else set()
        assert traces[90+j] == common | extra
    for r in range(9):
        old = traces[10*r]
        if r in (0,7):
            assert traces[10*r+9] <= old
            continue
        assert traces[10*r+9]-old == {str(r)+"9"}
        for t in range(1,7):
            assert traces[10*r+t]-old <= {str(t),str(10*r+t)}
    print("ten final words and nine candidate rows checked")
    assert {w for w in traces[87] if w.endswith("8")} <= traces[80]
    assert "8" in traces[80]
    ban = {str(j*10+7) for j in range(1,10)}
    targets = {i for i,t in traces.items() if "8" not in t and not ban&t}
    assert len(targets) == 65
    n = 0
    for p in range(3,8):
        for missing in combinations(range(1,p),2):
            high = set(range(p,7))
            d = set(range(1,7))-set(missing)
            live = {i for i in range(100) if not any(str(90+r) in traces[i] for r in d)}
            survivors = targets & live
            supports = {i for i in live if "8" in traces[i]} - {81,82,83,84,85,86,87,89}
            assert (len(survivors),len(supports),len({i for i in live if i%10==0})) == (29,7,6)
            forced = {i for i in survivors if any(str(t) in traces[i] for t in high)}
            assert len(forced) == 3*(7-p)
            options = {str(10*r+t) for r in missing for t in (*range(1,p),9)}
            forbidden = common | {str(t) for t in range(1,p)} | {str(90+t) for t in missing}
            rem = [w for i in survivors-forced for w in traces[i]-forbidden]
            assert len(rem) == len(set(rem)) == 2*p and set(rem) == options
            assert len(survivors)-len(forced)-len(supports)-6-2 == 3*p-7
            n += 1
    print("row 8 residual masks", n, "each with all 90 requests")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    verify_counts()
    verify_tail()
