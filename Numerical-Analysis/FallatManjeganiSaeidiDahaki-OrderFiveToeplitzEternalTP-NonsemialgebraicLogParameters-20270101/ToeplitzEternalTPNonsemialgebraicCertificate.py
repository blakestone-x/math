from fractions import Fraction as F
from math import factorial
import itertools,collections
a,b,g=F(1),F(37,10),F(773,100)
elo,ehi=F(20441,1600),F(639,50) # 12.78
def exp_interval(x,K=80):
 v=sum((-x)**k/factorial(k) for k in range(K+1))
 err=x**(K+1)/factorial(K+1)
 return (v-err,v+err)
def mul(A,B):
 v=[a*b for a in A for b in B];return min(v),max(v)
def det_interval(M):
 lo=hi=F(0)
 d=len(M)
 for p in itertools.permutations(range(d)):
  v=(F(1),F(1))
  for i,j in enumerate(p):v=mul(v,M[i][j])
  if sum(p[i]>p[j] for i in range(d) for j in range(i+1,d))%2:v=(-v[1],-v[0])
  lo+=v[0];hi+=v[1]
 return lo,hi
R=[(F(1),F(1)),exp_interval(a),exp_interval(b),exp_interval(g),(exp_interval(ehi)[0],exp_interval(elo)[1])]
for k in range(1,6):
 mn=min(det_interval([[R[abs(i-j)] for j in range(q,q+k)]for i in range(p,p+k)])[0]for p in range(6-k)for q in range(6-k))
 print(k,float(mn));assert mn>0
assert 2<b<4 and max((b-1)**2,2*b-1)<g<1+b*b/2
assert elo>max((g-1)**2/b,2*g-b)
assert ehi<4*b-(1+2*b-g)**2/(4-b)
def cstar(e):return (1+g-2*b)*(e-2*b)-(1+e-b-g)*(g-1-b)
assert cstar(elo)>0 and cstar(ehi)>0
h0=(4*b**3-2*b*b*g-6*b*b+b*g*g-2*b*g+b-2*g*g+4*g-2)/(b*(b-4))
print('h0',float(h0));assert elo>h0
# f low sign at t endpoints and interior
def fun(e,t):
 a1,b1,c1,d1=[exp_interval(x*t,40)for x in (a,b,g,e)]
 Q=(F(1),F(1));return det_interval([[a1,b1,c1,d1],[Q,a1,b1,c1],[a1,Q,a1,b1],[b1,a1,Q,a1]])
for t,sign in [(F(7,1000),1),(F(21,2000),-1),(F(15,1000),1)]:
 L,U=fun(elo,t);print(t,float(L),float(U));assert (L>0 if sign==1 else U<0)

# Exact transformed-polynomial certificate, with integer recurrence.
def transformed_coeffs(scale,e):
 A0,B0,C0,D0=[int(x*scale) for x in (F(1),F(37,10),F(773,100),e)]
 assert all(F(v,scale)==x for v,x in zip((A0,B0,C0,D0),(F(1),F(37,10),F(773,100),e)))
 M=[[A0,B0,C0,D0],[0,A0,B0,C0],[A0,0,A0,B0],[B0,A0,0,A0]]
 T=collections.defaultdict(int)
 for p in itertools.permutations(range(4)):
  sign=(-1)**sum(p[i]>p[j] for i in range(4) for j in range(i+1,4))
  T[sum(M[i][p[i]] for i in range(4))]+=sign
 terms=sorted((k,v) for k,v in T.items() if v)
 mn=terms[0][0]; terms=[(k-mn,v) for k,v in terms]
 degree=terms[-1][0]; bs=[0]*len(terms); out=[]
 for i in range(degree+1):
  for z,(h,v) in enumerate(terms):
   if i==h:bs[z]=1
   elif i>h:bs[z]=bs[z]*(degree-i+1)//(i-h)
  out.append(sum(v*c for (_,v),c in zip(terms,bs)))
 return out
q=transformed_coeffs(1600,elo)
signs=[(c>0)-(c<0)for c in q if c]
assert sum(x*y<0 for x,y in zip(signs,signs[1:]))==2
print('low transformed degree',len(q)-1,'sign changes 2')
q=transformed_coeffs(100,ehi)
negind=[i for i,c in enumerate(q)if c<0]
assert len(negind)==1
i=negind[0]
assert 0<i<len(q)-1 and q[i-1]>0 and q[i+1]>0
assert q[i]**2<4*q[i-1]*q[i+1]
print('high transformed degree',len(q)-1,'negative coefficient absorbed at',i)

from collections import defaultdict
from fractions import Fraction as F
from math import factorial
import itertools
# sparse polynomials in decay exponent on x=e^(-t/100)
termsP={(4,0,0):1,(2,1,0):-3,(2,2,0):2,(0,2,0):1,(0,4,0):-1,(1,0,1):2,(1,1,1):-2,(1,2,1):2,(3,0,1):-2,(2,0,2):1,(0,1,2):-1}
termsD={(0,0,0):1,(2,0,0):-2,(2,1,0):2,(0,2,0):-1}
def collapse(T,I=()):
 out=defaultdict(int)
 for m,c in T.items():
  for i in I:c*=m[i]
  out[sum(a*b for a,b in zip(m,(100,370,773)))]+=c
 return {i:c for i,c in out.items() if c}
def add(*args):
 d=defaultdict(int)
 for T in args:
  for k,v in T.items():d[k]+=v
 return {k:v for k,v in d.items() if v}
def neg(T):return {i:-c for i,c in T.items()}
def mul(A,B):
 d=defaultdict(int)
 for i,c in A.items():
  for j,e in B.items():d[i+j]+=c*e
 return {k:v for k,v in d.items() if v}
P,D=collapse(termsP),collapse(termsD)
PP,DD=mul(P,P),mul(D,D)
H=[]
for i in range(3):
 row=[]
 for j in range(3):
  p=add(mul(P,collapse(termsP,(i,j))),neg(mul(collapse(termsP,(i,)),collapse(termsP,(j,)))))
  d=add(mul(D,collapse(termsD,(i,j))),neg(mul(collapse(termsD,(i,)),collapse(termsD,(j,)))))
  row.append(add(mul(p,DD),neg(mul(d,PP))))
 H.append(row)
N={}
for p in itertools.permutations(range(3)):
 T=mul(mul(H[0][p[0]],H[1][p[1]]),H[2][p[2]])
 if sum(p[i]>p[j] for i in range(3) for j in range(i+1,3))%2:T=neg(T)
 N=add(N,T)
print('terms',len(N),'degree',max(N),'mass',sum(abs(v) for v in N.values()))
# coefficient of t^k and tail for each exp(-a/100 * t), choose K=80
K=80
cs=[sum(F(v)*F(-a,100)**k for a,v in N.items())/factorial(k) for k in range(K+1)]
l=next(k for k,c in enumerate(cs) if c);print('initial power',l,'sign',cs[l]>0)
# Taylor remainder <= sum|v| (A*t)^(K+1)/(K+1)! for t>=0 (Lagrange exp derivative <=1)
A=F(max(N),100); mass=sum(abs(v) for v in N.values());tmax=F(15,1000)
err=mass*A**(K+1)*tmax**(K+1-l)/factorial(K+1)
# enclosure normalized N(t)/t^l by interval Horner
def interval_poly(lo,hi):
 low=high=cs[-1]
 for c in cs[-2:l-1:-1]:
  vv=(low*lo,low*hi,high*lo,high*hi);low=min(vv)+c;high=max(vv)+c
 return low-err,high+err
# fixed grid width 1e-5
mx=None
for i in range(700,1500):
 lo,hi=F(i,100000),F(i+1,100000)
 a,b=interval_poly(lo,hi)
 if mx is None or b>mx:mx=b
 assert b<0,(i,float(a),float(b))
print('all negative max normalized upper',float(mx),'tail',float(err))

print('ALL EXACT CERTIFICATES PASS')
