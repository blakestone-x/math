# Reconstruct through direct choices of matched doubles and unmatched singles;
# no use of (4)-(7) as filters.
from itertools import combinations,product
from fractions import Fraction as Q
surv=set()
for x,y in [(7,2),(6,2),(5,2),(5,3)]:
 R=x+y
 beta=1+(y>=3)
 for a in range(9,18):
  u=a-R
  if x==7 and u:continue
  for b in range(2,20-a):
   i=19-a-b
   for c in range(2,b+1):
    if (x,y)==(5,3) and a+c>11:continue
    for r in range(1,min(c//2,2)+1):
     active=(a-u-beta)-2*r
     for j in range(b-c+1):
      unit=active+4*r+c-r+b-c+j
      if unit<20:continue
      assert i<=3
      for dj in range(min(j,R-4)+1):
       for sj in range(b-c-j+1):
        q=dj+sj
        if q>a:continue
        for k in range(1,b+1):
         if x>=6 and b<=8 and k==1:continue
         for eps in range(u+(y==3)+1):
          count=eps+q+b-k+3*i+(i==3)
          if count>=20:
             surv.add((x,y,a,b,c,i,r,j,dj,sj,eps,k,unit,count))
print("profiles x y a b c i r j matched-J matched-S eps k unitcap mincap")
for row in sorted(surv):print(*row)
assert len(surv)==5
for x,y,a,b,c,i,r,j,dj,sj,eps,k,unit,count in surv:
 assert dj>=4
 if x==5:
    assert (y,a,eps,dj,unit,count)==(3,9,2,4,20,20)
    continue
 assert (b,k)==(7,2)
 for mat in combinations(range(1,x-1),dj):
    assert {1,3}<={h-g for g,h in combinations(mat,2)}
    assert max(max(x-1-g,g) for g in mat)>=4
    if dj<x-2:
        assert unit==20
        assert {0,1}=={g%2 for g in mat}
 # Four images, mutually >2m, cannot fit two paths on seven vertices.
 assert 3*dj-2*k>b
D=Q(28,25)
assert (1-4*(D-1)**2/3)/D**2>Q(78,100)
assert Q(78,100)**2*D/(D-1)*Q(3,4)>4
assert 4*D*(D-1)<Q(9,16)
assert (14*(D-1))**2<3
assert (D-1)/D<Q(108,1000) and Q(108,1000)**2*16*16<3
print("all image-set differences and rational guards pass")