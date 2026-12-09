"""Pure arithmetic consistency checks for the rank38 O28 proof (no graph or marking search)."""
from itertools import combinations_with_replacement
from math import ceil
minsize={2:14,3:13,4:12,5:11}
def L(n,m):return (m+int((n,m) in [(10,14),(13,19),(20,29)]))//5
d3=[]
for o,delta,p,delta2 in [(14,2,11,5),(13,3,12,4)]:
 for e in range(3):
  for x in range(3):
   y=2-x
   r1=1+(o-delta)//2-e
   r2=1+(p-delta2)//2-(2-e)
   if L(o-x,o-x+r1-1)+L(p-y,p-y+r2-1)>5:
    d3.append(((o,delta,e,x,r1),(p,delta2,2-e,y,r2)))
assert d3==[((14,2,0,0,7),(11,5,2,2,2)),((14,2,0,1,7),(11,5,2,1,2)),((13,3,1,2,5),(12,4,1,0,4)),((13,3,2,0,4),(12,4,0,2,5)),((13,3,2,1,4),(12,4,0,1,5))]
print('d3,t1,f-free Kelly exceptions',d3)
def cyclic(size,cut):return size>=minsize.get(cut,6) and (size-cut)%2==0
def two_sides(n,delta):
 return [(o,d,n-o,delta-d) for d in range(2,delta//2+1) for o in range(1,n)
         if (d<delta-d or o<=n-o) and cyclic(o,d) and cyclic(n-o,delta-d)]
assert two_sides(24,8)==[(14,2,10,6),(16,2,8,6),(18,2,6,6),(13,3,11,5),(12,4,12,4)]
assert two_sides(26,6)==[(14,2,12,4),(13,3,13,3)]
print('two-dimer two shores',two_sides(24,8))
print('two exposed two shores',two_sides(26,6))
mins=[sum(minsize.get(d,6) for d in p) for p in combinations_with_replacement(range(2,9),3) if sum(p)==12]
assert min(mins)==32
assert all(sum({1:6,2:8,3:10}.get(r,11) for r in p)>26 for p in combinations_with_replacement(range(1,9),4) if sum(p)==8)
print('three cyclic shores with budget12 need',min(mins),'ordinary vertices; rank8 cannot have four blocks on26 ordinaries')
