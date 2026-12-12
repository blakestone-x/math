"""Check exact counts of triple witnesses, marks and contractions by literal
enumeration through n=7. Use standard Python 3.9+, assertions enabled."""
from collections import Counter,defaultdict
from fractions import Fraction as Q
from itertools import permutations
from math import factorial as fac,comb


def rank(vals):
    idx={v:j for j,v in enumerate(sorted(vals))}
    return tuple(idx[v] for v in vals)


def main():
    U = {}
    rank_unique = Counter()
    stats = Counter()
    for n in range(1,8):
        witnesses = Counter()
        threes = Counter()
        indices = [tuple(i for i in range(n) if mask>>i&1) for mask in range(1<<n)]
        for pi in permutations(range(n)):
            groups = defaultdict(list)
            for mask,pos in enumerate(indices):
                groups[rank([pi[i] for i in pos])].append(mask)
            where={}
            unique=[]
            supports=[]
            triples=[]
            for i in range(n):
                for j in range(i+1,n):
                    lo,hi=sorted((pi[i],pi[j]))
                    support=sum(1<<z for z in range(n) if i<=z<=j or lo<=pi[z]<=hi)
                    assert len(indices[support]) >= 1+max(j-i,hi-lo)
                    supports.append((1<<i,1<<j,support))
                if i+2<n and max(pi[i:i+3])-min(pi[i:i+3])==2:
                    triples.append(i)
            for key,row in groups.items():
                for mask in row:
                    where[mask]=row
                    k=len(key)
                    stats['masks']+=1
                    bond=any(abs(x-y)==1 for x,y in zip(key,key[1:]))
                    active=False
                    actual_bond=False
                    for l,r,S in supports:
                        seen=mask&S
                        if seen==(l|r):
                            actual_bond=True
                        if seen in (l,r):
                            active=True
                            assert (mask^l^r) in row
                    assert actual_bond == bond
                    assert not active or len(row)>1
                    if not bond and not active and len(row)>1:
                        stats['finite nonlocal misses without bond']+=1
                    if not bond and len(row)==1:
                        rank_unique[n,k]+=1
                        unique.append(mask)
                    if len(row)==3:
                        threes[k]+=1
            U[pi]=tuple(unique)
            used=set()
            for i in triples:
                T=7<<i
                # Keep the leftmost slot as representative, then lift by
                # substituting each of the three possible selected positions.
                contracted=rank(pi[:i+1]+pi[i+3:])
                stats['consecutive triples']+=1
                if any(0<abs(i-j)<3 for j in triples):
                    stats['triples overlapping an additional block']+=1
                for m in U[contracted]:
                    if not (m>>i&1):
                        continue
                    core=(m&((1<<i)-1)) | ((m>>(i+1))<<(i+3))
                    choices={core|(1<<(i+j)) for j in range(3)}
                    for M in choices:
                        assert set(where[M])==choices
                        assert M not in used
                        used.add(M)
                        a,b,c=where[M]
                        assert ((a|b|c)^(a&b&c))==T
                        k=len(indices[M])
                        witnesses[k]+=1
                        stats['favorable triple masks']+=1
            stats['hosts']+=1
        for k in range(1,n-1):
            denominator=fac(n)*comb(n,k)
            U0=Q(rank_unique[n-2,k],fac(n-2)*comb(n-2,k))
            rhs=k*comb(n-k,2)*Q(36,n*n*(n-1)*(n-1))*U0
            assert Q(witnesses[k],denominator)==rhs
            assert threes[k]>=witnesses[k]
            stats['layer checks']+=1
        print("n",n,"M=3",sum(threes.values()),"witnessed",sum(witnesses.values()))
    assert stats['triples overlapping an additional block']>0
    assert stats['finite nonlocal misses without bond']>0
    for key,value in sorted(stats.items()):
        print(key,value)


if __name__=="__main__":
    assert __debug__
    main()
