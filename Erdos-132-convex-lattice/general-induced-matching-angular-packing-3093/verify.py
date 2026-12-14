from itertools import combinations, product

def distance(a,b,period):
    t=abs(a-b)%period
    return min(t,period-t)

checked=0
for p in range(3,10):
    for k in range(2,p+1):
        for reps in combinations(range(p),k):
            g=min(distance(a,b,p) for a,b in combinations(reps,2))
            for bits in product((0,1),repeat=k-1):
                oriented=[reps[0],*(x+p*b for x,b in zip(reps[1:],bits))]
                delta=max(distance(a,b,2*p) for a,b in combinations(oriented,2))
                assert k*g<=p and delta>=(k-1)*g
                checked+=1
        for g in range(1,p//k+1):
            z=list(range(0,k*g,g))
            assert min(distance(a,b,p) for a,b in combinations(z,2))==g
            assert max(distance(a,b,2*p) for a,b in combinations(z,2))==(k-1)*g
print("integer lift assignments checked:",checked)
print("sharp arithmetic-progression direction examples passed")
