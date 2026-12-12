from itertools import combinations
B=set(range(6))
def b(i,*s):return {(i+j)%6 for j in s}
n=0
for k in range(4):
 for E in map(set,combinations(B,k)):
  for d in range(7):
   for D in map(set,combinations(B,d)):
    if any((E&b(i,1,4) and b(i,-1,0,1,3)<=D) or (b(i,1,4)<=E and b(i,-1,0,1,2,4)<=D) for i in B):continue
    assert d<=max(4,6-k)
    if d==5:
     g,=B-D
     assert E<=b(g,1,4) and k<=1
    if d==4:
     for g in B-D:
      if B-D==b(g,0,2):assert not E&b(g,2,5)
    n+=1
print(n,"necessary mark/occupancy patterns after the two local obstructions")
