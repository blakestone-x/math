"""Independent arithmetic tables only."""
from itertools import combinations_with_replacement
from math import comb
def b(a):return (5*a+18)//19
def c(n,r):
 k=0
 while r:
  r-=2 if r>=2 and n<6*r else 1
  n-=1;k+=1
 return k
lo={2:14,3:13,4:12,5:11,6:6}
crit0=[];rows0=[]
for d in (2,3,4):
 z=8-d
 for n in range(lo[d],27-lo[z]):
  m=26-n
  if (n-d)%2 or (m-z)%2 or (d==z and n>m):continue
  r=1+(n-d)//2;s=1+(m-z)//2;k=c(n,r)+c(m,s)
  row=((n,d,r),(m,z,s),k)
  rows0.append(row)
  if k>6:crit0.append(row)
assert crit0==[((16,2,8),(10,6,3),7),((20,2,10),(6,6,1),7),((12,4,5),(14,4,6),7)]
print('d0 split rows',rows0)
crit2=[]
for d in (2,3):
 z=6-d
 for n in range(lo[d],29-lo[z]):
  m=28-n
  if (n-d)%2 or (m-z)%2 or (d==z and n>m):continue
  for s in range(n%2,n+1,2):
   t=20-s
   if not 0<=t<=m or (t-m)%2:continue
   a=n+(3*s+d)//2-1;f=m+(3*t+z)//2-1
   if b(a)+b(f)<17:crit2.append(((n,d,s,a),(m,z,t,f)))
assert crit2==[((14,2,8,26),(14,4,12,33)),((14,2,10,29),(14,4,10,30)),((16,2,12,34),(12,4,8,25)),((16,2,14,37),(12,4,6,22)),((16,2,16,40),(12,4,4,19)),((13,3,5,21),(15,3,15,38)),((13,3,11,30),(15,3,9,29)),((13,3,13,33),(15,3,7,26))]
print('d2,t2 split exceptions',crit2)
