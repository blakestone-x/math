"""Finite diagnostic of the single-binary clause system; not the NP-hardness proof."""
from itertools import product
from collections import Counter

def graph(sizes, bins):
    n=sum(sizes)+bins
    adj=[set() for _ in range(n)]
    p=0
    for size in sizes:
        for j in range(p+1,p+size):
            adj[p].add(j); adj[j].add(p)
        p+=size
    return adj

def check(adj, A):
    """Literal unguarded clauses plus guarded clauses at the unique loop."""
    V=range(len(adj)); C=[c for c in V if (c,c) in A]
    if len(C)!=1: return False
    c=C[0]
    if not adj[c]: return False
    B={x for x in V if x!=c and (c,x) in A}
    R={c}|adj[c]
    I=set(V)-B-R
    if any(adj[x] for x in B): return False
    if any(not adj[x] for x in V if x not in B): return False
    if any(not adj[x]<=R for x in R): return False
    if B&R: return False
    if any(x!=c and not (x in I and (y in B or y in R)) for x,y in A): return False
    for x in I:
        if len([b for b in B if (x,b) in A])!=1: return False
        if len([r for r in R if (x,r) in A])!=1: return False
        for y in adj[x]:
            if any((x,b) in A and (y,b) not in A for b in B): return False
    for b in B:
        for r in R:
            if sum((x,b) in A and (x,r) in A for x in I)!=1: return False
    return True

def independent(sizes,bins):
    for j,t in enumerate(sizes):
        item=sizes[:j]+sizes[j+1:]
        for alloc in product(range(bins),repeat=len(item)):
            count=[0]*bins
            for b,s in zip(alloc,item):count[b]+=s
            if count==[t]*bins:return True
    return False

def search_restricted(adj):
    # The literal role and per-item exactly-one clauses force this candidate space.
    # Exhaustively test all row choices, not just component-constant assignments.
    V=set(range(len(adj))); B={i for i in V if not adj[i]}
    for c in V-B:
        R={c}|adj[c]; I=sorted(V-B-R)
        if any(not adj[x]<=R for x in R):continue
        base={(c,c)}|{(c,b) for b in B}
        for row in product(list(product(sorted(B),sorted(R))),repeat=len(I)):
            A=base|{(i,x) for i,pair in zip(I,row) for x in pair}
            if check(adj,A):return True
    return False

def parts(n,minpart=2):
    if n==0:yield ()
    for a in range(minpart,n+1):
        for tail in parts(n-a,a):yield (a,)+tail

full=0
for n in range(1,5):
    for b in range(n+1):
        for sizes in parts(n-b):
            adj=graph(sizes,b)
            literal=False
            for mask in range(1<<(n*n)):
                A={(x,y) for x in range(n) for y in range(n) if mask>>(n*x+y)&1}
                literal|=check(adj,A)
                full+=1
            assert literal==independent(sizes,b),(n,sizes,b,literal)

cases=yes=0
for n in range(2,10):
    for bins in range(n+1):
        for sizes in parts(n-bins):
            got=search_restricted(graph(sizes,bins))
            want=independent(sizes,bins)
            assert got==want,(sizes,bins,got,want)
            cases+=1;yes+=got
for n in range(2,7):
    tags={tuple(t==s for t in ts) for s in range(n) for ts in product(range(n),repeat=3)}
    assert len(tags)==8
print(f"Unrestricted relation matrices on all star-type forests n<=4: {full}")
print(f"Restricted exhaustive row-choice search on star-type forests n<=9: {cases}, YES {yes}")
print("Independent component-size partition agrees; all 8 equality tags realized n=2..6; PASS")
