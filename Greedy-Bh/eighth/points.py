"""Python 3 standard library. Check admitted terms and multiplicity witnesses.

This script only checks individual points. The C++ implementations separately
certify the entire interval of rejected candidates at each greedy step.
"""
from pathlib import Path

HERE = Path(__file__).resolve().parent


def require(ok):
    if not ok:
        raise ValueError("certificate failed")


def solutions(weights, target, p, n):
    """Enumerate all signed coefficient tuples subject to the budgets."""
    if len(weights) == 1:
        if -n <= target <= p:
            yield (target,)
        return
    u, v = weights[-2:]
    # -nu <= target - dv <= pu. Python // is floor division.
    first = max(-n, -((p*u-target)//v))
    last = min(p, (target+n*u)//v)
    for d in range(first, last+1):
        yield from (a + (d,) for a in solutions(
            weights[:-1], target-d*v, p-max(0, d), n-max(0, -d)))


def no_collision(w, h, x):
    for m in range(1, h*w[-1]//x + 1):
        require(next(solutions(w, m*x, h, h-m), None) is None)


def two_needed(row, x):
    h, *w, y = row
    require(h >= 2 and w[-1] < x < y)
    require(next(solutions(w, x, h, h-1), None) is None)
    d = next(solutions(w, 2*x, h, h-2), None)
    require(d is not None and sum(c*a for c, a in zip(d, w)) == 2*x)
    require(sum(max(c, 0) for c in d) <= h)
    require(sum(max(-c, 0) for c in d) <= h-2)
    return d


def main():
    rows = [tuple(map(int, line.split())) for line in
            (HERE / "terms.txt").read_text().splitlines()]
    require(len(rows) == 95)
    for i, row in enumerate(rows, 1):
        h, *w = row
        require(h == i and len(w) == 8 and w[0] == 1)
        for j in range(1, 8):
            require(w[j-1] < w[j])
            no_collision(w[:j], h, w[j])
    print("Admissible terms checked after 1:", 7*len(rows))
    print("Skipped candidates in the table:", sum(r[-1]-8 for r in rows))

    two = set()
    for line in (HERE / "verification.txt").read_text().splitlines():
        if line.startswith("two "):
            _, h, x = line.split()
            h = int(h)
            require(1 <= h <= 95 and h not in two)
            two_needed(rows[h-1], int(x))
            two.add(h)
    require(len(two) == 68)
    print("Orders with a verified two-copy witness:", len(two))
    print("Remaining orders:", *sorted(set(range(1, 96)) - two))
    for h, x in [(5, 5709), (95, rows[-1][-1]-95)]:
        print(h, x, "requires two copies:", *two_needed(rows[h-1], x))


if __name__ == "__main__":
    main()
