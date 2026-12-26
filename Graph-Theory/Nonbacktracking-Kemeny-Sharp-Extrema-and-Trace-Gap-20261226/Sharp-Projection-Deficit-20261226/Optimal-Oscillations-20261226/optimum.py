"""Exact Huffman costs and the eventually exact projection-deficit search.

The main theorem is asymptotic. The default search has no claimed finite
cut-in. Its answer is always the cost of a specified graph when feasible.
Use --all-degrees for the exact minimum in the triangle-ended family at
any feasible order (slow for large orders). All comparisons are rational.
"""
import argparse
from collections import deque
from fractions import Fraction as Q
from math import isqrt, log2, sqrt
from degree_envelope import PROFILES

# A 26th profile ties in the continuous envelope only at an irrational phase.
# The finite walk uses degree weights, so retain it in the exact search.
SHORTLIST = [(4,)*a+(b,) for b, aa in PROFILES.items() for a in aa]
SHORTLIST.append((4,)*9+(13,))


def arm(m, N):
    """N^2 times the sum of cut costs on an arm with m inserted vertices."""
    first = (m+1)*(7+m)
    second = 49*(m+1) + 14*m*(m+1) + 4*(m*(m+1)*(2*m+1)//6)
    return 2*(N*first-second)


def penalty(d):
    return Q((d-2)*(d-3), 6*d)


def push(queue, weight, count):
    if not count:
        return
    if queue and queue[-1][0] == weight:
        queue[-1][1] += count
    else:
        assert not queue or queue[-1][0] < weight
        queue.append([weight, count])


def pop(queue, count):
    total = 0
    while count:
        weight, k = queue[0]
        take = min(k, count)
        total += take*weight
        count -= take
        if take == k:
            queue.popleft()
        else:
            queue[0][1] -= take
    return total


def cost(n, t, high):
    """Optimal deficit with t triangles and sorted degrees >=4 given by high."""
    cubic = t-2-sum(d-2 for d in high)
    M = n-3*t-cubic-len(high)
    if t < 2 or M < 0 or cubic < 0:
        raise ValueError("infeasible counts")
    assert list(high) == sorted(high) and all(d >= 4 for d in high)
    N = 2*(n+t-1)
    charge = sum(penalty(d) for d in high)
    if t == 2:
        # Only one path, its two ends both have weight 7.
        cuts = arm(M, N)
    else:
        queue = deque()
        m, j = divmod(M, t)
        push(queue, 7+2*m, t-j)
        push(queue, 9+2*m, j)
        cuts = (t-j)*arm(m, N) + j*arm(m+1, N)
        # Charge the outgoing edge of each center except the final one.
        remaining = cubic if high else cubic-1
        while remaining:
            u, cnt = queue[0]
            if cnt == 1:
                pairs = 1
                v = pop(queue, 2)+3
            else:
                pairs = min(remaining, cnt//2)
                v = 2*u+3
                pop(queue, 2*pairs)
            remaining -= pairs
            push(queue, v, pairs)
            cuts += 2*pairs*v*(N-v)
        for d in high[:-1]:
            v = pop(queue, d-1)+d
            push(queue, v, 1)
            cuts += 2*v*(N-v)
        last = high[-1] if high else 3
        weight = pop(queue, last)
        assert not queue and weight+last == N
    return Q(2*t+1, 3)+Q(6*t-1, N)+Q(cuts-13*t, N*N)+charge


def multisets(excess, places, smallest=1):
    """All interior branching degrees written as d-2."""
    if excess == 0:
        yield ()
    elif places:
        for e in range(smallest, excess+1):
            for tail in multisets(excess-e, places-1, e):
                yield (e+2,)+tail


def full(n):
    """Exact within the triangle-ended family. Includes the two-leaf path."""
    for t in range(2, n//3+1):
        for ds in multisets(t-2, n-3*t):
            high = tuple(d for d in ds if d > 3)
            yield cost(n, t, high), t, high


def window(n, radius=20):
    """Constant candidate count. Valid for the global optimum eventually."""
    center = isqrt(3*n//2)
    for t in range(max(45, center-radius), center+radius+1):
        for high in SHORTLIST:
            if n >= 4*t-2-sum(d-3 for d in high):
                yield cost(n, t, high), t, high


def winners(candidates):
    """Retain equal minima too, without materializing all degree lists."""
    answers = []
    for row in candidates:
        if not answers or row[0] < answers[0][0]:
            answers = [row]
        elif row[0] == answers[0][0]:
            answers.append(row)
    return answers


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("orders", nargs="+", type=int)
    parser.add_argument("--all-degrees", action="store_true")
    args = parser.parse_args()
    for n in args.orders:
        if args.all_degrees:
            out = winners(full(n))
            status = "triangle family minimum"
        else:
            out = winners(window(n))
            status = "window winner (globally exact for sufficiently large n)"
        if not out:
            print(n, "no feasible candidate in this search")
            continue
        D = out[0][0]
        print(n, status)
        print("  deficit", D, "gap", Q(n, 2)-D)
        for _, t, high in out:
            print("  triangles", t, "cubic junctions", t-2-sum(d-2 for d in high),
                  "higher junction degrees", high)
        if n.bit_length() <= 64:
            print("  residual (approximate)", f"{float(D)-sqrt(8*n/3)-log2(n):.7f}")


if __name__ == "__main__":
    main()
