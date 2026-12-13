"""Integer checks of the finite interfaces; no asymptotic hypothesis.
Use zero-based labels, standardization, slots and prefix counts.
"""
from collections import defaultdict, Counter
from itertools import permutations

C = Counter()


def pop(x):
    return bin(x).count("1")


def insert(a, r, rank):
    b = tuple(v+int(v >= rank) for v in a)
    return b[:r]+(rank,)+b[r:]


class Row:
    def __init__(self,p):
        self.p = p
        self.n = n = len(p)
        self.U = U = 1 << n
        self.pos = [p.index(x) for x in range(n)]
        self.T = T = [bytes(pop(X & ((1 << v)-1)) for v in p if X >> v & 1)
                       for X in range(U)]
        self.types = set(T)
        self.D = len(self.types)
        self.G = [len({T[X] for X in range(U) if X >> v & 1} &
                      {T[X] for X in range(U) if not X >> v & 1})
                  for v in range(n)]
        self.old = defaultdict(set)
        for a in self.types:
            if a:
                r = a.index(len(a)-1)
                self.old[a[:r]+a[r+1:]].add(r)
        self.B, self.R, self.omega, self.excess = [], [], [], []
        mask = 0
        for g in range(n+1):
            if g:
                mask |= 1 << p[g-1]
            self.B.append([pop(X & mask) for X in range(U)])
            r = defaultdict(set)
            for a,j in zip(T,self.B[-1]):
                r[a].add(j)
            self.R.append(r)
            self.omega.append(sum(len(s & self.old[a]) for a,s in r.items()))
            self.excess.append(sum(len(s)-1 for s in r.values()))

    def incident(self):
        psi = max(self.excess)
        for i in range(self.n):
            hi = self.U >> i
            d = len(set(self.T[:hi]))
            assert abs((d << i)-self.D) <= 2*psi*(1 << i)
            assert abs(d-2*len(set(self.T[:hi//2]))) <= 2*psi
        x,y = self.n-2,self.n-1
        cost = (2*abs(2*self.omega[self.pos[y]]-self.D)
                + abs(4*self.omega[self.pos[x]]-self.D))
        assert cost <= 40*psi
        # A blocker s corresponding to a witness selecting s-1 at
        # the second incident gap gives a true membership switch.
        g = self.pos[x]
        for X in range(self.U // 4, self.U // 2):
            if self.B[g][X] == self.B[self.pos[y]][X]:
                assert self.T[X] == self.T[X ^ (1 << x) ^ (1 << y)]
                C["second-gap switches"] += 1
        C["incident bounds"] += 1

    def step(self, nxt):
        assert nxt.p[:nxt.pos[-1]]+nxt.p[nxt.pos[-1]+1:] == self.p
        h = nxt.pos[-1]
        assert nxt.D == 2*self.D+self.excess[h]-self.omega[h]
        assert nxt.G[-1] == self.omega[h]
        E = {a:len(self.R[h][a]-self.old[a]) for a in self.types}
        bad = sum(len(self.R[h][a]) > 1 or E[a] == 0 for a in self.types)
        for i in range(self.n):
            assert nxt.G[i] >= 2*self.G[i]-bad
            C["bit persistences"] += 1
        for a in nxt.types:
            assert len(nxt.old[a]) == len(self.old[a])+E.get(a,0)
            C["old recursions"] += 1
        return E,bad


def extend(masks,U):
    return masks | {x+U for x in masks}


def history(P,Q,R):
    steps = [P.step(Q),Q.step(R)]
    R.incident()
    # Deterministic families, typically strict subsets of all bases.
    A = {a for a in P.types if len(P.old[a]) > 1 or sum(a) % 3 == 0}
    base_masks = {X for X,a in enumerate(P.T) if a in A}
    family = A
    for W,V in [(P,Q),(Q,R)]:
        base_masks = extend(base_masks,W.U)
        later = {V.T[X] for X in base_masks}
        assert len(later) <= 2*len(family)+W.excess[V.pos[-1]]
        family = later

    residual = sum(len(P.old[a]) for a in family)
    total = sum(len(R.old[a]) for a in family)
    added = sum(E.get(a,0) for E,_ in steps for a in family)
    assert total == residual+added
    assert added <= 2*len(family)+sum(max(0,k-1) for E,_ in steps
                                       for k in E.values())
    assert residual <= P.D-1
    witness = {a:X for X,a in enumerate(P.T) if a}
    groups = defaultdict(set)
    for a,X in witness.items():
        v = X.bit_length()-1
        if P.T[X ^ (1 << v)] in A:
            groups[v].add(X)
    assert sum(map(len,groups.values())) == sum(len(P.old[a]) for a in A)
    for v,masks in groups.items():
        f = len(masks)
        for W,V,(_,bad) in zip((P,Q),(Q,R),steps):
            masks = extend(masks,W.U)
            g = len({V.T[X] for X in masks})
            assert g >= 2*f-bad
            f = g
            C["marked growths"] += 1
        z = R.pos[v]
        records = set()
        for X in masks:
            Y = X ^ (1 << v)
            a,rank = R.T[Y],R.B[z][Y]
            assert a in family
            ell = pop(X >> P.n)
            assert tuple(R.T[X]) == insert(a,rank,len(a)-ell)
            records.add((a,rank))
            C["marked erasures"] += 1
        assert f <= 3*len(records)
        assert len(records) <= sum(len(R.R[z][a]) for a in family)
    C["histories"] += 1


def marker(W):
    for v in range(W.n):
        c = W.pos[v]
        for g in range(W.n+1):
            for w in range(W.n+1):
                codes = {}
                for X,a in enumerate(W.T):
                    Y = X | (1 << v)
                    flag = int(X != Y)
                    rank = pop(Y & ((1 << v)-1))
                    offset = W.B[g][X]-W.B[c][X]
                    key = W.T[Y],W.B[w][Y],rank,flag,offset
                    val = a,W.B[g][X],W.B[w][X]
                    assert codes.setdefault(key,val) == val
                    assert W.T[Y].index(rank)+offset == W.B[g][X]
                    assert W.B[w][Y]-flag*int(c < w) == W.B[w][X]
                    C["two-rank codes"] += 1


def circular(p,x,y):
    a = abs(p.index(x)-p.index(y))
    return min(a,len(p)-a)


def bands():
    # The chosen final word determines all intermediate circles.
    for p in permutations(range(7)):
        rows = [tuple(x for x in p if x < i) for i in range(8)]
        for b in (1,2,3):
            n = 7-b
            for x in range(n):
                for y in range(n-b,n):
                    for z in range(n,7):
                        l = circular(rows[n],x,y)
                        r = circular(p,x,z)
                        born = circular(rows[z+1],y,z)
                        assert born <= circular(p,y,z) <= l+b+r
                        assert z-y+born <= 2*max(l,r)+3*b
                        C["disjoint band checks"] += 1


if __name__ == "__main__":
    assert __debug__
    for n in range(1,6):
        for p in permutations(range(n)):
            P = Row(p)
            marker(P)
            for h in range(n+1):
                q = p[:h]+(n,)+p[h:]
                Q = Row(q)
                for g in range(n+2):
                    R = Row(q[:g]+(n+1,)+q[g:])
                    history(P,Q,R)
    bands()
    for k in sorted(C):
        print(k,C[k])
