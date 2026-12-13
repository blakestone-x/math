"""Independent verification of 2066: polynomial identities and every induced subgraph
of a concrete Q(sqrt(3)) example. Not a search over continuous point sets.
"""
from collections import Counter
from sympy import symbols, cancel

x=symbols('x')
# x=sqrt(3) tan gamma, c=cos^2(gamma).  The polynomial x^2+6x-3
# switches sign at gamma=15 degrees.
d=x*x+3
w=x*x+6*x-3
c=3/d
D=c*(1+x)**2
Y=1+2*c*(1+x)
identities=[
(c*(1-x)**2*(4*c-1)**2-1-2*c*(1-x),2*(x-3)**2*(x*x-3)*w/d**3),
(4*c-1-2*c*(1-x), (3+6*x-x*x)/d),
(D*c*c-1,x*(54-x**5-9*x**3)/d**3),
(4*c*D-4,4*x*(3-x)*(x*x+3*x+6)/d**2),
(Y-D,2*(3-x*x)/d),
(Y-4*c,w/d),
(4-Y,3*(1-x)**2/d),
]
for f,g in identities:assert cancel(f-g)==0
print("symbolic sign identities",len(identities))

# Doubled Cartesian Q(sqrt(3)) coordinates; rotate +30 deg exactly.
def half(x,y):
 assert x%2==y%2==0
 return x//2,y//2
def rot(p):
 (a,b),(c,d)=p
 return half(3*b-c,a-d),half(a+3*d,b+c)
def orbit(p):
 V=[p]
 for _ in range(11):V.append(rot(V[-1]))
 assert rot(V[-1])==p and len(set(V))==12
 return V
def sqdist(p,q):
 a,b=0,0
 for (u,v),(w,x) in zip(p,q):
  i,j=u-w,v-x
  a+=i*i+3*j*j
  b+=2*i*j
 return (a,b)
P=orbit(((2,1),(1,0)))+orbit(((2,2),(0,0)))[::2]
labels=((4,0),(8,4),(20,8))
G=[[0]*18 for _ in labels]
C=Counter()
for i,p in enumerate(P):
 for j,q in enumerate(P[:i]):
  s=sqdist(p,q)
  C[s]+=1
  if s in labels:G[labels.index(s)][i]|=1<<j
  else:
   # Actual squared distances in this orientation are (a+b sqrt(3))/4.
   a,b=s
   assert a>16 and b>=0 or a<=16 and b>0 and 3*b*b>(16-a)**2
assert [C[s] for s in labels]==[24,24,12]
print("12+6 profile: full doubled-coordinate distance census",sorted(C.items()))
def census(G):
 hits=bytearray(1<<18)
 for mask in range(1,1<<18):
  i=mask.bit_length()-1
  smaller=mask^(1<<i)
  hits[mask]=hits[smaller]+(G[i]&smaller).bit_count()
 return hits
A,B,T=map(census,G)
hist=Counter()
for mask in range(1,1<<18):
 n=mask.bit_count()
 if A[mask]>n and B[mask]>n:
  assert T[mask]<=n
  hist[n]+=1
print("subsets with both short counts > order (third test label count <= order)",sorted(hist.items()))
print("PASS")
