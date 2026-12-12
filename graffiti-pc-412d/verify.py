"""Direct enumeration for Graffiti.pc 412d, independent of the matching proof."""


def verify(left, right):
    n = left + right
    full = (1 << n) - 1
    edges = [(i, j) for i in range(left) for j in range(left, n)]
    connected = equal = 0
    for mask in range(1 << len(edges)):
        if mask.bit_count() < n - 1:
            continue
        nbrs = [0] * n
        while mask:
            bit = mask & -mask
            i, j = edges[bit.bit_length() - 1]
            nbrs[i] |= 1 << j
            nbrs[j] |= 1 << i
            mask ^= bit
        if 0 in nbrs:
            continue
        seen = todo = 1
        while todo:
            bit = todo & -todo
            todo ^= bit
            new = nbrs[bit.bit_length() - 1] & ~seen
            seen |= new
            todo |= new
        if seen != full:
            continue
        connected += 1

        # union[S] is the union of all open neighborhoods of vertices of S.
        union = [0] * (1 << n)
        best = (0, 0)
        H = 0
        gamma = n
        for s in range(1, 1 << n):
            bit = s & -s
            nb = union[s] = union[s ^ bit] | nbrs[bit.bit_length() - 1]
            if nb == full:
                gamma = min(gamma, s.bit_count())
            if not (s & nb):
                size = s.bit_count()
                rank = (size - nb.bit_count(), size)
                if rank > best:
                    best, H = rank, s
                elif rank == best:
                    H |= s
        if H.bit_count() < gamma:
            raise AssertionError((left, right, nbrs, gamma, H))
        equal += H.bit_count() == gamma
    return connected, equal


if __name__ == "__main__":
    total = tight = 0
    for n in range(3, 9):
        counts = [verify(left, n - left) for left in range(1, n // 2 + 1)]
        c, t = map(sum, zip(*counts))
        total += c
        tight += t
        print(f"n={n} connected={c} equalities={t}")
    print(f"total={total} equalities={tight}")
