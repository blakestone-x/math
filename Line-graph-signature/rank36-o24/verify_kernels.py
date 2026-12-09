"""Independent labeled cubic order-6/8 kernel check. No seed or marking inputs."""
import itertools
from collections import Counter
from hashlib import sha256

def graphs(n):
    deg=[3]*n
    adj=[0]*n
    def rec(v):
        if v==n:
            yield tuple(adj)
            return
        for ends in itertools.combinations((w for w in range(v+1,n) if deg[w]),deg[v]):
            for w in ends:
                adj[v] |= 1<<w
                adj[w] |= 1<<v
                deg[w]-=1
            if all(deg[k]<=sum(deg[w]>0 for w in range(v+1,n) if w!=k) for k in range(v+1,n)):
                yield from rec(v+1)
            for w in ends:
                adj[v] ^= 1<<w
                adj[w] ^= 1<<v
                deg[w]+=1
    yield from rec(0)

def flood(A,S):
    assert S
    front=S&-S
    seen=front
    while front:
        i=(front&-front).bit_length()-1
        front &= front-1
        new=A[i]&S&~seen
        seen |= new
        front |= new
    return seen

def leaf_test(A,S):
    while S:
        lows=[i for i in range(len(A)) if S>>i&1 and (A[i]&S).bit_count()<=1]
        if not lows:return False
        S ^= 1<<lows[0]
    return True

def dsu_check(A,S):
    n=len(A)
    roots=list(range(n))
    def root(i):
        while roots[i]!=i:i=roots[i]
        return i
    for i in range(n):
        if not S>>i&1:continue
        for j in range(i+1,n):
            if (A[i]>>j&1) and (S>>j&1):
                a,b=root(i),root(j)
                assert a!=b
                roots[a]=b

def main():
    for n,k in [(6,4),(8,5)]:
        allmask=(1<<n)-1
        choices=[sum(1<<i for i in q) for q in itertools.combinations(range(n),k)]
        h=sha256();cnt=Counter()
        for A in graphs(n):
            assert all(A[i].bit_count()==3 and not (A[i]>>i&1) for i in range(n))
            assert all((A[i]>>j&1)==(A[j]>>i&1) for i in range(n) for j in range(n))
            cnt["labeled"]+=1
            if flood(A,allmask)!=allmask:continue
            cnt["connected"]+=1
            W=next((S for S in choices if leaf_test(A,S)),None)
            assert W is not None
            dsu_check(A,W)
            h.update(bytes(A+(W,)))
            cnt["forest"]+=1
        print(n,k,*sorted(cnt.items()),h.hexdigest())

if __name__=="__main__":main()
