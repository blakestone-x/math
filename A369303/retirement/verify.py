"""Exact lower bounds for the successive single-8 tests. Standard library."""
from functools import cache
from itertools import combinations

L = 95_045_658_763_195_997_638_984
A = 10_866_939_237_259_914_118_047
X = 762_499_536_049_318_910_019
B = 8 * 10**29
ALL = "123456"
BAN = tuple(r + "7" for r in "123456789")


@cache
def free(blocked):
    """A and X in [B-L,B-100) after additionally banning the words in blocked."""
    start = str(10**23 - L).zfill(23)
    end = str(10**23 - 101)
    assert len(start) == len(end) == 23
    ban = set(BAN + blocked)
    digits = {r: tuple(s for s in "0123456789" if s not in ban and r+s not in ban)
              for r in "0123456789"}

    @cache
    def rec(i, r, lo, hi):
        if i == 23:
            return (1, 1)
        total = miss = 0
        for s in digits[r]:
            if (lo and s < start[i]) or (hi and s > end[i]):
                continue
            v, w = rec(i+1, s, lo and s == start[i], hi and s == end[i])
            total += v
            if s != "8":
                miss += w
        return total, miss

    ans = rec(0, "9", True, True)
    rec.cache_clear()
    return ans


def pairs(d):
    return tuple("9"+t for t in d)


def rows(r, low):
    return tuple(r+t for t in low+"9")


def lists(case, p):
    low = ALL[:p-1]
    if case == "ordinary":
        for d in combinations(low, 2*p-9):
            yield pairs(d)
    elif case == "tight":
        for d in combinations(low, 2*p-10):
            for r in ALL+"8":
                if r not in d:
                    yield pairs(d) + rows(r, low)
    elif case == "early9":
        for r in ALL+"8":
            yield (r+"9",)
    elif case == "ladder":
        for d in combinations(low, p-2):
            yield pairs(d)
    else:
        assert case in {"single", "row", "eight"}
        for missing in combinations(low, 2):
            d = tuple(t for t in low if t not in missing)
            if case == "single":
                for t in low:
                    yield pairs(d) + (t,)
            elif case == "row":
                for r in missing:
                    yield pairs(d) + rows(r, low)
            else:
                opts = [r+t for r in missing for t in low+"9"]
                for extra in combinations(opts, 3*p-7):
                    yield pairs(d) + rows("8", low) + extra


def report(case, p):
    full = free(())
    best = [None, None]
    for n, words in enumerate(lists(case, p), 1):
        value = free(tuple(sorted(words)))
        for i in (0, 1):
            entry = (full[i]-value[i], words)
            if best[i] is None or entry < best[i]:
                best[i] = entry
    out = tuple(entry[0] for entry in best)
    print("p", p, case, n, "minima", *out,
          "basis points (floors)", *(10000*v//d for v,d in zip(out, (A,X))))
    for name, entry in zip("AX", best):
        print(" ", name, *entry[1])
    return out


def main():
    assert free(()) == (A-82, X-65)
    print("Outside final hundred", *free(()))
    print("A and X are minimized separately.")
    early = report("early9", 1)
    assert early[0] > 0
    for p in (5,6):
        ordinary = report("ordinary",p)
        tight = report("tight",p)
        assert ordinary[0] <= tight[0] and tight[1] <= ordinary[1]
        print("unconditional",p,ordinary[0],tight[1])
    for p in range(3,8):
        ladder = report("ladder",p)
        for case in ("single","row","eight"):
            other = report(case,p)
            assert all(v >= b for v,b in zip(other,ladder))
        print("ladder",p,*ladder)
    assert ladder == (9_924_336_348_768_124_518_781, 731_727_551_258_172_315_670)
    print("distinct avoidance lists including empty", free.cache_info().currsize)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("enable assertions")
    main()
