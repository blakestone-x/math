from itertools import permutations
F=[(0,1,4),(0,1,7),(0,4,5),(0,5,6),(0,6,7),(1,2,4),(1,2,7),(2,3,4),(2,3,7),(3,4,5),(3,5,6),(3,6,7)]
E={tuple(sorted((i,j))) for f in F for i in f for j in f if i<j}
def degree(E,i):return sum(i in e for e in E)
def isomorphic(Q):
 D=[degree(E,i) for i in range(8)];D2=[degree(Q,i) for i in range(8)]
 if sorted(D)!=sorted(D2):return False
 for p in permutations(range(8)):
  if any(D[i]!=D2[p[i]] for i in range(8)):continue
  if {tuple(sorted((p[i],p[j]))) for i,j in E}==Q:return True
 return False
same=[];different=[]
for i,j in sorted(E):
 fs=[f for f in F if i in f and j in f]
 assert len(fs)==2
 k,l=[next(z for z in f if z not in [i,j]) for f in fs]
 flip=tuple(sorted((k,l)))
 assert flip not in E
 Q=(E-{(i,j)})|{flip}
 if isomorphic(Q):same.append(((i,j),flip))
 else:different.append(((i,j),flip))
assert [e for e,f in same]==[(0,4),(0,7),(3,4),(3,7)]
for e in [(1,2),(4,5),(6,7)]:assert any(a==e for a,b in different)
print({'same_C':same,'different':different,'counts':[len(same),len(different)]})
