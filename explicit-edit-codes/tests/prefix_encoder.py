#!/usr/bin/env python3
"""Integer-only encoder into q-ary words with no repeated k-window.

Words are tuples of integers in range(q). Positions are zero-based.
The class never enumerates suffixes. Only the separate test harness does.
"""


def partitions(m, k, i, j):
    """Component labels for equal k-windows at i and j, including overlaps."""
    parent = list(range(m))

    def find(x):
        while parent[x] != x:
            parent[x] = parent[parent[x]]
            x = parent[x]
        return x

    for h in range(k):
        a, b = find(i + h), find(j + h)
        if a != b:
            parent[b] = a
    labels = tuple(find(h) for h in range(m))
    return labels, len(set(labels))


def count_completions(q, prefix, partition):
    """Count all completions obeying one fixed window equality."""
    labels, components = partition
    fixed = {}
    for pos, symbol in enumerate(prefix):
        group = labels[pos]
        if group in fixed and fixed[group] != symbol:
            return 0
        fixed[group] = symbol
    return q ** (components - len(fixed))


class PrefixEncoder:
    def __init__(self, q, m, k):
        if not (type(q) is int and type(m) is int and type(k) is int
                and q >= 2 and 1 <= k <= m):
            raise ValueError("require integer q >= 2 and 1 <= k <= m")
        self.q, self.m, self.k = q, m, k
        self.events = {(i, j): partitions(m, k, i, j)
                       for j in range(m-k+1) for i in range(j)}
        self.size = self.capacity(())
        if self.size <= 0:
            raise ValueError("nonpositive capacity at root")
        self.payload_length = 0
        while q ** (self.payload_length + 1) <= self.size:
            self.payload_length += 1

    def _check_symbols(self, word):
        if any(type(x) is not int or not (0 <= x < self.q) for x in word):
            raise ValueError("invalid alphabet symbol")

    def capacity(self, prefix):
        """Signed union-bound count. Clip only when allocating children."""
        if len(prefix) > self.m:
            raise ValueError("prefix too long")
        self._check_symbols(prefix)
        return self.q ** (self.m - len(prefix)) - sum(
            count_completions(self.q, prefix, partition)
            for partition in self.events.values())

    def encode_rank(self, rank):
        if type(rank) is not int or not 0 <= rank < self.size:
            raise ValueError("rank out of range")
        p = ()
        for _ in range(self.m):
            for symbol in range(self.q):
                child = p + (symbol,)
                size = max(0, self.capacity(child))
                if rank < size:
                    p = child
                    break
                rank -= size
            else:
                raise ArithmeticError("child capacities too small")
        if rank != 0 or self.capacity(p) != 1:
            raise ArithmeticError("invalid leaf")
        return p

    def decode_rank(self, word):
        word = tuple(word)
        self._check_symbols(word)
        if len(word) != self.m:
            raise ValueError("unexpected word length")
        p, rank = (), 0
        for digit in word:
            rank += sum(max(0, self.capacity(p + (a,))) for a in range(digit))
            p += (digit,)
        if rank >= self.size or self.encode_rank(rank) != word:
            raise ValueError("word outside rank image")
        return rank

    def encode_payload(self, payload):
        """Map fixed-length q-ary strings using the first q**payload_length ranks."""
        payload = tuple(payload)
        if len(payload) != self.payload_length:
            raise ValueError("unexpected payload length")
        self._check_symbols(payload)
        rank = 0
        for a in payload:
            rank = self.q * rank + a
        return self.encode_rank(rank)

    def decode_payload(self, word):
        rank = self.decode_rank(word)
        if rank >= self.q ** self.payload_length:
            raise ValueError("rank outside payload image")
        out = [0] * self.payload_length
        for h in range(self.payload_length - 1, -1, -1):
            rank, out[h] = divmod(rank, self.q)
        return tuple(out)
