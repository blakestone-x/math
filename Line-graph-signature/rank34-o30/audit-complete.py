# Pure integer consistency checks; no graphs, decorations, or matchings.
from collections import Counter
from itertools import combinations_with_replacement
from math import comb
def c(a):return (5*a+18)//19
table=[(18,6,[(3,15),(7,11)]),(22,7,[(3,19),(7,15),(11,11)]),(26,8,[(7,19),(11,15)]),(53,15,[(15,38),(19,34)]),(57,16,[(19,38)])]
for a,target,want in table:
 assert [(b,a-b) for b in range(1,a//2+1) if c(b)+c(a-b)<target]==want
print('bridge exceptions',table)
Q=[]
for e in range(13):
 u,v=divmod(2*e,7)
 triple=35-5*e+(7-v)*comb(u,2)+v*comb(u+1,2)
 cap=(28-2*e)//3
 assert triple>cap
 Q.append((e,triple,cap))
print('independent-triple lower vs bad-triple upper',Q)
minlands={2:14,3:13,4:12,5:11}
mins=[sum(minlands.get(d,6) for d in row) for row in combinations_with_replacement(range(2,9),3) if sum(row)==12]
assert min(mins)==32
print('minimum total of three cyclic shores with boundary budget twelve',min(mins))
def f(n,r):
 paid=0
 while r:
  r-=2 if r>=2 and n<6*r else 1
  n-=1;paid+=1
 return paid
data=[]
for o in range(1,25):
 for d in range(2,13):
  if (o-d)%2:continue
  r=1+(o-d)//2
  if r==0 and o>=4:data.append((o,d,0,r))
  if r>0 and o>=minlands.get(d,6):
   for erased in range(min(2,r-1)+1):data.append((o,d,erased,r-erased))
cases=Counter()
for k in (1,2):
 for p in combinations_with_replacement(data,k):
  if tuple(map(sum,zip(*p)))[:3]!=(24,12,2):continue
  val=sum(f(o,r) for o,d,e,r in p)
  assert val<=4
  cases[k,val]+=1
assert cases=={(1,4):1,(2,4):32}
print('optional intersection-budget cross-check',sorted(cases.items()))
