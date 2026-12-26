"""Independent leverage checks using integer spanning-tree weights.

By default, test all connected labelled simple graphs of orders 4..6
with minimum degree at least two, excluding cycles. Optional --geng PATH
instead enumerates unlabeled graphs of orders 4..8 with nauty's geng.
"""
from fractions import Fraction
from itertools import combinations
from math import lcm
from subprocess import check_output
import argparse


def determinant(a):
    # Fraction-free elimination. Principal minors examined below are
    # nonnegative (graph Laplacians) so zero pivots need no exchanges.
    b = [row.copy() for row in a]
    last = 1
    for k in range(len(a)-1):
        pivot = b[k][k]
        if pivot == 0:
            return 0
        for i in range(k+1, len(a)):
            for j in range(k+1, len(a)):
                b[i][j] = (pivot*b[i][j]-b[i][k]*b[k][j]) // last
        last = pivot
    return b[-1][-1] if b else 1


def audit(n, edges):
    d = [0]*n
    for u,v in edges:
        d[u] += 1
        d[v] += 1
    if min(d)<2 or max(d)==2:
        return None
    # Merge only shorted edges. Use a common scale on all conductances.
    root = list(range(n))
    data = []
    scale = 1
    for u,v in edges:
        r = d[u]*d[v]-d[u]-d[v]
        if r == 0:
            root = [root[u] if x == root[v] else x for x in root]
        else:
            data.append((u,v,r))
            scale = lcm(scale,r)
    relabel = {v:i for i,v in enumerate(sorted(set(root)))}
    k = len(relabel)-1
    minor = [[0]*k for _ in range(k)]
    triples = [(relabel[root[u]],relabel[root[v]], (scale//r)*d[u]*d[v]) for u,v,r in data]
    def add(i,j,c):
        if i<k:
            minor[i][i] += c
        if j<k:
            minor[j][j] += c
        if i<k and j<k:
            minor[i][j] -= c
            minor[j][i] -= c
    for x in triples:
        add(*x)
    tree = determinant(minor)
    if not tree:
        return None
    mass = (len(edges)-len(triples))*tree
    variance = 0
    for i,j,c in triples:
        add(i,j,-c)
        missing = determinant(minor)
        add(i,j,c)
        assert 0 <= missing <= tree
        variance += missing*(tree-missing)
        mass += tree-missing
    assert mass == (n-1)*tree
    excess = Fraction(variance, tree**2)-Fraction(n,2)+sum(Fraction(1,a) for a in d)-Fraction(1,3)
    assert excess >= 0,(n,edges,excess)
    return excess


def labelled(n):
    edges = list(combinations(range(n),2))
    for m in range(n+1,len(edges)+1):
        yield from combinations(edges,m)


def nauty(geng,n):
    for s in check_output([geng,'-qcd2',str(n)]).splitlines():
        assert s[0]==n+63
        bits = [(b-63)>>j&1 for b in s[1:] for j in range(5,-1,-1)]
        yield [(i,j) for t,(j,i) in zip(bits,((j,i) for j in range(n) for i in range(j))) if t]


if __name__ == '__main__':
    p = argparse.ArgumentParser()
    p.add_argument('--geng')
    g = p.parse_args().geng
    for n in range(4,9 if g else 7):
        graphs = nauty(g,n) if g else labelled(n)
        slacks = [r for e in graphs if (r:=audit(n,e)) is not None]
        print(n,len(slacks),min(slacks),flush=True)
