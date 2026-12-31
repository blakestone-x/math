from itertools import combinations
from functools import lru_cache
def deg(t):
 if isinstance(t,str):return {'W':1,'K':1,'A':2,'KA':2}[t]
 return deg(t[1])+deg(t[2])-t[0]
def mul(a,b):
 c=set()
 for x in a:
  for y in b:
   z=x|y
   if z in c:c.remove(z)
   else:c.add(z)
 return frozenset(c)
def sm(*a):
 out=set()
 for x in a:out.symmetric_difference_update(x)
 return frozenset(out)
edges={e:i for i,e in enumerate(combinations(range(7),2))}
@lru_cache(None)
def ev(t,S):
 if len(S)!=deg(t)+1:return frozenset()
 if t=='W':return frozenset([1<<(2*edges[S])])
 if t=='K':return frozenset([1<<(2*edges[S]+1)])
 if t=='A':return sm(*(ev('W',e) for e in combinations(S,2)))
 if t=='KA':
  x,y,z=S;e1=(x,y);e2=(x,z);e3=(y,z)
  ls=[next(iter(ev('W',e))) for e in (e1,e2,e3)]
  return sm(*(ev('K',e) for e in (e1,e2,e3)),ev('W',e2),frozenset(a|b for a,b in combinations(ls,2)))
 i,l,r=t;n=len(S)-1;out=set()
 for U in combinations(range(n+1),n-i):
  U0={u for j,u in enumerate(U,1) if (u+j)%2==0};U1=set(U)-U0
  x=tuple(v for j,v in enumerate(S) if j not in U0);y=tuple(v for j,v in enumerate(S) if j not in U1)
  if len(x)==deg(l)+1 and len(y)==deg(r)+1:out.symmetric_difference_update(mul(ev(l,x),ev(r,y)))
 return frozenset(out)
def d(t,S):return sm(*(ev(t,S[:j]+S[j+1:]) for j in range(len(S))))
def cartan(S):
 a,b,c,d,e,f=S
 out=ev('A',(a,c,d))
 for face in ((a,b,c),(d,e,f),(c,d,f)):out=mul(out,ev('A',face))
 return out
A='A';W='W';B=(0,W,A);D=(0,A,A);C=(1,A,A)
S=tuple(range(7))
lhs=sm(*(cartan(S[:j]+S[j+1:]) for j in range(len(S))))
rhs=sm(ev((2,D,D),S),ev((0,C,C),S))
assert lhs==rhs
print('Cartan PASS',len(lhs),len(rhs))
S=tuple(range(6))
R1=(0,W,(2,B,A));R2=(0,W,B);R3=(0,'K',C)
lhs=sm(d(R1,S),d(R2,S),d(R3,S))
rhs=sm(ev((1,B,B),S),ev((2,B,D),S),cartan(S),ev((0,'KA',C),S))
assert lhs==rhs
print('R_B PASS',len(lhs),len(rhs))
# carry identity proof on unrestricted w
S=tuple(range(4))
assert d('KA',S)==ev(C,S)
print('carry differential PASS')

