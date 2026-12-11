from itertools import combinations
k=7
independent=[set(s) for s in combinations(range(k),3) if all((i+1)%k not in s for i in s)]
def canon(S):return min(tuple(sorted((a+b*x)%k for x in S)) for a in range(k) for b in [1,-1])
minimal=[]
for size in range(k+1):
 good=[s for s in combinations(range(k),size) if all(set(s)&I for I in independent)]
 if good:minimal=good;break
assert size==3
orbits=sorted(set(canon(s) for s in minimal));assert orbits==[(0,1,2),(0,1,4)]
print({'independent_three_sets':len(independent),'minimum_leaf_parent_count':size,'minimum_labeled_supports':len(minimal),'dihedral_supports':orbits})
