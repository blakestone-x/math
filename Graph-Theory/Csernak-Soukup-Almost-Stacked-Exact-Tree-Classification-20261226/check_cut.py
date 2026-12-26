"""Finite obstacles to a single-cut proof on odd cycles."""
from functools import cache


def play(c, u, v):
    assert c[u] >= 2
    d = list(c)
    d[u] -= 2
    d[v] += 1
    return tuple(d)


@cache
def clear(c, cut):
    """Edge i joins i to (i+1) mod n. Use cut=-1 for the full cycle."""
    if sum(c) == 1:
        return ()
    for i in range(len(c)):
        if i == cut:
            continue
        j = (i+1) % len(c)
        for u, v in ((i, j), (j, i)):
            if c[u] >= 2:
                suffix = clear(play(c, u, v), cut)
                if suffix is not None:
                    return ((u, v),) + suffix
    return None


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    for board in ((5, 5, 0, 0, 0), (20, 2, 0, 0, 0, 0, 0)):
        n = len(board)
        assert sum(board) == 3*2**(n//2)-2
        for i in range(n):
            j = (i+1) % n
            assert clear(board, i) is None
            for u, v in ((i, j), (j, i)):
                if board[u] >= 2:
                    assert clear(play(board, u, v), i) is None
        witness = clear(board, -1)
        assert witness is not None
        print(board, "every cut fails, full cycle clears")
        print(" ".join(f"{u}->{v}" for u, v in witness))
