"""Exhaustive small-order check of the exact one-factor signature criterion."""
from itertools import combinations, product
from collections import defaultdict

def bits(x):
    while x:
        y=x&-x
        yield y.bit_length()-1
        x^=y

def graphs(n):
    E=list(combinations(range(n),2))
    for mask in range(1<<len(E)):
        rows=[0]*n
        for i in bits(mask):
            u,v=E[i];rows[u]|=1<<v;rows[v]|=1<<u
        yield tuple(rows)

def exact_product(B,C):
    n=len(B);rows=[]
    for v in range(n):
        M=0
        for w in bits(B[v]):
            if M&C[w]:return None
            M|=C[w]
        if M>>v&1:return None
        rows.append(M)
    if any(not(rows[v]>>u&1) for u in range(n) for v in bits(rows[u])):return None
    return tuple(rows)

def group(B):
    classes=defaultdict(list)
    for i,row in enumerate(B):classes[row].append(i)
    V=list(classes.values()); b=len(V)
    H=[sum(1<<j for j in range(b) if B[V[i][0]]>>V[j][0]&1) for i in range(b)]
    return V,H

def signature_test(A,V,H):
    n=len(A); b=len(V)
    if any(A[v]!=A[cl[0]] for cl in V for v in cl):return False
    active=sum(1<<i for i in range(b) if H[i])
    targets=[sum(1<<i for i in range(b) if A[V[i][0]]>>V[j][0]&1) for j in range(b)]
    by_target=defaultdict(list)
    for mask in range(1<<b):
        if mask&~active:continue
        image=0
        for j in bits(mask):
            if H[j]&image:break
            image|=H[j]
        else:by_target[image].append(mask)
    signature_options=[by_target[t] if H[j] else([0] if t==0 else []) for j,t in enumerate(targets)]
    if any(not a for a in signature_options):return False
    # Enumerate all sum vectors that a class can have; this directly implements
    # integer signature populations with the fixed number of actual vertices.
    sums=[]
    for j,cl in enumerate(V):
        S={(0,)*b}
        for _ in cl:
            S={tuple(z[i]+(m>>i&1) for i in range(b)) for z in S for m in signature_options[j]}
        sums.append([z for z in S if z[j]%2==0])
    for counts in product(*sums):
        if all(counts[i][j]==counts[j][i] for i in range(b) for j in range(i)):
            return True
    return False

def run():
    tests=feasible=pair_checks=0
    for n in range(1,6):
        allg=list(graphs(n))
        for B in allg:
            possible=set()
            for C in allg:
                q=exact_product(B,C)
                pair_checks+=1
                if q is not None:possible.add(q)
            V,H=group(B)
            for A in allg:
                got=signature_test(A,V,H)
                assert got==(A in possible),(n,A,B,got)
                tests+=1;feasible+=got
        print(f"Through n={n}: {tests} target-prescribed-factor tests, {pair_checks} brute product pairs, {feasible} feasible",flush=True)
    print("ALL EXACT CHECKS PASSED")
if __name__=="__main__":run()
