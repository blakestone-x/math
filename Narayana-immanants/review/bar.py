"""Independent quantum straightening check for the tridiagonal factor formula.

Python 3.10+, no external packages or manuscript imports. All exponents of
the formal Laurent parameter v are integers. A row-major word is a tuple
of (i,j) pairs and the normalized monomial for a word a is v^shift(a) Z^a.
"""
from collections import Counter
from functools import cache
from itertools import combinations_with_replacement, permutations
from math import comb


def require(ok, *data):
    if not ok:
        raise ArithmeticError(*data)


def band(z):
    return abs(z[0] - z[1]) <= 1


def shift(word):
    r, c, e = Counter(), Counter(), Counter()
    for i, j in word:
        r[i] += 1
        c[j] += 1
        e[i, j] += 1
    def pairs(counter):
        return sum(comb(n, 2) for n in counter.values())
    return 2*pairs(e) - pairs(r) - pairs(c)


@cache
def normal(word):
    for pos, (x, y) in enumerate(zip(word, word[1:])):
        if x <= y:
            continue
        i, j = y
        k, l = x
        a, b = word[:pos], word[pos+2:]
        out = Counter()
        for (v, d), t in normal(a + (y, x) + b).items():
            out[v, d - 2*(i == k or j == l)] += t
        if i < k and j < l:
            crossed = ((i, l), (k, j))
            if all(map(band, crossed)):
                for (v, d), t in normal(a + crossed + b).items():
                    out[v, d-2] += t
                    out[v, d+2] -= t
        return {key: val for key, val in out.items() if val}
    return {(word, 0): 1}


@cache
def bar(word):
    out = {}
    for (v, d), t in normal(word[::-1]).items():
        key = (v, d-shift(v)-shift(word))
        out[key] = t
        require(v >= word, word, v)  # counts lex-smaller, word lex-larger
    require(out.pop((word,0)) == 1 and all(k[0] != word for k in out), word)
    return out


@cache
def quantum(word):
    # p - bar(p) is supplied by the already known higher monomials.
    residual = Counter(bar(word))
    result = Counter({(word,0): 1})
    while residual:
        v = min(k[0] for k in residual)
        powers = {d: val for (u,d),val in residual.items() if u == v}
        for d,t in powers.items():
            del residual[v,d]
            require(t == -powers.get(-d,0), word, v, powers)
            if d > 0 and t:
                result[v,d] += t
                for (u,f),a in bar(v).items():
                    residual[u, f-d] += t*a
    return {key: t for key,t in result.items() if t}


def canonical(word):
    out = Counter()
    for (v,d),t in quantum(word).items():
        out[v] += t
    return {key:t for key,t in out.items() if t}


def insertion(word, z):
    pos = word.index(z)
    old = word[:pos] + word[pos+1:]
    i,j = z
    delta = (j-i)*(sum(y==j for x,y in old)-sum(x==i for x,y in old))
    for left in (True,False):
        out = Counter()
        for (v,d),t in quantum(old).items():
            product = (z,)+v if left else v+(z,)
            for (w,e),a in normal(product).items():
                power = d+e+shift(v)-shift(w)+(-delta if left else delta)
                out[w,power] += t*a
        require(quantum(word) == {k:v for k,v in out.items() if v}, word, z, left)


def predicted(word):
    off = tuple(e for e in word if e[0] != e[1])
    diag = Counter(i for i,j in word if i == j)
    out = {off: 1}
    while diag:
        indices = sorted(diag)
        nextp = Counter()
        for cols in permutations(indices):
            factors = tuple(zip(indices, cols))
            if all(map(band, factors)):
                sign = (-1)**sum(x > y for i,x in enumerate(cols) for y in cols[i+1:])
                for key,val in out.items():
                    nextp[tuple(sorted(key+factors))] += sign*val
        out = nextp
        diag = +(diag - Counter(indices))
    return {key:t for key,t in out.items() if t}


def run(n, degree):
    letters = [(i,j) for i in range(n) for j in range(n) if band((i,j))]
    total = 0
    insertions = 0
    for d in range(degree+1):
        normal.cache_clear()
        bar.cache_clear()
        for word in combinations_with_replacement(letters,d):
            a,b = canonical(word), predicted(word)
            require(a == b, word, a, b)
            for z in sorted(set(word)):
                if z[0] != z[1]:
                    insertion(word, z)
                    insertions += 1
            total += 1
    normal.cache_clear()
    bar.cache_clear()
    quantum.cache_clear()
    print(f"{n} by {n} through degree {degree}, {total} band monomials, {2*insertions} insertions", flush=True)


if __name__ == "__main__":
    for n,degree in [(3,7),(4,6),(5,5)]:
        run(n,degree)
    for heights in ((3,1,2,1,2), (2,0,2,1,2), (1,2,0,2,1,2), (2,1,2,1,2,1)):
        word = tuple((i,i) for i,n in enumerate(heights) for _ in range(n))
        require(canonical(word) == predicted(word), heights)
    print("Four additional diagonal tests passed.")
