"""Recount every bound by reverse decimal carries on j-1 for B-j."""
from verify import options, band, pairs, L, K, U, A, X


def reverse_count(length, words, deleted):
    # Count offsets 0 <= u=j-1 < length. At the end consume the prefix 9.
    acceptable = tuple(d for d in range(10) if d not in deleted)
    nxt = {d: tuple(k for k in acceptable
                    if not (k==7 and d) and (d,k) not in words)
           for d in range(10)}
    # f[d] = count of arbitrary lower positions after digit d.
    # g[d] = count restricted to values below the low part of length.
    f = [1]*10
    g = [0]*10
    for top in map(int, reversed(str(length).zfill(23))):
        nf = [0]*10
        ng = [0]*10
        for d in range(10):
            for k in nxt[d]:
                nf[d] += f[k]
                if 9-k<top:
                    ng[d] += f[k]
                elif 9-k==top:
                    ng[d] += g[k]
        f,g = nf,ng
    return g[9]


def main():
    n = 0
    for deleted,expected in [((),A),((8,),X)]:
        assert reverse_count(L,(),deleted)==expected
    for case in ('five','singleton','extra'):
        for D,P,O in options(case):
            words = pairs(D)+P
            got = band(words,O)
            for i,deleted in enumerate((O,O+(8,))):
                independent = (reverse_count(L,words,deleted)
                               -reverse_count(100,words,deleted))
                assert independent==got[i]
                assert (A-82,X-65)[i]-independent >= (K,U)[i]
                n+=1
    print('reverse-complement comparisons',n)


if __name__=='__main__':
    if not __debug__:
        raise RuntimeError('enable assertions')
    main()
