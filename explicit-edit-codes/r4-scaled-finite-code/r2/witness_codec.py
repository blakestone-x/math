"""Constructive bit serialization of a supplied weakly generated bubble list.

Python 3.10+. Symbols are digit characters for 2 <= q <= 10. The test codec
expects k > b and a k-unique source. It does not search for bad hashes.
"""
from collections import Counter, defaultdict
from dataclasses import dataclass


def require(condition, message):
    if not condition:
        raise ValueError(message)


@dataclass(frozen=True)
class Parameters:
    q: int
    b: int
    t: int
    n: int

    def __post_init__(self):
        require(2 <= self.q <= 10 and self.b >= 1 and self.t >= 2, "parameters")
        require(self.k > self.b, "test codec requires k > b")

    @property
    def h(self):
        return (self.n - 1).bit_length()

    @property
    def k(self):
        return 2*self.h + 4

    @property
    def L(self):
        return 3*(self.k + self.b + 1)

    @property
    def m(self):
        return self.L - 1

    @property
    def limit(self):
        return 1 + 6*self.t*self.h

    @property
    def w(self):
        return (16*(self.q+self.b+self.L+2*self.t*self.limit+self.t+2)-1).bit_length()


@dataclass(frozen=True)
class Header:
    a: int
    d: int
    u: str
    v: str

    def size(self, side):
        return self.a + self.d + len(self.v if side else self.u)

    def windows(self, L):
        last = self.size(0) - L
        return (0, last//2, last)

    def positive(self, negative):
        require(negative[self.a:self.a+len(self.u)] == self.u, "bad replacement")
        return negative[:self.a] + self.v + negative[self.a+len(self.u):]


@dataclass(frozen=True)
class Bubble:
    A: str
    U: str
    B: str
    V: str

    @property
    def header(self):
        return Header(len(self.A), len(self.B), self.U, self.V)

    def path(self, side):
        return self.A + (self.V if side else self.U) + self.B


def substrings(s, size):
    return [s[i:i+size] for i in range(len(s)-size+1)]


def source_index(P, x):
    require(P.L <= len(x) <= P.n and set(x) <= set("0123456789"[:P.q]), "source")
    words = substrings(x, P.k)
    require(len(set(words)) == len(words), "source is not k-unique")
    return {s: i for i, s in enumerate(words)}


def check_header(P, h):
    require(all(P.m-P.k-P.b <= v <= P.m for v in (h.a, h.d)), "flank length")
    require(h.u != h.v and max(len(h.u), len(h.v)) <= P.b, "replacement length")
    require(all(P.L <= h.size(z) <= 2*P.m+P.b for z in (0, 1)), "path length")


def validate(P, x, bubbles):
    """Check actual geometry, within-rule disjointness and ordered generation."""
    source_index(P, x)
    width = 2*P.t
    require(len(bubbles) % width == 0 and 1 <= len(bubbles)//width <= P.limit,
            "wrong rule count")
    old = set(substrings(x, P.L))
    occurrences = defaultdict(list)
    for i, bubble in enumerate(bubbles):
        if i % width == 0:
            new, block = set(), set()
        h = bubble.header
        check_header(P, h)
        paths = [bubble.path(z) for z in (0, 1)]
        nodes = [substrings(s, P.m) for s in paths]
        for z, path in enumerate(paths):
            require(set(path) <= set("0123456789"[:P.q]), "alphabet")
            require(len(nodes[z]) == len(set(nodes[z])), "repeated path vertex")
            for off, vertex in enumerate(nodes[z]):
                occurrences[vertex].append((i, z, off))
        require(nodes[0][0] == nodes[1][0] and nodes[0][-1] == nodes[1][-1],
                "endpoints")
        require(set(nodes[0]) & set(nodes[1]) == {nodes[0][0], nodes[0][-1]},
                "extra shared vertex")
        vertices = set(nodes[0]) | set(nodes[1])
        require(block.isdisjoint(vertices), "intersecting bubbles in one rule")
        block.update(vertices)
        for off in h.windows(P.L):
            require(paths[0][off:off+P.L] in old, "missing earlier supplier")
        for s in paths:
            new.update(substrings(s, P.L))
        if i % width == width - 1:
            old.update(new)
    return occurrences


def components(count, occurrences):
    parent = list(range(count))

    def rep(i):
        while parent[i] != i:
            i = parent[i]
        return i
    for entries in occurrences.values():
        for u, v in zip(entries, entries[1:]):
            a, b = rep(u[0]), rep(v[0])
            parent[max(a, b)] = min(a, b)
    return [i for i in range(count) if rep(i) == i]


def transfer(P, h, side, off, segment, left, extras):
    """Convert a known k-segment on either path to the negative path."""
    k = P.k
    require(side in (0, 1) and 0 <= off <= h.size(side)-k and len(segment) == k,
            "transfer offset")
    if side == 0:
        require(not extras and left == 0, "unused repair")
        return off, segment
    # Delete the portion in V. Positions now refer to the concatenation AB.
    start = min(off, h.a) + max(0, off - h.a - len(h.v))
    kept = ''.join(c for j, c in enumerate(segment, off)
                   if j < h.a or j >= h.a+len(h.v))
    require(0 <= left <= len(extras) <= P.b and len(kept)+len(extras) == k,
            "repair length")
    start -= left
    require(0 <= start <= h.a+h.d-k, "repair offset")
    data = extras[:left] + kept + extras[left:]
    if start+k <= h.a:
        return start, data
    if start >= h.a:
        return start+len(h.u), data
    cut = h.a-start
    return start, (data[:cut]+h.u+data[cut:])[:k]


def pack(value, width):
    require(0 <= value < 1 << width, "field overflow")
    return format(value, f'0{width}b')


def encode(P, x, bubbles):
    """Choose a forest and emit transfers, recursive suppliers and window fills."""
    occurrences = validate(P, x, bubbles)
    roots = components(len(bubbles), occurrences)
    width, L, k = 2*P.t, P.L, P.k
    headers = [b.header for b in bubbles]
    sources = defaultdict(list)
    for i, b in enumerate(bubbles):
        for z in (0, 1):
            for o, g in enumerate(substrings(b.path(z), L)):
                sources[g].append((i, z, o))
    done = set(roots)
    instructions = []
    stats = Counter(roots=len(roots))
    moves = []
    for entries in occurrences.values():
        for src, z, so in entries:
            for dst, side, do in entries:
                if src != dst:
                    moves.append((dst, src, z, so, side, do))

    def visit(src, z, so, dst, side, do, depth):
        # The source can be an earlier partially reconstructed negative path.
        h = headers[dst]
        seg = bubbles[src].path(z)[so:so+k]
        require(seg == bubbles[dst].path(side)[do:do+k], "wrong transfer")
        extras, left = "", 0
        if side:
            stats['positive_targets'] += 1
            start = min(do, h.a)+max(0, do-h.a-len(h.v))
            repair = max(0, min(do+k, h.a+len(h.v))-max(do, h.a))
            left = min(start, repair)
            base = bubbles[dst].A + bubbles[dst].B
            extras = (base[start-left:start] +
                      base[start+k-repair:start+k-left])
            if extras:
                stats['positive_repairs'] += 1
                stats['letters_repaired'] += len(extras)
        off, data = transfer(P, h, side, do, seg, left, extras)
        target = bubbles[dst].path(0)
        require(data == target[off:off+k], "bad transferred letters")
        instructions.append([0, src, z, so, dst, side, do, left, len(extras),
                             *map(int, extras)])
        stats['depth'] = max(stats['depth'], depth)
        # Every filled piece contains a known segment of k letters and is
        # therefore contiguous with the previous known interval [lo, hi).
        lo, hi = off, off+k
        pending = list(enumerate(h.windows(L)))
        while pending:
            applicable = [(j, o) for j, o in pending
                          if min(o+L, hi) - max(o, lo) >= k]
            require(applicable, "cannot advance window fill")
            j, o = applicable[0]
            pending.remove((j, o))
            # Prefer the known k-run crossing the edit when available.
            anchor = min(max(h.a-k//2, lo, o), min(hi, o+L)-k)
            window = target[o:o+L]
            if window in x:
                instructions.append([1, dst, j, anchor])
                stats['lookups'] += 1
            else:
                supplier, sz, woff = next(v for v in sources[window]
                                           if v[0]//width < dst//width)
                if supplier not in done:
                    stats['nested'] += 1
                    visit(dst, 0, anchor, supplier, sz, woff+anchor-o, depth+1)
                instructions.append([2, dst, j, supplier, sz, woff])
                stats['copies'] += 1
            lo, hi = min(lo, o), max(hi, o+L)
        require((lo, hi) == (0, len(target)), "incomplete target")
        done.add(dst)

    while len(done) < len(bubbles):
        # Newest first, to exercise recursion even if an older neighbour exists.
        def preference(move):
            dst, src, z, so, side, do = move
            h = headers[dst]
            overlap = max(0, min(do+P.m, h.a+len(h.v))-max(do, h.a))
            return dst, side, overlap, z, -abs(do+P.m//2-h.a)
        dst, src, z, so, side, do = max(
            (move for move in moves if move[0] not in done and move[1] in done),
            key=preference)
        shift = min(max(0, headers[dst].a-k//2-do), P.m-k)
        visit(src, z, so+shift, dst, side, do+shift, 1)

    fields = []
    def short(v):
        fields.append(pack(v, P.w))
    short(len(bubbles)//width)
    short(len(roots))
    short(len(instructions))
    for h in headers:
        short(h.a)
        short(h.d)
        for word in (h.u, h.v):
            short(len(word))
            for c in word:
                short(int(c))
    for root in roots:
        pos = x.find(bubbles[root].path(0))
        require(pos >= 0, "root missing from source")
        short(root)
        fields.append(pack(pos, P.h))
    for op in instructions:
        for v in op:
            short(v)
    description = ''.join(fields)
    stats['instructions'] = len(instructions)
    stats['bits'] = len(description)
    stats['budget'] = len(roots)*P.h + len(bubbles)*(100+8*P.b)*P.w
    require(len(description) <= stats['budget'], "bit budget")
    return description, dict(stats)


def decode(P, x, description):
    """Reconstruct with only public parameters, source and packed bits."""
    index = source_index(P, x)
    cursor = 0
    require(set(description) <= {'0', '1'}, "nonbinary description")

    def read(size=P.w):
        nonlocal cursor
        require(cursor+size <= len(description), "truncated field")
        value = int(description[cursor:cursor+size], 2)
        cursor += size
        return value

    def word():
        size = read()
        require(size <= P.b, "oversized letter field")
        symbols = [read() for _ in range(size)]
        require(all(v < P.q for v in symbols), "invalid symbol")
        return ''.join(map(str, symbols))

    R, c, operations = read(), read(), read()
    nu = 2*P.t*R
    require(1 <= R <= P.limit and 1 <= c <= nu and operations <= 4*nu,
            "bad counts")
    headers = [Header(read(), read(), word(), word()) for _ in range(nu)]
    for h in headers:
        check_header(P, h)
    negative = [[None]*h.size(0) for h in headers]

    def write(i, off, data):
        require(0 <= i < nu and 0 <= off <= len(negative[i])-len(data), "write")
        for pos, symbol in enumerate(data, off):
            require(negative[i][pos] in (None, symbol), "contradiction")
            negative[i][pos] = symbol

    def access(i, side, off, length):
        require(0 <= i < nu and side in (0, 1), "path")
        data = negative[i]
        if side:
            require(None not in data, "positive source not ready")
            data = headers[i].positive(''.join(data))
        require(0 <= off <= len(data)-length, "read")
        segment = data[off:off+length]
        require(None not in segment if isinstance(segment, list) else True,
                "unknown source letters")
        return ''.join(segment)

    roots = []
    for _ in range(c):
        i, pos = read(), read(P.h)
        require(i < nu and i not in roots, "bad root index")
        size = headers[i].size(0)
        require(pos+size <= len(x), "root range")
        write(i, 0, x[pos:pos+size])
        roots.append(i)

    for _ in range(operations):
        op = read()
        if op == 0:
            src, z, so, dst, side, do, left = [read() for _ in range(7)]
            extras = word()
            require(dst < nu, "invalid transfer target")
            seg = access(src, z, so, P.k)
            off, letters = transfer(P, headers[dst], side, do, seg, left, extras)
            write(dst, off, letters)
        elif op in (1, 2):
            i, j = read(), read()
            require(i < nu and j < 3, "invalid window")
            begin = headers[i].windows(P.L)[j]
            if op == 1:
                off = read()
                require(begin <= off <= begin+P.L-P.k, "lookup offset")
                anchor = access(i, 0, off, P.k)
                require(anchor in index, "lookup failed")
                pos = index[anchor]-(off-begin)
                require(0 <= pos <= len(x)-P.L, "lookup range")
                segment = x[pos:pos+P.L]
            else:
                src, z, so = read(), read(), read()
                require(src//(2*P.t) < i//(2*P.t), "supplier is not earlier")
                segment = access(src, z, so, P.L)
            write(i, begin, segment)
        else:
            raise ValueError("invalid operation")
    require(cursor == len(description), "trailing bits")
    recovered = []
    for i, h in enumerate(headers):
        s = access(i, 0, 0, h.size(0))
        require(s[h.a:h.a+len(h.u)] == h.u, "wrong source edit")
        recovered.append(Bubble(s[:h.a], h.u, s[-h.d:], h.v))
    occurrences = validate(P, x, recovered)
    require(roots == components(nu, occurrences), "incorrect forest roots")
    return recovered
