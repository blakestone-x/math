"""Exact tests for the raw-moment obstruction. Run with assertions enabled."""
from itertools import combinations, product
from random import Random
from collections import Counter
from hashlib import sha256


def blocks(d):
    b = 2*((3**d+4)//4)
    u = '10'*(b//2)
    j = {sum(3**i for i in range(d) if (mask >> i)&1) for mask in range(1<<d)}
    assert len(j) == 1<<d and max(j) < b
    v = ''.join(str(int(bit) ^ int(i in j)) for i,bit in enumerate(u))
    return u, v, max(j)


def moments(x,d):
    return tuple(sum(i**r for i,v in enumerate(x) if v=='1') for r in range(d+1))


def small_tests():
    checks = 0
    for d in range(1,8):
        u,v,_ = blocks(d)
        assert moments(u,d-1) == moments(v,d-1)
        assert moments(u,d) != moments(v,d)
        for letters in product((u,v),repeat=3):
            s = '10'+'1010'.join(letters)
            assert moments('01110'+s,d) == moments('011'+s+'10',d)
            checks += 1
    assert blocks(2)[:2] == ('101010','011100')
    print("Moment tests",checks,"orders 1 to 7")

    # Exhaust all two-block words. For every selected letter in each
    # interval the comparison to a later letter has exactly one fair source.
    events = 0
    for d in (1,2,3):
        u,v,last = blocks(d)
        b = len(u)
        words = [a+'10'+c+'10'+t for a,c in product((u,v),repeat=2)
                 for t in ('00','01','10','11')]
        n = len(words[0])
        selected = (last,b+2+last,n-2,n-1)
        for i,j in combinations(range(n),2):
            for width in range(1,n-j+1):
                src = [r for r in selected if i<=r<i+width]
                count = sum(all(x[r]==x[r+j-i] for r in src) for x in words)
                assert (count << len(src)) == len(words)
                events += 1
    print("Exhaustive selected-position probabilities",events)


def instance():
    d,L,n,A = 3,5,4096,2
    Q = A+1
    p = 2
    D = (p-1)*(Q-1)*(2+2)
    u,v,last = blocks(d)
    b = len(u)
    k = 4*L+2+b*(D+(Q*n*n-1).bit_length()+3)
    R = (k-4*L-2)//b-1
    t = (k+b-1)//b
    spare = n-2-4*L*Q-(Q-1)*b*t
    assert (Q*n*n<<D) < 1<<R and spare>=0
    rng = Random(159783)
    filler = ''.join(str(rng.getrandbits(1)) for _ in range(spare))
    masks = [rng.getrandbits(n-1) for _ in range(4)]
    def checks(x):
        bits = int(x[::-1],2)
        left = bits >> 1
        a = (bits & (bits >> 411)).bit_count() & 1
        y = masks[0] ^ (masks[1] & bits) ^ (masks[2] & left) ^ (masks[3] & bits & left)
        return a, y.bit_count() & 1

    def build(z):
        words = []
        chosen = []
        gaps = []
        guard = '10'*L
        for i in range(Q):
            gaps.append(sum(map(len,words))+len(guard))
            words.append(guard*2)
            if i<Q-1:
                for j in range(t):
                    chosen.append(sum(map(len,words))+last)
                    words.append((u,v)[z[t*i+j]])
        y = ''.join(words)+filler
        chosen.extend(range(len(y)-spare,len(y)))
        states = [y[:g]+'10'+y[g:] for g in gaps]
        for g in gaps:
            selected = [int(a>=g)*2+a for a in chosen]
            sizes = [0]*(n+1)
            for j in selected:
                sizes[j+1] = 1
            for j in range(n):
                sizes[j+1]+=sizes[j]
            assert min(sizes[j+k]-sizes[j] for j in range(n-k+1))>=R
        return y,gaps,states

    assert len(set(build([0]*((Q-1)*t))[2])) == 1
    for trial in range(1,2001):
        y,gaps,states = build([rng.getrandbits(1) for _ in range((Q-1)*t)])
        if len({checks(x) for x in states})==1:
            break
    else:
        raise AssertionError('Recorded witness was not reproduced')
    assert len(y)==n-2 and len(set(states))==Q
    for x,g in zip(states,gaps):
        assert len(x)==n and x[g:g+2]=='10' and x[:g]+x[g+2:]==y
        assert len({x[j:j+k] for j in range(n-k+1)}) == n-k+1
        assert moments(x,d) == moments(states[0],d)
        for w in range(1,L+1):
            def spectrum(s):
                return Counter(s[j:j+w] for j in range(n-w+1))
            assert spectrum(x)==spectrum(states[0])
    # Exact next moment can distinguish these states.
    assert len({moments(x,d+1)[-1] for x in states}) == Q
    for colors in product(range(A),repeat=Q):
        assert len({(c,checks(x)) for c,x in zip(colors,states)})<Q
    print("Finite instance n",n,"Q",Q,"d",d,"D",D,"k",k,"R",R,"L",L)
    print("Trial",trial,"gaps",gaps,"common checks",checks(states[0]))
    print("Exact moments",moments(states[0],d))
    print("Distinct windows per state",n-k+1,"colour assignments",A**Q)
    print("SHA256 of common output",sha256(y.encode('ascii')).hexdigest())


if __name__=='__main__':
    assert __debug__
    small_tests()
    instance()
