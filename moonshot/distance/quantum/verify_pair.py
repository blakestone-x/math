"""Independent raw binary CSS check for the two covers of (21, 6).

Python 3.10+ and standard library only. Run 'python verify_pair.py'.
Qubits and checks within a block have position i*m+j for x^i y^j.
A vector is an integer with the position-zero bit least significant.
The search does not rely on the algebraic distance formula.
"""
from dataclasses import dataclass


def require(ok, message):
    if not ok:
        raise ValueError(message)


def positions(v):
    while v:
        b = v & -v
        yield b.bit_length() - 1
        v ^= b


def basis(rows):
    pivots = {}
    for v in rows:
        while v:
            i = v.bit_length() - 1
            if i not in pivots:
                pivots[i] = v
                break
            v ^= pivots[i]
    return pivots


def outside(v, pivots):
    while v:
        i = v.bit_length() - 1
        if i not in pivots:
            return True
        v ^= pivots[i]
    return False


def transpose(rows, width):
    cols = [0] * width
    for j, row in enumerate(rows):
        for i in positions(row):
            cols[i] |= 1 << j
    return cols


def syndrome(word, cols):
    out = 0
    for i in positions(word):
        out ^= cols[i]
    return out


@dataclass
class Code:
    ell: int
    m: int
    s: int

    def bit(self, i, j):
        return 1 << ((i % self.ell)*self.m + j % self.m)

    def __post_init__(self):
        size = self.ell*self.m
        self.size = size
        self.n = 2*size
        # A=1+x+y, B=1+x^(s+1)+x^(2s)y. Build the columns of H_X.
        a, b = [], []
        for i in range(self.ell):
            for j in range(self.m):
                origin = self.bit(i, j)
                a.append(origin ^ self.bit(i+1, j) ^ self.bit(i, j+1))
                b.append(origin ^ self.bit(i+self.s+1, j) ^
                         self.bit(i+2*self.s, j+1))
        self.hx = transpose(a+b, self.n//2)
        self.hz = [v | (u << size) for u, v in zip(a, b)]
        require(all(syndrome(row, a+b) == 0 for row in self.hz),
                'CSS orthogonality failure')
        checks = self.hx + self.hz
        columns = transpose(checks, self.n)
        # Vertex blocks in order are left qubits, right qubits, X, Z.
        self.graph = [v << self.n for v in columns] + checks
        require(all(w.bit_count() == 6 for w in self.graph),
                'Tanner graph is not 6-regular')
        visited = 1
        remaining = [0]
        while remaining:
            fresh = self.graph[remaining.pop()] & ~visited
            remaining.extend(positions(fresh))
            visited |= fresh
        require(visited.bit_count() == len(self.graph),
                'Tanner graph is disconnected')

    def check_cover(self, base):
        def project(j):
            block, offset = divmod(j, self.size)
            x, y = divmod(offset, self.m)
            return block*base.size + (x % base.ell)*base.m + y % base.m

        fibers = [0]*len(base.graph)
        for j, neighbors in enumerate(self.graph):
            p = project(j)
            fibers[p] += 1
            images = sorted(project(i) for i in positions(neighbors))
            require(images == list(positions(base.graph[p])),
                    'neighbor map is not bijective')
        require(set(fibers) == {7}, 'fiber size is not seven')
        print(f'  Cover verified at {len(self.graph)} vertices, '
              f'{len(fibers)} fibers, size 7 each.')

    def verify(self, k, d):
        print(f'Periods ({self.ell}, {self.m}), s = {self.s}, '
              f'n = {self.n}, connected 6-regular Tanner graph')
        bx = basis(self.hx)
        bz = basis(self.hz)
        require(self.n-len(bx)-len(bz) == k, 'dimension mismatch')
        print(f'  X and Z ranks {len(bx)}, {len(bz)}. k = {k}.')
        if d == 12:
            # v=sum_{j=0}^5 x^(-2sj)*y^j, u=x^s*v.
            v = sum(self.bit(-2*self.s*j, j) for j in range(6))
            u = sum(self.bit(self.s-2*self.s*j, j) for j in range(6))
        else:
            u = v = sum(self.bit(i*self.s, 0) for i in range(3))
        zword = u | (v << self.size)

        def invert(v):
            return sum(self.bit(-i, -j)
                       for p in positions(v) for i, j in [divmod(p, self.m)])

        xword = invert(v) | (invert(u) << self.size)
        for label, rows, stab, word in (('Z', self.hx, bz, zword),
                                        ('X', self.hz, bx, xword)):
            cols = transpose(rows, self.n)
            require(word.bit_count() == d and syndrome(word, cols) == 0
                    and outside(word, stab), 'invalid logical witness')
            # Every column has odd weight, so every cycle has even weight.
            require(all(c.bit_count() == 3 for c in cols),
                    'expected column weight three')
            nodes, zeros = search(rows, cols, stab, d-2)
            print(f'  {label} distance {d}. Witness {list(positions(word))}.')
            print(f'    {nodes} search nodes, {zeros} zero-syndrome leaves '
                  f'through weight {d-2}.')
        print(f'  PASS [[{self.n},{k},{d}]]')


def search(rows, cols, stabilizers, cutoff):
    """Exclude all nontrivial words through cutoff by complete branching.

    A minimum nontrivial cycle has no proper nonempty subcycle. Such a
    subcycle or its complement would be a shorter nontrivial cycle. We can
    therefore stop a branch on its first zero syndrome. A nonzero syndrome
    needs a new bit incident on its lowest open check. Branch by the first
    such bit in the intended completion, excluding earlier choices in that
    row from subsequent siblings. Each bit can close at most three checks.
    Simultaneous coordinate translations preserve both check spaces.
    A support can thus be anchored at the origin in one of its two blocks.
    """
    nodes = zeros = 0
    choices = [tuple((1 << i, cols[i]) for i in positions(row))
               for row in rows]

    def walk(word, sy, forbidden, room):
        nonlocal nodes, zeros
        nodes += 1
        if sy == 0:
            zeros += 1
            require(not outside(word, stabilizers),
                    f'shorter logical found {list(positions(word))}')
            return
        if sy.bit_count() > 3*room:
            return
        check = (sy & -sy).bit_length() - 1
        for bit, change in choices[check]:
            if bit & forbidden:
                continue
            forbidden |= bit
            walk(word | bit, sy ^ change, forbidden, room-1)

    for origin in [0, len(cols)//2]:
        anchor = 1 << origin
        walk(anchor, cols[origin], anchor, cutoff-1)
    return nodes, zeros


def main():
    base = Code(21, 6, 7)
    first = Code(147, 6, 49)
    second = Code(21, 42, 7)
    base.verify(4, 12)
    first.check_cover(base)
    first.verify(4, 12)
    second.check_cover(base)
    second.verify(16, 6)


if __name__ == '__main__':
    main()
