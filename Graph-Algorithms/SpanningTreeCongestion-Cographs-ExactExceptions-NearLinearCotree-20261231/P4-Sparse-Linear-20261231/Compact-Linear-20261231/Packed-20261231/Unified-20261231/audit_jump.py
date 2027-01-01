"""Independent matching on floor costs and packet transcript comparison."""
import sys
from collections import Counter
from itertools import chain, islice, groupby
from audit_dyadic import shapes, code, bad_encodings, difficult, result
from verify_packed import graph, oracle


def attacks():
    for m in [2, 3, 4, 7, 8, 15, 16, 31, 32]:
        u = ('U',)+((),)*m
        v = ('J',)+((),)*m
        yield ('J', u, ('U',)+((),)*(m+1))
        yield ('J', v, u)
        yield ('F', m, v)
        yield ('T', m, u)
        t = ('U', (), ())
        for j in range(m):
            t = (('U','J')[j%2], t, ('U', (), ()))
        yield ('J', t, u)
        yield ('J', u, t)


def main(exe, ref, n, extra):
    assert __debug__
    it = chain((t for row in shapes(int(n)) for t in row), bad_encodings(), attacks(),
               (difficult(i) for i in range(int(extra))))
    cases = probes = initial = early = old = ticks = slots = forks = splits = 0
    deltas = Counter()
    while batch := list(islice(it, 64)):
        words = list(map(code, batch))
        val = result([exe], ['JUMP '+w for w in words])
        via = result([exe], ['PACKET '+w for w in words])
        prior = result([ref], ['SHORT '+w for w in words])
        for t, w, z, a, b in zip(batch, words, val, via, prior, strict=True):
            G = graph(t)
            N = len(G)
            d = list(map(len, G))
            p, jump, nodes, *data = z.split()
            p, jump, nodes = map(int, (p, jump, nodes))
            assert 1 <= nodes <= 2*N-1
            initial += nodes
            splits += w.split().count("J")+w.split().count("U")
            early += jump
            assert p == int(a.split()[0]) == int(b.split()[2]), (w,z,a,b)
            assert oracle(G,d,p) and (p == 0 or not oracle(G,d,p-1)), (w,z,d)
            s = [list(map(int,r.split(','))) for r in a.split()[1:]]
            e = [list(map(int,r.split(','))) for r in b.split()[5:]]
            assert [(j,k,y) for j,k,y,*_ in s] == [(j,k,int(r[-1]>0)) for j,k,*r in e]
            old += len(s)
            probes += len(data)
            assert len(data) <= 2*(N.bit_length()+1)
            target = p
            for j, group in groupby((list(map(int,r.split(','))) for r in data),lambda r:r[0]):
                group = list(group)
                assert 1 <= len(group) <= 2
                D = [x >> j for x in d]
                low = group[0][1]
                assert low % 2 == 0
                for i, (_,k,y,c,f,u) in enumerate(group):
                    assert k == low+i and y == oracle(G,D,k), (w,z,D)
                    assert f <= (nodes-1)//2 and c <= (nodes+1)//2
                    ticks += u
                    slots += c
                    forks += f
                delta = 0 if group[0][2] else 1 if group[-1][2] else 2
                assert (len(group)==1) == bool(group[0][2])
                assert low+delta == target and oracle(G,D,target)
                assert not target or not oracle(G,D,target-1)
                deltas[delta] += 1
                target = low//2
            cases += 1
    print('inputs', cases, 'packet probes', old, 'floor probes', probes, 'root shortcuts', early)
    print('split nodes', splits, 'initial compressed forks', (initial-cases)//2)
    print('queried slots',slots,'fork visits',forks,'packed cursor ticks',ticks)
    print('steps at offsets 0,1,2', *(deltas[i] for i in range(3)))
    for m in [16,64,256,1024,4096]:
        k = 'V' + ' V J'*(m-1)
        assert result([exe],['JUMP '+k]) == ['0 1 1']
    print('cliques through 4096 in geometric sample, one root slot, zero probes')
    print('PASS')


if __name__ == '__main__':
    main(*sys.argv[1:])
