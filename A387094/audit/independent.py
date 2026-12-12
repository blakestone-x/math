"""Bit-set audit of A387094. Use Python 3.10 or later."""
from hashlib import sha256
from math import gcd


def masks(limit):
    # Row v contains the integers sharing a prime factor with v.
    adj = [0] * (limit+1)
    factors = [[] for _ in adj]
    for p in range(2,limit+1):
        if not adj[p]:
            row = sum(1 << u for u in range(p,limit+1,p))
            for u in range(p,limit+1,p):
                adj[u] |= row
                factors[u].append(p)
    return adj,factors


def low(mask):
    if not mask:
        raise ArithmeticError("Finite universe exhausted")
    return (mask & -mask).bit_length()-1


def pairs(U,used,v,n):
    adj,fac = U
    unused = ((1 << len(adj))-2) ^ sum(1 << u for u in used)
    bound = {}
    for _ in range(n):
        cand = unused & adj[v] & -(2 << v)
        while True:
            x = low(cand)
            eligible = unused & adj[x] & ((1 << x)-1)
            if eligible:
                break
            cand &= cand-1
        w = low(eligible)
        assert 1 < w < x and v < x and gcd(v,x)>1 and gcd(x,w)>1
        # Any later valley divisible by a factor p of this peak must
        # exceed this valley, even if the later peak is not a multiple.
        assert all(bound.get(p,0)<w for p in fac[w])
        for p in fac[x]:
            bound[p] = max(w,bound.get(p,0))
        # Two larger unused multiples of p give a witness and a peak.
        for p in fac[v]:
            bigger = unused & adj[p] & -(2 << v)
            if bigger.bit_count() >= 2:
                assert x <= low(bigger & (bigger-1))
        unused ^= (1 << w) | (1 << x)
        yield x,w
        v = w


def main():
    if not __debug__:
        raise RuntimeError("Run with assertions enabled")
    # The minimum below the finite bound is the global minimum
    # because each possible witness is smaller still.
    U = masks(16000)
    a = [1,4,2]
    for x,w in pairs(U,set(a),2,4999):
        a.extend((x,w))
    raw = ''.join(f'{i} {v}\n' for i,v in enumerate(a,1)).encode('ascii')
    h = sha256(raw).hexdigest()
    assert len(raw)==98418 and h=='dbde4f66b7f05e0bbe03b6ee64b1c1343c77c9a64a765ee266e25bc6707bc5d8'
    print(f'{len(a)} terms match the OEIS pointer, {len(raw)} bytes.')
    print(h)
    U = masks(512)
    adj = U[0]
    for i in range(1,len(adj)):
        assert adj[i]==sum(1 << t for t in range(1,len(adj)) if gcd(i,t)>1)
    count=0
    for m in range(1,2**11):
        used = {1} | {i+2 for i in range(11) if m >> i & 1}
        for v in used-{1}:
            for x,w in pairs(U,used,v,16):
                pass
            count+=1
    print(f'{count} initial states, 16 pairs apiece. Order and witness bounds hold.')
    # The proof compares a later valley with an earlier one via a
    # shared factor of the earlier peak. A naive variant fails.
    for i in range(1,len(a)-3,2):
        if gcd(a[i],a[i+2])>1 and a[i+1]>a[i+3]:
            print('Repeated peak factor with descending valleys:', *a[i:i+4])
            break
    else:
        raise AssertionError('No counterexample to the naive order test')


if __name__=='__main__':
    main()
