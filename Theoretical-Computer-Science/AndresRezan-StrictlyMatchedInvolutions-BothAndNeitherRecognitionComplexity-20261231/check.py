"""Exact colored-literal adjacency diagnostic, all 256 subsets of 3-var clauses."""
from itertools import product

def bits(k):
    return list(product((0,1),repeat=k))

def sat_count(clauses):
    return sum(all(any(x[j]^e[j] for j in range(3)) for e in clauses)
               for x in bits(3))

def automorphism_count(clauses):
    # Fixed-free global bit flip; any color-preserving row permutation
    # is of form b -> b xor f_i(a). For each clause vertex determine
    # its possible image by actual adjacency constraints to both rows.
    count=0
    for fflat in bits(6):
        f=[fflat[2*i:2*i+2] for i in range(3)]
        valid=True
        for e in clauses:
            new=[]
            for c in bits(3):
                targets=[]
                for cp in bits(3):
                    # Check all literal-variable adjacency and nonadjacency.
                    if all((c[j]==(b^(e[j]&a))) ==
                           (cp[j]==((b^f[j][a])^(e[j]&(a^1))))
                           for j in range(3) for a,b in bits(2)):
                        targets.append(cp)
                if len(targets)!=1 or targets[0]==c:
                    valid=False
                    break
                new.append(targets[0])
            if not valid:
                break
            # A valid action is an involutive bijection of the clause clique.
            assert len(set(new))==8
            assert all(new[bits(3).index(t)]==c for c,t in zip(bits(3),new))
        if valid:
            count+=1
    return count

# Exclude empty formula from actual reduction (would have unused variables).
allclauses=bits(3)
for mask in range(1,256):
    clauses=[e for j,e in enumerate(allclauses) if mask>>j&1]
    assert automorphism_count(clauses)==sat_count(clauses),(mask,clauses)
print("PASS: all 255 nonempty collections of signed clauses on three distinct variables")
