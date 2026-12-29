"""Independent reproduction of the source's m=3,4 exclusions."""
from itertools import combinations
for m, expected in [(3,(816,183)),(4,(2024,572))]:
    R=6*m+1
    differences=set()
    total=0
    for triple in combinations(range(2,R+1),3):
        total+=1
        block=(0,*triple)
        vals={block[j]-block[i] for i,j in combinations(range(4),2)}
        if len(vals)==6 and min(vals)>=2:
            differences.add(sum(1<<(v-2) for v in vals))
    assert (total,len(differences))==expected
    by_difference=[[d for d in differences if d>>k&1] for k in range(6*m)]
    def cover(mask):
        if not mask:
            return True
        k=min((i for i in range(6*m) if mask>>i&1),key=lambda i:sum(d&mask==d for d in by_difference[i]))
        return any(cover(mask^d) for d in by_difference[k] if d&mask==d)
    assert not cover((1<<(6*m))-1)
    print(m,'NO COVER',total,len(differences))
