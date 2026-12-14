"""Diagnostic only: finite word obstructions, not the proof for unbounded h."""
from itertools import combinations
from fractions import Fraction as F

if not __debug__:
    raise RuntimeError("Run with assertions enabled")


def generate(h,letters):
    # Start with a minimum. With at most two distinct adjacent sums the next
    # letter has at most two choices. Count sequences, not necklaces.
    for lo,hi in combinations(range(2*letters-1),2):
        def rec(A):
            if len(A)==h:
                if A[-1] in (lo,hi) and len(set(A))==letters:
                    yield tuple(A),lo
                return
            for s in (lo,hi):
                v=s-A[-1]
                if 0<=v<letters:
                    yield from rec(A+[v])
        yield from rec([0])


def semicircle(A):
    h=len(A)
    for c in (0,1):
        I=[i for i in range(h) if A[i]==c]
        if any(all((i-j)%h%2==0 for i in I) for j in I):
            return True
    return False


def check(h,letters):
    m=h//2
    k=m-1
    N=B=S=T=Z=0
    for A,lo in generate(h,letters):
        N+=1
        if letters==2 and semicircle(A):
            continue
        B+=1
        # Ordinary step indexes, not angular indexes
        end=[2 if A[(2*j-2)%h]+A[(2*j-1)%h]==lo else 1 for j in range(h)]
        cap=lambda j,w: min(end[(j-r)%h] for r in range(k-w+1))
        first=[A[(2*j+1)%h] for j in range(h)]
        # Allow the most favorable value 1 for a binary upper letter;
        # increasing an excess can only worsen the lower constraints.
        if any(first[j]>cap(j,1) for j in range(h)):
            continue
        S+=1
        assert letters==2
        triples=[(A[(2*j+1)%h]+A[(2*j+3)%h],1-A[(2*j+2)%h]) for j in range(h)]
        order=sorted(set(triples))
        for values in combinations(range(3),len(order)):
            second=[values[order.index(x)] for x in triples]
            if any(not max(first[j],first[(j+1)%h])<=second[j]<=cap(j,2)
                   for j in range(h)):
                continue
            T+=1
            assert h%3==0 and all(A[j]==A[(j+3)%h] for j in range(h))
            ranges=[(max(second[j],second[(j+1)%h]),cap(j,3)) for j in range(h)]
            if len(set(ranges))==1 and ranges[0][0]==ranges[0][1]:
                continue
            Z+=1
            raise AssertionError((A,first,second,end,ranges))
    return N,B,S,T,Z


if __name__=="__main__":
    assert 4*(1-F(2,49))*(1-F(8,49))>3
    for h in range(11,22,2):
        for letters in (2,3):
            print("h",h,"letters",letters,check(h,letters))
