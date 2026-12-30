import itertools
a=(0,1,3,2); b=(0,3,2,1) # encode columns x=bit0, y=bit1; a x=x, a y=x+y; b x=x+y,b y=y
c=1
I=tuple(range(4))
def comp(a,b):return tuple(a[i] for i in b)
def parse(s):
 t=iter(s.replace('(',' ( ').replace(')',' ) ').split())
 def p(tok):
  if tok=='x':return None
  assert tok=='('; x=p(next(t));y=p(next(t));assert next(t)==')';return (x,y)
 q=p(next(t));assert next(t,None)==None;return q
def process(t,g=I,l=0,r=0):
 if t is None:return [(g,l,r)],[]
 x,u=process(t[0],comp(g,a),l+1,r); y,v=process(t[1],comp(g,b),l,r+1)
 return x+y,[g]+u+v
def ev(t,it):
 if t is None:return next(it)
 return a[ev(t[0],it)]^b[ev(t[1],it)]^c
from functools import reduce
from math import gcd
pairs=[("(x ((x (x x)) x))","(((x x) x) (x x))"),("((x x) ((x ((x x) x)) x))","((x ((x (x x)) x)) (x x))")]
for s,t in pairs:
 t,u=parse(s),parse(t)
 x,p=process(t);y,q=process(u)
 assert [g for g,_,_ in x]==[g for g,_,_ in y]
 ds=[(l-m,r-n) for (_,l,r),(_,m,n) in zip(x,y)]
 assert all((l+r)%2==0 for l,r in ds)
 assert reduce(gcd,(abs(i*l-j*k) for (i,j),(k,l) in itertools.combinations(ds,2)))==2
 eq=0
 for inp in itertools.product(range(4),repeat=len(x)):
  eq+=ev(t,iter(inp))==ev(u,iter(inp))
 print('leaves',len(x),'coeffs',[g for g,_,_ in x], 'internal',p,q,'differences',ds,'assignments',4**len(x),'equal',eq)
