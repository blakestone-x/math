"""Rooted terminal enumeration via explicit series expansion and integer elimination.

Python 3 + NetworkX. Each support is taken from graph_atlas_g. A support
edge of multiplicity m becomes one direct edge and m-1 distinct length-two
paths. The terminal stub contributes one to the root degree but carries
unit conditional current and contributes zero to the edge expression.
"""
from collections import defaultdict
from fractions import Fraction as F
from itertools import combinations_with_replacement, combinations
from math import factorial, lcm, prod

import networkx as nx


def inverse_num(mat):
    """Return adjugate and determinant by fraction-free Gauss--Jordan.

    Positive definiteness of the grounded Laplacian makes all pivots positive.
    """
    n = len(mat)
    a = [row[:] + [int(i == j) for j in range(n)]
         for i, row in enumerate(mat)]
    prev = 1
    for j in range(n):
        row = a[j]
        pivot = row[j]
        assert pivot > 0
        for i in range(n):
            if i == j:
                continue
            old = a[i]
            coeff = old[j]
            a[i] = [(pivot*y - coeff*z)//prev for y,z in zip(old,row)]
        prev = pivot
    assert all(row[i] == prev for i,row in enumerate(a))
    return [row[n:] for row in a], prev


def explicit_graph(h, edges, multiplicities, root):
    """Move the root to the final vertex after expansion."""
    pairs = list(edges)
    n = h
    for e, (i,j) in enumerate(edges):
        for _ in range(multiplicities[e]-1):
            pairs.extend([(i,n),(j,n)])
            n += 1
    def idx(i):
        return (n-1 if i == root else root if i == n-1 else i)
    pairs = [(idx(i),idx(j)) for i,j in pairs]
    deg = [0]*(n-1)+[1]
    for i,j in pairs:
        deg[i] += 1
        deg[j] += 1
    assert min(deg) >= 2
    # Scale conductances so the whole grounded Laplacian is integral.
    den = [deg[i]*deg[j]-deg[i]-deg[j] for i,j in pairs]
    assert min(den) > 0
    scale = lcm(*den)
    weighted = [(i,j,deg[i]*deg[j]*(scale//d))
                for (i,j),d in zip(pairs,den)]
    return deg,weighted


def enumerate_trees(n, edges):
    """For small instances cross-check currents by weighted rooted trees."""
    counts = [0]*(2*len(edges))
    total = 0
    for indices in combinations(range(len(edges)), n-1):
        adj = [[] for _ in range(n)]
        for e in indices:
            i,j,w = edges[e]
            adj[i].append((j,2*e+1))
            adj[j].append((i,2*e))
        order = [n-1]
        used = set(order)
        dirs = []
        for i in order:
            for j,idx in adj[i]:
                if j not in used:
                    used.add(j)
                    order.append(j)
                    dirs.append(idx)
        if len(used) < n:
            continue
        weight = prod(edges[e][2] for e in indices)
        total += weight
        for idx in dirs:
            counts[idx] += weight
    return total, counts


def score(h, edges, mult, root):
    deg, weighted = explicit_graph(h, edges, mult, root)
    n = len(deg)
    lap = [[0]*n for _ in range(n)]
    for i,j,w in weighted:
        lap[i][i] += w
        lap[j][j] += w
        lap[i][j] -= w
        lap[j][i] -= w
    adj,det = inverse_num([row[:-1] for row in lap[:-1]])
    mat = [row+[0] for row in adj]+[[0]*n]
    total = 0
    directed = []
    for i,j,w in weighted:
        U,V = w*(mat[i][i]-mat[i][j]), w*(mat[j][j]-mat[j][i])
        assert U >= 0 and V >= 0 and U+V <= det
        p = U+V
        total += p*(det-p)+2*U*V
        directed.extend((U,V))
    assert sum(directed) == (n-1)*det
    if h <= 3:
        assert (det,directed) == enumerate_trees(n,weighted)
    return F(total,det**2)-sum(F(d-2,2*d) for d in deg)


def rooted_cases(G,h,limit):
    edges = tuple(sorted(tuple(sorted(e)) for e in G.edges()))
    m = len(edges)
    if 2*(m+limit)+1 < 3*h:
        return
    index = {e:k for k,e in enumerate(edges)}
    # One representative per rooted multigraph. Every isomorphism preserves
    # its underlying simple support and acts on roots and multiplicities.
    matcher = nx.algorithms.isomorphism.GraphMatcher(G,G)
    actions = []
    for mapping in matcher.isomorphisms_iter():
        perm = tuple(mapping[v] for v in range(h))
        action = tuple(index[tuple(sorted((perm[i],perm[j])))] for i,j in edges)
        actions.append((perm,action))
    bridge = [index[tuple(sorted(e))] for e in nx.bridges(G)]
    for ell in range(limit+1):
        if ell < len(bridge) or 2*(m+ell)+1 < 3*h:
            continue
        for extra in combinations_with_replacement(range(m),ell):
            mult = [1]*m
            deg = [G.degree(i) for i in range(h)]
            for e in extra:
                mult[e] += 1
                i,j = edges[e]
                deg[i] += 1
                deg[j] += 1
            if any(mult[e]==1 for e in bridge):
                continue
            if min(deg)<2 or deg.count(2)>1:
                continue
            mt = tuple(mult)
            stab = []
            for perm,action in actions:
                image = tuple(mt[j] for j in action)
                if image<mt:
                    break
                if image==mt:
                    stab.append(perm)
            else:
                roots = [deg.index(2)] if 2 in deg else range(h)
                for r in roots:
                    if min(s[r] for s in stab)!=r:
                        continue
                    aut = sum(s[r]==r for s in stab)
                    assert len(actions)%aut==0 and factorial(h)%aut==0
                    yield ell,edges,mt,r,len(actions)//aut,factorial(h)//aut


def run():
    count = defaultdict(int)
    atlas_count = defaultdict(int)
    labelled = defaultdict(int)
    minimum = {}
    witness = {}
    for G in nx.graph_atlas_g():
        h = len(G)
        if not 2<=h<=7 or not nx.is_connected(G):
            continue
        limit = 0 if h==7 else int(16*(F(7,12)-F(3,40)*h))
        for e,pairs,mult,root,orbit,lab in rooted_cases(G,h,limit):
            value = score(h,pairs,mult,root)
            assert value >= F(5,6), (h,e,pairs,mult,root,value)
            for key in [(h,e),(h,'all'),('all','all')]:
                count[key]+=1
                atlas_count[key]+=orbit
                labelled[key]+=lab
                if key not in minimum or minimum[key]>value:
                    minimum[key]=value
                    witness[key]=(root, [(v,m) for v,m in zip(pairs,mult)])
    print("h excess rooted_isotypes support_label_roots all_labelled exact_minimum")
    for h in range(2,8):
        for e in [*range(7),'all']:
            key = (h,e)
            if count[key]:
                print(h,e,count[key],atlas_count[key],labelled[key],minimum[key])
    key=('all','all')
    print(*key,count[key],atlas_count[key],labelled[key],minimum[key])
    print("Global minimum witness",witness[key])
    for h in range(2,8):
        print("Minimum witness h =",h,witness[h,'all'])


if __name__=='__main__':
    run()
