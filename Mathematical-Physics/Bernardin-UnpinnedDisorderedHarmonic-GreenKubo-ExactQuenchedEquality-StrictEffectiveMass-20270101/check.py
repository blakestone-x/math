import sympy as s
import itertools
count=0
for d,N in ((1,5),(1,7),(2,5)):
 pts=list(itertools.product(range(N),repeat=d));ids={x:i for i,x in enumerate(pts)};V=len(pts)
 def trans(x,j,t):
  y=list(x);y[j]=(y[j]+t)%N;return tuple(y)
 shifts=[]
 for j in range(d):
  U=s.zeros(V)
  for x in pts:U[ids[x],ids[trans(x,j,1)]]=1
  shifts.append(U)
 K=2*d*s.eye(V)-sum((U+U.T for U in shifts),s.zeros(V)); D=shifts[0]-shifts[0].T
 P0=s.ones(V)/V; Ki=(K+P0).inv()-P0
 assert K*Ki==s.eye(V)-P0
 assert Ki*s.ones(V,1)==s.zeros(V,1)
 for Mv in [ [s.Rational(1+(i%3),2) for i in range(V)], [s.Rational(3+sum(x)%4,4) for x in pts] ]:
  M=s.diag(*Mv); C=(K*M*D-D*M*K)/2
  assert C==C.T and C*s.ones(V,1)==s.zeros(V,1)
  for x in pts:
   i=ids[x];i1=ids[trans(x,0,1)]
   assert C[i,i1]==d*(Mv[i]-Mv[i1])
   for j in range(1,d):
    ij=ids[trans(x,j,1)];ij1=ids[trans(trans(x,j,1),0,1)]
    assert C[i,ij1]==-(Mv[ij]-Mv[i1])/2
  assert s.trace(Ki*C)==0
  normF=s.trace(C*C)
  qvar=2*d*s.trace(Ki*C*Ki*C)/V # c0=T=omega=1
  avar=4*d*s.trace(M*C*Ki*C)/V
  assert qvar>=2*d*normF/(V*(4*d)**2)
  assert qvar<=32*d*d*max(Mv)**2
  assert avar<=256*d**3*max(Mv)**3
  assert qvar>0 and avar>0
  # Compare exact Gaussian W_N and AW_N moment witness positivity.
  print('d',d,'N',N,'W variance/site',float(qvar),'AW variance/site',float(avar))
  count+=1
print('EXACT ZERO-MODE PSEUDOINVERSE, MASS-GRADIENT ENTRIES, W/AW VARIANCE BOUNDS:',count,'rational cases PASS')
