"""Replay decimal_seeds.md. Standard Python 3, no network or input."""
from collections import Counter

if not __debug__:
    raise SystemExit("Use python without -O: checks require assertions.")

# Up to this pre-sum the greedy census has not necessarily reached safety.
LIMIT = 11 * 99
MAX_S = 9 * LIMIT - 1


def literal(s):
    # x is a proper decimal prefix of s+x, so 10*x <= s+x.
    return tuple(x for x in range(1, s // 9 + 1)
                 if str(s + x).startswith(str(x)))


def intervals(s):
    found = set()
    denominator = 9
    while denominator <= s:
        q, r = divmod(s, denominator)
        found.add(q)
        if not r and q > 1:
            found.add(q - 1)
        denominator = 10 * denominator + 9
    return tuple(sorted(found))


legal = {}
for s in range(1, MAX_S + 1):
    legal[s] = literal(s)
    assert legal[s] == intervals(s), s
print("Literal digits and interval test agree for every pre-sum 1..", MAX_S, sep="")


def safe(seed):
    return 9 * (max(seed, 8) + 1)


def run(seed, pick):
    s = seed
    history = [seed]
    while s < safe(seed):
        choices = [x for x in legal[s] if x not in history]
        if not choices:
            return False, history, s
        x = pick(choices)
        history.append(x)
        s += x
    return True, history, s


failed = []
for seed in range(1, LIMIT):
    success, history, total = run(seed, min)
    if not success:
        failed.append(seed)
assert failed == list(range(1, 61)) + [
    64, 65, 68, 70, 144, 145, 150, 156, 157, 158, 159, 164, 168,
    368, 369, 415, 425, 446, 450, 468, 478, 479, 637, 901, 922, 1022]
print("Local greedy seeds 1..1088:", len(failed), "failures,",
      LIMIT - 1 - len(failed), "reach safety")
print("Greedy failures: 1..60 plus", failed[60:])


def exhaust(seed, path, s, counts):
    counts["nodes"] += 1
    assert s < safe(seed), (seed, path, "extendible")
    choices = [x for x in legal[s] if x not in path]
    if not choices:
        counts["dead"] += 1
        counts["max_sum"] = max(counts["max_sum"], s)
    for x in choices:
        exhaust(seed, path + (x,), s + x, counts)


impossible = list(range(1, 60)) + [64, 65]
counts = Counter()
for seed in impossible:
    exhaust(seed, (seed,), seed, counts)
assert (counts["nodes"], counts["dead"], counts["max_sum"]) == (149, 66, 80)
print("All choices, seeds 1..59 and 64,65:", counts["nodes"],
      "nodes,", counts["dead"], "dead leaves, largest sum", counts["max_sum"])

witnesses = 0
for seed in range(1, 99):
    if seed in impossible:
        continue
    pick = max if seed in {60, 68, 70} else min
    success, history, total = run(seed, pick)
    assert success and total >= safe(seed)
    if pick is max:
        print("Largest-choice witness:", history, "sum", total)
    witnesses += 1
assert witnesses == 37
print("Some infinite continuation, seeds 1..98:", witnesses,
      "witnesses,", len(impossible), "impossible")

# Probe both threshold equalities and both extreme remainders for general B.
checks = 0
for b in range(2, 257):
    f = b*b - 1
    for seed in (f, f + 1, (b+1)*f, (b+1)*f + 1):
        for u in {0, b-2}:
            s = (b-1)*seed + u
            y = s // f
            assert s // (b-1) == seed
            assert y >= b-1 and (y+1)*(b-1) < seed
            assert (s+y) // (b-1) > seed
            if seed >= (b+1)*f:
                assert y >= f and b*b*y > s
            checks += 1
print("Boundary cases for the all-base argument:", checks)
print("PASS")
