from fractions import Fraction as F
from itertools import combinations
from collections import Counter
exec(open('core.py').read().split('for S in')[0])
E=[H|{(-2,0),(-2,2),(0,-2)},H|{(-2,0),(0,2),(2,-2)},(H-{(-1,-1),(-2,1)})|{(2,0),(0,2),(-2,2),(2,1)}]
def norm(p):a,b=p;return a*a+a*b+b*b
def dist(a,b):return norm((a[0]-b[0],a[1]-b[1]))
def centers(S):
 C={}
 for a,b,c in combinations(S,3):
  u=(2*(b[0]-a[0])+b[1]-a[1],b[0]-a[0]+2*(b[1]-a[1]));v=(2*(c[0]-a[0])+c[1]-a[1],c[0]-a[0]+2*(c[1]-a[1]));D=u[0]*v[1]-u[1]*v[0]
  if not D:continue
  x=norm(b)-norm(a);y=norm(c)-norm(a);p=(F(x*v[1]-y*u[1],D),F(u[0]*y-v[0]*x,D));C[p]=dist(p,a)
 return C
for S in E:
 cc=centers(S);c=Counter(dist(a,b) for a,b in combinations(S,2));print(len(S),c)
 for q in sorted(c):
  P=[p for p,r in cc.items() if r==q];mx=max([2]+[sum(dist(p,a)==q for a in S) for p in P]);print(q,c[q],mx,'extension3 bound',c[q]+3*mx+3)
