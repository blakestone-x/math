"""Reachable-prefix checks with one fixed player; independent reachability game."""
from functools import lru_cache


def paired(mask):
    # Consecutive pairs exist iff every run has even length.
    rest = mask
    while rest:
        x = rest & -rest
        if not rest & (x << 1):
            return False
        rest ^= 3 * x
    return bool(mask)


def fixed(N, defender, largest):
    # Keep both absolute scores and the current mover. Do not stop on a
    # target; test every prefix for both roles and every legal opposing pick.
    weak = sum(1 << (x-1) for x in range(1, N+1) if (x+N) % 2)
    seen = set()
    todo = [((1 << N)-1, 0, 0, 0)]
    pair_states, high_hits, margin = 0, 0, None
    while todo:
        mask, s0, s1, who = todo.pop()
        key = (mask, s0, s1, who)
        if key in seen:
            continue
        seen.add(key)
        scores = (s0, s1)
        assert scores[who] <= scores[1-who]
        if sum(i for i in range(1, N+1) if mask & (1 << (i-1))) < abs(s0-s1):
            continue
        if paired(mask):
            pair_states += 1
            m = (mask & -mask).bit_length()
            r = mask.bit_count() // 2
            diameter = mask.bit_length() - m
            lead = scores[1-defender] - scores[defender]
            d = abs(lead)
            assert lead >= (N + 1) // 2 - r
            margin = lead + r - m if margin is None else min(margin, lead + r - m)
            if largest and N >= 4:
                assert lead >= m - r + 1 + (N >= 6)
                assert d > m - r
            if d <= 1 and m >= 2 * diameter + r - 1:
                high_hits += 1
                assert N < (4 if largest else 5)
        choices = mask
        if who == defender and mask & weak:
            choices &= weak
            if largest:
                choices = 1 << (choices.bit_length() - 1)
        # After weak exhaustion the policy permits any pick.
        while choices:
            bit = choices & -choices
            choices ^= bit
            t = [s0, s1]
            t[who] += bit.bit_length()
            nxt = who if t[who] < t[1-who] else 1 - who
            todo.append((mask ^ bit, *t, nxt))
    return len(seen), pair_states, high_hits, margin


def can_force(N, attacker, spread):
    # No prescribed policy for either player. The attacker's objective is
    # to hit *some* high translated ordinary paired state at any admissible d.
    @lru_cache(None)
    def visit(mask, d, who):
        if sum(i for i in range(1, N+1) if mask & (1 << (i-1))) < d:
            return False
        if paired(mask):
            m = (mask & -mask).bit_length()
            r = mask.bit_count() // 2
            if spread:
                S = [x for x in range(1,N+1) if mask & (1 << (x-1))]
                if m >= d + sum(S[r+1:]) - sum(S[:r-1]):
                    return True
            elif m >= max(2 * (mask.bit_length() - m), d + 1) + r - 1:
                return True
        if not mask:
            return False
        outcomes = []
        for i in range(1, N+1):
            bit = 1 << (i - 1)
            if mask & bit:
                outcomes.append(visit(mask ^ bit, abs(d-i), who if i < d else 1-who))
        return any(outcomes) if who == attacker else all(outcomes)
    return visit((1 << N) - 1, 0, 0), visit.cache_info().currsize


def main():
    totals = [[0,0,0], [0,0,0]]
    reach = [0, 0]
    for N in range(1, 13):
        for largest in (False, True):
            for who in (0, 1):
                states, pairs, hits, margin = fixed(N, who, largest)
                for i, count in enumerate((states, pairs, hits)):
                    totals[int(largest)][i] += count
        row = []
        for spread in (False, True):
            results = [can_force(N, who, spread) for who in (0, 1)]
            answer = tuple(v for v, _ in results)
            expected = (N in (2,3,5), N in (2,4)) if spread else (N == 3, False)
            assert answer == expected
            reach[int(spread)] += sum(n for _, n in results)
            row.append(answer)
        print("N=%d main, spread (first,second):" % N, *row)
    print("any weak order [states, paired prefixes, d<=1 main-height hits]:", totals[0])
    print("largest weak first [states, paired prefixes, d<=1 main-height hits]:", totals[1])
    print("independent reachability minimax states:", reach)


if __name__ == "__main__":
    main()
