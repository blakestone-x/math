"""Independent edge-rooted tree recursion for the multiplicity hierarchy.
No imports or data from the two supplied enumerators. Python 3, integer only.
"""
from functools import cache
from itertools import permutations, combinations, product
from collections import Counter
import sys


@cache
def words(D):
    """Positions of letter occurrences. Both first and last increase with letter."""
    def visit(i, available, cap):
        if i==len(D):
            yield ()
            return
        if max(available)<=cap:
            return
        for tail in combinations(available[1:],D[i]-1):
            here=(available[0],)+tail
            if here[-1]<=cap:
                continue
            rest=tuple(x for x in available if x not in here)
            for order in visit(i+1,rest,here[-1]):
                yield (here,)+order
    return tuple(visit(0,tuple(range(sum(D))),-1))


@cache
def children(b):
    """Children in order of first appearance, (slots, descendant cost)."""
    if not b: return ((),)
    return tuple(((q,t),)+rest
                 for q in range(2,b+2) for t in range(b-q+2)
                 for rest in children(b+1-q-t))


@cache
def cross(q,t):
    """Permute a child message into the parent occurrence order on this edge."""
    out=Counter()
    for (a,message),freq in branch(q,t).items():
        for shuffled in permutations(message):
            out[a,shuffled]+=freq
    return out


def before(positions,vectors,root,direction):
    """For each root occurrence: weighted ordered choices strictly preceding it.
    direction=-1 applies this rule right-to-left to the suffix."""
    used=[(-1,1)] if direction==1 else [(sum(map(len,positions)),1)]
    for j in range(0 if direction==1 else len(positions)-1,root,direction):
        used=[(t,w*sum(v for s,v in used if direction*(t-s)>0))
              for t,w in zip(positions[j],vectors[j])]
    return [sum(v for s,v in used if direction*(t-s)>0) for t in positions[root]]


@cache
def branch(q,b):
    """Distribution of vectors of choice counts at one end of a q-slot root.
    b excludes the root edge cost, and subtree edges are counted separately."""
    result=Counter()
    for child in children(b):
        for selection in product(*(cross(*x).items() for x in child)):
            n=0
            weight=1
            messages=[]
            for (a,vector),f in selection:
                n+=1+a
                weight*=f
                messages.append(vector)
            for root in range(len(child)+1):
                V=messages[:root]+[(1,)*q]+messages[root:]
                D=tuple(map(len,V))
                for word in words(D):
                    left=before(word,V,root,1)
                    right=before(word,V,root,-1)
                    msg=tuple(x*y for x,y in zip(left,right))
                    assert len(msg)==q and min(msg)>0
                    result[n,msg]+=weight
    return result


def allweights(b):
    records=Counter()
    for q in range(2,b+2):
        for t in range(b+2-q):
            x=branch(q,t)
            y=cross(q,b+1-q-t)
            for ((a,V),c),((z,W),f) in product(x.items(),y.items()):
                d=sum(i*j for i,j in zip(V,W))
                assert 2<=d<=2**b
                records[1+a+z,d]+=c*f*d
    total=Counter()
    for (a,d),mass in records.items():
        assert mass%a==0
        total[d]+=mass//a
    return total


if __name__=='__main__':
    for b in range(1,1+int(sys.argv[1] if len(sys.argv)>1 else 6)):
        w=allweights(b)
        print('b',b,'d:weight',','.join(str(k)+':'+str(w[k]) for k in sorted(w)), flush=True)
