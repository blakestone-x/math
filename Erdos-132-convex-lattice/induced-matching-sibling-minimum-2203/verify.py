"""Finite stress tests, not used for completeness of the analytic proof.

Enumerate graphs on labeled vertices in strictly convex position whose
disjoint edge pairs cross.  Check the adjacent-blocker inequality,
the equilateral obstruction graph list and numerical inequalities.
The graphs need not be realizable as diameter graphs.
"""
from fractions import Fraction as F
from itertools import combinations
from collections import Counter

# Scalar bounds. Verify the factorization in Q(sqrt(3))[x] by
# interpolation at seven integer points, comparing rational pairs.
lo=F(173205,100000)
assert lo**2<3
D=F(11548,10000)
m=F(18,100)
assert D*D>F(4,3) and m*m+lo*m>F(1,3)
assert D*D<F(117,100)**2*(1-m*m/4)
assert lo-3*m/2>F(146,100)
assert lo-3*m>D
X=2*m
assert 2*X**2-5*X-5+4*lo>0
for x in range(7):
    # a_x = c + sqrt(3)/2
    c=F(x*x-x,4)
    rational=4*c*c+3+2*x*(1-x*x)*c+x**4-x*x-3
    radical=4*c+x*(1-x*x)
    scale=F(x*x*(1-x),4)
    assert rational==scale*(2*x*x-5*x-5)
    assert radical==4*scale
print('Scale guards and proper containment identity: OK')

def crossing(e,f):
    a,b=e
    c,d=f
    return a<c<b<d or c<a<d<b

def audit(n):
    vertices=range(n)
    pairs=list(combinations(vertices,2))
    masks={(i,j):(1<<i)|(1<<j) for i,j in pairs}
    legal={e:[f for f in pairs if e<f
              and (masks[e]&masks[f] or crossing(e,f))] for e in pairs}
    adj=[0]*n
    stats=Counter()

    def test(E):
        stats['graphs']+=1
        # An induced 2-matching is a pair of edges with disjoint
        # endpoints and no adjacency across them.
        avoid=[adj[i]|adj[j] for i,j in E]
        match2=[(r,s) for r,s in combinations(range(len(E)),2)
                if not (avoid[r]&masks[E[s]])]
        if not match2:
            return
        stats['ind2+']+=1
        triples=[(r,s,t) for r,s in match2 for t in range(s+1,len(E))
                 if not ((avoid[r]|avoid[s])&masks[E[t]])]
        if triples:
            stats['ind3+']+=1
        for v in vertices:
            assert sum(adj[w].bit_count()>=2 for w in vertices if adj[v]>>w&1)<=2
        for v,w in E:
            assert not adj[v]&adj[w]
            for indices in triples:
                assert any(not masks[E[t]]&(adj[v]|adj[w]) for t in indices)
                stats['adjacent']+=1
        for p,t in pairs:
            if adj[p]>>t&1 or not (adj[p] and adj[t]):
                continue
            exterior=[masks[e] for e in E if not masks[e]&masks[p,t]]
            if any(not g&adj[p] or not g&adj[t] for g in exterior):
                continue
            assert not triples
            common=adj[p]&adj[t]
            assert common.bit_count()<=1
            bridges=[g for g in exterior if not g&common]
            assert len(bridges)<=1
            if bridges:
                assert all(adj[v].bit_count()==2 for v in vertices if bridges[0]>>v&1)
            high=masks[p,t]|common|(bridges[0] if bridges else 0)
            for v in vertices:
                if not high>>v&1:
                    assert adj[v].bit_count()<=1
                    assert not adj[v]&~(masks[p,t]|common)
            kind=1+bool(common)+2*bool(bridges)
            stats['case'+str(kind)]+=1

    def rec(E,candidates):
        test(E)
        for k,e in enumerate(candidates):
            i,j=e
            adj[i]|=1<<j
            adj[j]|=1<<i
            rec(E+[e],[f for f in candidates[k+1:] if f in legal[e]])
            adj[i]^=1<<j
            adj[j]^=1<<i
    rec([],pairs)
    return stats

total=Counter()
keys=['graphs','ind2+','ind3+','adjacent','case1','case2','case3','case4']
print('n',*keys)
for n in range(4,11):
    result=audit(n)
    print(n,*(result[k] for k in keys))
    total.update(result)
assert all(total[k]>0 for k in keys)
print('Total',*(total[k] for k in keys))
