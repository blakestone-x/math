"""Exhaustive exact checks supplementing the analytic proof; standard library."""
from itertools import permutations
from math import lcm, prod

def num_cycles(p):
    seen=set(); c=0
    for i in range(len(p)):
        if i not in seen:
            c+=1; j=i
            while j not in seen: seen.add(j); j=p[j]
    return c

def blocks(A):
    n=len(A)
    return all(A[i][i] for i in range(n)) and all(A[i][j]==A[j][i] for i in range(n) for j in range(n)) and all(not(A[i][j] and A[j][k]) or A[i][k] for i in range(n) for j in range(n) for k in range(n))

total=0; eq=[0,0]
for n in range(1,5):
    perms=[(p,num_cycles(p)) for p in permutations(range(n))]
    for rows in __import__('itertools').product(range(1,1<<n), repeat=n):
        d=[v.bit_count() for v in rows]; L=lcm(*d); total+=1
        A=[[(v>>j)&1 for j in range(n)] for v in rows]
        cs=[c for p,c in perms if all(A[i][p[i]] for i in range(n))]
        for index,(a,b) in enumerate(((2,1),(3,2))):
            # Clear z=a/b denominators by multiplying perm_z by b^n and
            # the row-product bound by b^n, then raise to L.
            lhs=sum(a**c*b**(n-c) for c in cs)**L
            rhs=prod(prod(a+b*k for k in range(di))**(L//di) for di in d)
            assert lhs<=rhs
            assert (lhs==rhs)==blocks(A)
            eq[index]+=lhs==rhs
print(f"PASS: {total} positive-row binary matrices, z=2/1 and 3/2; equality counts {eq}.")
