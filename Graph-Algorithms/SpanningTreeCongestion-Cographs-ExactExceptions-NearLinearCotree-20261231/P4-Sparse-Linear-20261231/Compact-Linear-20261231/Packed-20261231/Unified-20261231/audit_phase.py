"""Independently check all price changes, decisions and the two obstructions."""
import sys
from collections import Counter
from itertools import chain, groupby, islice
from audit_dyadic import result, shapes, code, bad_encodings, difficult
from audit_jump import attacks
from verify_packed import graph, oracle


def iso(n):
    return ('U',)+((),)*n


def bush(r):
    side = ('T',2,None)
    return ('J',iso(2**(r+2)-2),('U',)+(side,)*(2**r) if r else side)


def zig(r):
    t = ('J',iso(3),iso(2**r+3))
    for _ in range(2**r):
        t = ('J',iso(3),('U',iso(3),t))
    return t


def stress(r):
    return ('J',iso(3),('U',(),zig(r)))


def parse(line):
    p, q, pivot, rebuild, fixed, visits, size, moves, *data = line.split()
    a = list(map(int,(p,q,pivot,rebuild,fixed,visits,size)))
    return (*a,list(map(int,moves[1:])),[list(map(int,z.split(','))) for z in data])


def main(exe, n, extra):
    assert __debug__
    it = chain((t for row in shapes(int(n)) for t in row), bad_encodings(), attacks(),
               (difficult(i) for i in range(int(extra))),
               (f(i) for f in (bush,zig,stress) for i in range(5)))
    cases = probes = pivots = up = plain = changed = tested = 0
    offsets = Counter()
    while batch := list(islice(it, 48)):
        src = ['PHASE '+code(t) for t in batch]
        for t, word, line in zip(batch,src,result([exe],src),strict=True):
            p,q,pivot,vis,fixed,reads,size,path,data = parse(line)
            G = graph(t)
            N = len(G)
            assert p == q and (not pivot or p == N), (word,line)
            assert reads == sum(c+f for j,k,y,c,f,u in data) <= 2*(vis+size)
            assert len(data) <= 2*(N.bit_length()+2)
            assert vis <= (N.bit_length()+1)*size
            assert size <= 2*N-1 and len(path)<=N.bit_length()+1
            D = list(map(len,G))
            assert oracle(G,D,p) and (not p or not oracle(G,D,p-1)), (word,line)
            target = p
            count = 0
            for j, group in groupby(data, lambda a:a[0]):
                group = list(group)
                assert j == count and 1 <= len(group) <= 2
                low = group[0][1]
                for i,(_,k,y,c,f,u) in enumerate(group):
                    assert k == low+i and y == oracle(G,D,k), (word,line,j,D,k,y)
                assert len(group)==(1 if group[0][2] else 2)
                delta = 0 if group[0][2] else 1 if group[-1][2] else 2
                assert target == low+delta
                offsets[delta] += 1
                if j < len(path):
                    D = [(a+path[j])//2 for a in D]
                    # Ceiling can truncate the lower endpoint at zero.
                    guesses = [i for i in range(low//2, low//2+2)
                               if max(0,2*i-2*path[j])==low]
                    good = [i for i in guesses if oracle(G,D,i) and
                            (not i or not oracle(G,D,i-1))]
                    assert len(good) == 1, (word,line,j,D,good)
                    target = good[0]
                count += 1
            assert count == len(path) or count == len(path)+1
            cases += 1
            probes += len(data)
            pivots += pivot
            up += sum(path)
            tested += len(path)
            plain += fixed
            changed += vis
    print('cases',cases,'phase probes',probes,'certified root pivots',pivots)
    print('ceiling choices',up,'out of',tested,'refinements')
    print('refinement offsets',*(offsets[i] for i in range(3)))
    print('input record visits before pivot, floor',plain,'phase',changed)
    print('r  family  N  fixed  phase  pivot  pair-limit')
    for r in range(6):
        for f in (bush,zig,stress):
            t = f(r)
            n = len(graph(t))
            p,q,piv,vis,fixed,*_ = parse(result([exe],['PHASE '+code(t)])[0])
            print(r,f.__name__,n,fixed,vis,piv,p)
            if f == bush:
                assert fixed >= (r+2)*(2*2**r+1)
                assert vis <= 2*(2**r-1)+3+3*n.bit_length()
            elif f == zig:
                assert piv and p == q == n
            else:
                assert not piv and n == 7*2**r+10 and vis >= r*(4*2**r+7)
    print('PASS')


if __name__ == '__main__':
    main(*sys.argv[1:])
