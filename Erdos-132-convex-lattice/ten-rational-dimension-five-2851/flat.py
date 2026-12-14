"""2851: five-dimensional directions; population bounds and missing flats."""
from collections import Counter, defaultdict
from itertools import combinations, combinations_with_replacement, product


def cases(C):
    # Basis low bits 1,2,4 in the odd subspace.
    # The four singleton colors on the missing two-flat in this order:
    M = (3, 5, 6, 7)
    sigma = 7
    ym = (M[0] ^ M[1], M[0] ^ M[2])
    Y = defaultdict(list)
    # Each two-flat carries four colors (a, b, c, sigma ^ a ^ b ^ c).
    for a,b,c in product(C, repeat=3):
        if sigma ^ a ^ b ^ c in C:
            Y[a ^ b, a ^ c].append(a)

    def add(y, z):
        return (y[0] ^ z[0], y[1] ^ z[1])

    counts = Counter()
    for y0 in Y:
        if 0 not in Y[y0]:
            continue
        Z = sorted(y for y in Y if add(add(y,ym),y0) in Y)
        for p,q in combinations_with_replacement(Z,2):
            r = add(add(p,q),ym)
            if r < q or r not in Z:
                continue
            L = (y0, p, q, add(add(p,q),y0), r, add(add(p,r),y0),
                 add(add(q,r),y0), ym)
            counts['types'] += 1
            for v in product(*(Y[y] for y in L[1:6])):
                a = M[0]
                for t in v:
                    a ^= t
                if a not in Y[L[6]]:
                    continue
                counts['tables'] += 1
                g = tuple(t for b,(x,y) in zip((0,)+v+(a,M[0]),L)
                          for t in (b,b^x,b^y,b^x^y^sigma))
                freq = Counter(g)
                if set(freq)!=set(C)|set(M) or any(freq[i]%2!=(i<8) for i in freq):
                    continue
                counts['parity'] += 1
                if any(len({a^b for a,b in combinations([i for i,c in enumerate(g) if c==k],2)})
                       < freq[k]*(freq[k]-1)//2 for k in C if k):
                    continue
                raise AssertionError(("surviving table",C,g))
    return counts


def mul8(a,b):
    z = 0
    while b:
        if b & 1:
            z ^= a
        a <<= 1
        if a & 8:
            a ^= 11
        b >>= 1
    return z


def fibers():
    for j in range(1,8):
        assert {mul8(i,j) for i in range(8)}==set(range(8))
    def split(a):
        return mul8(a&7,a>>3)
    def anisotropic(a):
        x,y = a&7, a>>3
        return mul8(x,x)^mul8(x,y)^mul8(y,y)
    print("form mask color size contains-triangle diagonal-colors")
    for h in (2,18,0):
        if h:
            H = [i for i in range(64) if (h&i).bit_count()%2==0]
            Q = split
        else:
            H = list(range(32))
            Q = anisotropic
        for c in range(1,8):
            F = [x for x in H if Q(x)==c]
            triangle = any(a^b in F for a,b in combinations(F,2))
            values = sorted(Q(a^b) for a,b in combinations(F,2))
            if len(F)>3:
                values = sorted(set(values))
            print('split' if h else 'anisotropic',h,c,len(F),int(triangle),*values)


def sizes():
    for m,j in ((3,3),(5,4),(7,4),(9,5)):
        low = 17
        for s in range(17):
            for d in range(17-s):
                for g in range(17-s-d):
                    for big in range(3*g,m*g+1):
                        if (s+2*d+big>=21 and
                                j*(s+1)+(j-1)*big <= s*(s-1)//2):
                            low = min(low,s+d+g)
        print('minimum at cap',m,'and required count',j,low)
        assert low>=15


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError("enable assertions")
    fibers()
    sizes()
    for w in (4,5):
        if w==4:
            R = [(8,8+a,8+b) for a,b in combinations(range(1,8),2)]
        else:
            R = [(8,16,24+a) for a in range(8)]
        totals = Counter()
        for E in R:
            totals += cases((0,1,2,4)+E)
        print('w',w,'lists',len(R),'types tables parity sidon',
              totals['types'],totals['tables'],totals['parity'],0)
