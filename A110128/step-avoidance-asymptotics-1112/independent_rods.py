"""Direct assigned-run and factorial embedding audit (standard library)."""
from itertools import combinations,product,permutations
from math import prod,factorial,comb

def ff(x,k):
    return prod(x-i for i in range(k))

def placements(capacities, edges):
    # Enumerate assignments of labeled runs to the actual chains.
    rr = len(capacities)
    answer = 0
    for assignment in product(range(rr),repeat=len(edges)):
        used = [0]*rr
        rods = [0]*rr
        for chain,k in zip(assignment,edges):
            used[chain] += k
            rods[chain] += 1
        if any(x+y > z for x,y,z in zip(used,rods,capacities)):continue
        answer+=prod(ff(z-x,y) for x,y,z in zip(used,rods,capacities))
    return answer

def large_chain_formula(caps,edges):
    T = sum(caps)-sum(edges)
    r=len(caps)
    b=len(edges)
    return sum(ff(1-r,j)*ff(T-j,b-j)*sum(map(prod,combinations(edges,j)))
               for j in range(b+1))

n=0
for r in range(1,5):
    for b in range(6):
        for ell in product(range(1,4),repeat=b):
            for caps in [(sum(ell)+b+3,)*r,tuple(sum(ell)+b+2*i for i in range(r))]:
                assert placements(caps,ell)==large_chain_formula(caps,ell)
                n+=1
print('stable labeled-run formula:',n,'independent direct chain assignment comparisons')
