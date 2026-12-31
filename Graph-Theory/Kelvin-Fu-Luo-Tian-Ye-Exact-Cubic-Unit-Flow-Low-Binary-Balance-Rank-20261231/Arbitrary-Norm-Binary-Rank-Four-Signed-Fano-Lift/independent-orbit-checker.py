from itertools import product, combinations, permutations
from collections import defaultdict
# Coordinates (x1,x2,x3,1) in F2^4, represented by 8+x.
# All spanning 4-point sets are affine bases, hence equivalent to this one.
# For k>=5, complement has <=3 points, all such distinct-point sets affine-equivalent.
reps={4:[0,1,2,4],5:[x for x in range(8) if x not in [0,1,2]],6:[2,3,4,5,6,7],7:[1,2,3,4,5,6,7],8:list(range(8))}
multipliers={4:56,5:56,6:28,7:8,8:1}

def rank(rows):
    basis={}
    for row in rows:
        while row:
            j=row.bit_length()-1
            if j in basis: row^=basis[j]
            else: basis[j]=row; break
    return len(basis)

def halfway(patterns,k):
    out=defaultdict(list)
    # independent finite Cartesian product of column multiplicities.
    for counts in product(range(4), repeat=len(patterns)):
        row=[0]*k
        for c,m in zip(counts,patterns):
            if c:
                for j in range(k): row[j]+=c*((m>>j)&1)
        if max(row)<=3: out[tuple(row)].append(counts)
    return out

def rainbow(rows,n):
    # Fix first triple's colors; propagate by choosing a remaining row
    # with fewest uncolored entries, and enumerate assignments to missing labels.
    sets=[tuple(i for i in range(n) if (r>>i)&1) for r in rows]
    color=[-1]*n
    for i,c in zip(sets[0],range(3)): color[i]=c
    def go():
        best=None
        for S in sets:
            used=[color[i] for i in S if color[i]>=0]
            if len(set(used))!=len(used): return False
            missing=[i for i in S if color[i]<0]
            if missing and (best is None or len(missing)<len(best[0])):
                best=missing,[c for c in range(3) if c not in used]
        if best is None:return True
        missing,allowed=best
        for p in permutations(allowed):
            for i,c in zip(missing,p): color[i]=c
            if go(): return True
            for i in missing: color[i]=-1
        return False
    return go()

# Seven fixed triples: indexes z=0, a1..3=1..3, b1..3=4..6.
fano={frozenset((0,i,3+i)) for i in range(1,4)}
fano.add(frozenset((4,5,6)))
for i,j in combinations(range(1,4),2):
    k=6-i-j; fano.add(frozenset((i,j,k+3)))
base={frozenset((0,i,3+i)) for i in range(1,4)}
base.add(frozenset((4,5,6)))
def fits(rows,n):
    if n!=7:return False
    sets=[tuple(i for i in range(n) if (row>>i)&1) for row in rows]
    for p in permutations(range(7)):
        images={frozenset(p[i] for i in T) for T in sets}
        if base<=images<=fano:return True
    return False

tot=[0]*5
for k,points in reps.items():
    assert rank([8+x for x in points])==4
    P=[sum(((v&(8+x)).bit_count()%2)<<j for j,x in enumerate(points)) for v in range(1,16)]
    assert len(set(P))==15 and 0 not in P
    left,right=halfway(P[:7],k),halfway(P[7:],k)
    counts=[0]*5
    for cap,L in left.items():
        R=right.get(tuple(3-x for x in cap),[])
        for A in L:
            for B in R:
                counts[0]+=1
                cols=[m for m,c in zip(P,A+B) for _ in range(c)]
                rows=[sum(((m>>j)&1)<<i for i,m in enumerate(cols)) for j in range(k)]
                assert all(r.bit_count()==3 for r in rows)
                if rank(rows)!=4: continue
                counts[1]+=1
                if any((a^b^c).bit_count()==1 for a,b,c in combinations(rows,3)):
                    counts[2]+=1;continue
                if rainbow(rows,len(cols)):counts[3]+=1
                else:
                    assert fits(rows,len(cols)),(k,rows,cols)
                    counts[4]+=1
    assert counts[1]==sum(counts[2:])
    mul=multipliers[k]
    weighted=[x*mul for x in counts]
    print(k,"representative",counts,"all affine encodings",weighted,flush=True)
    tot=[x+y for x,y in zip(tot,weighted)]
print("TOTAL",tot)

