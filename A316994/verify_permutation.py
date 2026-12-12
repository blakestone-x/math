"""Finite consistency checks only, not a proof of the A316994 limit argument."""
from fractions import Fraction
from math import gcd
from itertools import permutations

def word(x):
    return format(x, 'b')

def greedy(start, count):
    seq = list(start)
    seen = set(seq)
    S = sum(seq)
    while len(seq) < count:
        assert len(seq) == 1 or S not in seen
        x = next(x for x in range(1, S + 1)
                 if x not in seen and word(x) in word(S + x))
        seq.append(x)
        seen.add(x)
        S += x
    return seq

def D(d):
    return (1 << d) - 1

def odd(q):
    return q // (q & -q)

def run():
    if not __debug__:
        raise RuntimeError("This replay requires Python assertions.")
    # Terms displayed in the OEIS entry, offset 1.
    expected = [2,1,3,5,10,4,8,11,6,7,18,24,14,16,42,43,12,13,15,36,
                9,19,20,17,23,25,21,28,22,26,33,35,37,29,40,34,27,
                30,50,46,31,41,54,65,70,32,76,39,81,69,45,47,48,103,
                53,51,49,52,56,55,57,135,121,73,59,38,58]
    assert greedy([2],len(expected)) == expected
    starts = list(permutations(range(1,9), 2)) + list(permutations(range(1,9), 3))
    for start in starts:
        seq = greedy(start,128)
        assert len(set(seq)) == len(seq)
    print('OEIS terms matched:', len(expected), '; arbitrary starts tested to length 128:', len(starts))

    # The word/zero condition guarantees the occurrence survives the addition.
    count = 0
    for k in range(1,65):
        b = k.bit_length()
        for gap in range(b, b+5):
            p = 1 << gap
            for head in (0,1,3,5,17):
                for low in set((0,1,p-k,p-1,p//2)):
                    S = ((head << (b+1)) + 2*k)*p + low
                    assert ((S+k) >> (gap+1)) % (1<<b) == k
                    assert word(k) in word(S+k)
                    count += 1
    print('Buffered word additions:', count)

    prefix = internal = descent = exceptional = 0
    for S in range(1,4097):
        for d in range(1,S.bit_length()+1):
            z = S // D(d)
            if z:
                assert word(S+z).startswith(word(z))
                prefix += 1
            for H in range(d+1, S.bit_length()):
                U, tail = divmod(S, 1 << H)
                x, v = divmod(tail,D(d))
                if x.bit_length() != H-d:
                    continue
                assert S+x == (U<<H) + (x<<d) + v
                assert (S+x)>>H == U
                assert ((S+x)>>d) % (1<<(H-d)) == x
                assert word(x) in word(S+x)
                internal += 1
                # Try earlier word placements with r=d. W<U whenever
                # x>v, which holds eventually in the limiting argument.
                if x>v:
                    for W in set((0,U-1,U,U+1)):
                        for w in (0,D(d)):
                            earlier=(W<<H)+(x<<d)+w
                            if earlier <= S:
                                assert W<U
                                exceptional += 1
        # Exhaust the decomposition of every occurrence in a resulting sum.
        for r in range(S.bit_length()):
            for length in range(1,S.bit_length()-r+1):
                x=(S>>r) % (1<<length)
                if x.bit_length()!=length:
                    continue
                W=S>>(length+r)
                assert S-x == (W<<(length+r)) + D(r)*x + S%(1<<r)
                if r==0:
                    assert (S-x)%(1<<length)==0
                descent += 1
    print('Legal prefixes:',prefix,'; internal candidates:',internal)
    print('Earlier word decompositions:',descent,'; same-shift checks:',exceptional)

    # Exact examples of rational combinations; the dyadic part is arbitrary.
    count = 0
    for d in (2,3,5,7,11,13,17,19,23,29,31):
        for r in range(1,d):
            for s in range(1,2*d):
                if s==d:
                    continue
                for U in (1,2,3,5,7,23,31,91,127,1023,2047,1000000):
                    R=Fraction(D(s)*13,8)-Fraction(D(r)*17,32)+Fraction(D(r)*D(s)*U,D(d))
                    assert odd(R.denominator)==D(d)//gcd(D(d),U)
                    count += 1
    print('Mersenne cancellations:',count)

    # Arithmetic progression of divided orbit points, with exact modular arithmetic.
    count=0
    for gamma in (Fraction(17,9),Fraction(89,37),Fraction(213,5)):
        for h in range(19):
            for e in range(1,17):
                z=2**h*gamma/D(e)%1
                for t in range(25):
                    assert z==2**(h+e*t)*gamma/D(e)%1
                    z=(z+2**(h+e*t)*gamma)%1
                    count+=1
    print('Divided-orbit increments:',count)

if __name__ == '__main__':
    run()
