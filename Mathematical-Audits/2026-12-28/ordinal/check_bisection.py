"""Exact counterexamples and optional replay against a pinned upstream file."""
from fractions import Fraction as F
from math import comb
from pathlib import Path
import ast
import hashlib
import sys

from check import slide

TOL = F(1, 10**6)
LEFT, RIGHT = F(1, 1000), F(999, 1000)
BLOB = "63bf4fc9d9979a678b9397f139d08df7641d56ac"


def probes(j):
    return F(1499, 2000) - F(499, 2000*2**j)


def construction(m):
    bounds = [F(39, 64)]
    for j in range(1, m+1):
        z = (3*probes(j)+probes(j+1))/4
        bounds.append(F(int(z*2**18), 2**18))
    rows = []
    for j,(lo,hi) in enumerate(zip(bounds,bounds[1:]),1):
        a = (1-hi)/2
        b = (1+hi)/2-lo
        c = 2*lo-1
        assert 0 < a < b < c and 2*a+2*b+c == 1
        assert lo < probes(j) < hi
        rows.append((a,b,c,b,a))
    return rows, bounds


def accepted(row, t):
    return slide(row, t)[0] == 1


def bisection(rows, counts, k):
    left, right = LEFT, RIGHT
    best = right
    while right-left > TOL:
        t = (left+right)/2
        mask = tuple(accepted(row,t) for row in rows)
        if sum(x*y for x,y in zip(counts,mask)) >= k:
            right = best = t
        else:
            left = t
    return best


def upstream(path):
    # Independently obtained upstream file. Refuse any source revision except
    # the three reviewed functions in the exact public Git blob cited in the note.
    import numpy as np
    source = Path(path).read_bytes()
    git_blob = b"blob "+str(len(source)).encode()+b"\x00"+source
    if hashlib.sha1(git_blob).hexdigest() != BLOB:
        raise ValueError("Unexpected input file, use the specified upstream Git blob")
    wanted = {"get_qhat_ordinal_aps","sliding_window_predict_set","evaluate_sets"}
    nodes = [node for node in ast.parse(source).body
             if isinstance(node, ast.FunctionDef) and node.name in wanted]
    assert len(nodes)==len(wanted)
    scope = {"np":np}
    exec(compile(ast.Module(body=nodes, type_ignores=[]), str(path), "exec"),scope)
    predict, calibrate = scope["sliding_window_predict_set"], scope["get_qhat_ordinal_aps"]

    def run(rows, counts):
        X = np.array(rows, dtype=float)
        scores = np.repeat(X, counts, axis=0)
        q = calibrate(predict, scores, np.zeros(len(scores), dtype=int), 0.1)
        return q, tuple(bool(x) for x in predict(X, q)[:,0])
    print("Pinned upstream function replay, NumPy", np.__version__)
    return run


def exchangeable(reference):
    rows, bounds = construction(10)
    assert all(r[2]+r[1] < probes(1) for r in rows)
    assert max(r[2]+r[1] for r in rows) == F(327007,524288)
    assert all(r[2]+r[1] > bounds[0] for r in rows[5:])
    assert all(not accepted(r,F(1,2)) for r in rows[2:])
    assert accepted(rows[0],F(1,2))
    for j in range(1,11):
        assert [i+1 for i,r in enumerate(rows) if not accepted(r,probes(j))] == [j]
    for h in (1,10,100):
        for j in range(10):
            counts = [h-int(i==j) for i in range(10)]
            t = bisection(rows,counts,9*h)
            assert bounds[j] < t <= bounds[j+1]
            assert sum(x*accepted(r,t) for r,x in zip(rows,counts)) == 9*h
            assert not accepted(rows[j],t)
            if reference:
                q, mask = reference(rows,counts)
                assert abs(float(t)-q) < 1e-12
                assert mask == tuple(i!=j for i in range(10))
        print("Exchangeable N", 10*h, "coverage 0, target 9/10")


def iid(reference):
    # Exact n=9 enumeration, compressed by support because k=n.
    rows, _ = construction(6)
    size = 6
    hits = total = 0
    for bits in range(1,1<<size):
        present = [int((bits>>j)&1) for j in range(size)]
        d = sum(present)
        ways = sum((-1)**(d-i)*comb(d,i)*i**9 for i in range(d+1))
        counts = present[:]
        counts[counts.index(1)] += 9-d
        t = bisection(rows,counts,9)
        exact = tuple(accepted(row,t) for row in rows)
        if reference:
            q, mask = reference(rows,counts)
            assert abs(q-float(t)) < 1e-12 and mask == exact
        hits += ways*sum(exact)
        total += ways*size
    assert total == size**10
    result = F(hits,total)
    assert result == F(26135935,30233088) < F(9,10)
    print("IID n=9:",hits,"hits of",total,"coverage",result,"target 9/10")


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Use assertions")
    ref = upstream(sys.argv[1]) if len(sys.argv)>1 else None
    exchangeable(ref)
    iid(ref)
