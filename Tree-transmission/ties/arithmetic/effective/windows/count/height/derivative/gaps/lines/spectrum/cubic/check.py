"""Exact local and leading evaluations for the seven zero-constant shifts."""
import numpy as np
import itertools,math
import sympy as S
p=1009
rad=[next(i for i in range(p) if i*i%p==n) for n in (2,3)]
r,s=rad
assert __debug__ and S.isprime(p) and rad==[439,149]
def forms(K,J,N,d,e,h):
 A=J*J-2*K*K
 B=N*N-3*K*K
 a,b,c=18*d-7*h-42,18*e+8*h+144,-9*d-12*h-132
 F=6*J*A-3*N*B+(3*h+14)*K*K+4*K*J+12*K*N-64*J*J+48*J*N+a*K+b*J+c*N+2*(h*h+6*h-27*e)
 Z=9*(4*N*A-3*J*B)+(9*h-342)*J*N+24*K*N+108*K*J+864*K*K
 W=9*(8*A*A-3*B*B)+(96*K+(36*h-1368)*J+1152*N)*A+216*K*B+(9*h*h-684*h+26420)*K*K+(24*h-912)*K*J+(288*h-10944)*J*N+768*K*N
 return K,J,N,A,B,Z,W,F
def asymp(d,e,h):
 T,P,u=S.symbols("T P u")
 t=(114-3*h-4*r-12*s-48*r*s)*pow(6,-1,p)%p
 U=(4*P-t)*pow(3,-1,p)+u/T
 V=forms(T,r*T+P,s*T+U,d,e,h)
 c=V[-1].expand().coeff(T,1)
 assert (c.coeff(u)+18)%p==0
 uu=c.subs(u,0)*pow(18,-1,p)
 out=[]
 for f in V:
  f=f.expand()
  for i in range(2,5):
   assert S.Poly(f.coeff(T,i),P,u,modulus=p).is_zero
  g=S.Poly(f.coeff(T,1).subs(u,uu),P,modulus=p)
  assert g.degree()<=3
  out.append(np.array([int(g.nth(i))%p for i in range(4)]))
 assert not any(out.pop())
 return out
def conv(M):
 terms=[(i,t-i) for t in range(M) for i in range(t+1)]
 n=len(terms)
 to={x:i for i,x in enumerate(terms)}
 pairs=[(to[i+a,j+b],u,v) for u,(i,j) in enumerate(terms) for v,(a,b) in enumerate(terms) if i+a+j+b<M]
 o,x,y=map(np.array,zip(*pairs))
 def mul(f,g):
  out=np.zeros(n,dtype=np.int64)
  np.add.at(out,o,f[x]*g[y])
  return out%p
 return terms,mul
def local(d,e,h,M):
 T,mul=conv(M)
 a,b,c=18*d-7*h-42,18*e+8*h+144,-9*d-12*h-132
 K,N=np.zeros((2,len(T)),dtype=np.int64)
 K[1]=1; N[2]=1
 J=K*0
 KK,KN,NN=mul(K,K),mul(K,N),mul(N,N)
 B=(NN-3*KK)%p
 for i in range(M):
  JJ=mul(J,J)
  A=(JJ-2*KK)%p
  KJ,JN=mul(K,J),mul(J,N)
  D=6*mul(J,A)-3*mul(N,B)+(3*h+14)*KK+4*KJ+12*KN-64*JJ+48*JN+a*K+c*N
  J0=J
  J=(-D*pow(b,-1,p))%p
 assert np.array_equal(J0,J)
 Z=9*(4*mul(N,A)-3*mul(J,B))+(9*h-342)*JN+24*KN+108*KJ+864*KK
 W=9*(8*mul(A,A)-3*mul(B,B))+mul(96*K+(36*h-1368)*J+1152*N,A)+216*mul(K,B)+(9*h*h-684*h+26420)*KK+(24*h-912)*KJ+(288*h-10944)*JN+768*KN
 return [K,J,N,A,B,Z%p,W%p],mul
def test(d,e,h,w,M):
 L,mul=local(d,e,h,M)
 H=asymp(d,e,h)
 n=len(L[0])
 first=L[0]*0
 first[0]=1
 X={(): (first,np.array([1],dtype=np.int64))}
 for ideg in range(1,w+1):
  for i in range(ideg+1):
   for t in ((),(1,)):
    for tt in [(),(2,),(3,),(4,),(5,),(2,5)]:
     j=ideg-len(t)-len(tt)-i
     if j<0: continue
     z=(0,)*i+t+tt+(6,)*j
     u,v=X[z[:-1]]
     X[z]=mul(u,L[z[-1]]),np.convolve(v,H[z[-1]])%p
 A=np.array([np.r_[u,v if len(z)==w else np.zeros(3*w+1,dtype=np.int64)] for z,(u,v) in X.items()])
 assert A.shape==(866,898) and n==861
 # Gauss elimination in the local block, tracking leading profiles.
 for i in range(n):
  k=i+np.flatnonzero(A[i:,i])[0]
  A[[i,k]]=A[[k,i]]
  A[i]=A[i]*pow(int(A[i,i]),-1,p)%p
  A[i+1:,i:] -= A[i+1:,i,None]*A[i,i:]
  A[i+1:,i:]%=p
 A%=p
 assert not np.any(A[n:,:n])
 x=S.symbols("x")
 ys=[S.Poly(sum(int(a)*x**t for t,a in enumerate(z)),x,modulus=p) for z in A[n:,n:]]

 assert ys[0].degree()==ys[-1].degree()==36
 assert ys[0].gcd(ys[-1]).degree()==0
 print((d,e,h), "rank 861, degrees 36,36, resultant mod 1009 =", int(ys[0].resultant(ys[-1]))%p,flush=True)

def audit():
 K,J,N=S.symbols("K J N")
 zero=[]
 for d,e in itertools.product(range(2),repeat=2):
  values=[]
  for h in range(-18-d,3+d):
   polys=[S.Poly(g,K,J,N) for g in forms(K,J,N,d,e,h)]
   c=2*(h*h+6*h-27*e)
   assert polys[-1].nth(0,0,0)==c and abs(c)<=494
   values.append(c)
   if c==0:
    zero.append((d,e,h))
    assert all(sum(map(abs,f.coeffs()))<=2**j for f,j in zip(polys,[0,0,0,2,2,11,17]))
    assert sum(a*a for a in polys[-1].coeffs())<2**18
  print("d,e =",d,e,"constants from h =",-18-d,":",*values)
 assert zero==[(0,0,-6),(0,0,0),(0,1,-9),(1,0,-6),(1,0,0),(1,1,-9),(1,1,3)]
 # Verify the cancellations symbolically in the actual field.
 r,s=S.sqrt(2),S.sqrt(3)
 P,M,d,e,h=S.symbols("P M d e h")
 tau=(114-3*h-4*r-12*s-48*r*s)/6
 U=(4*P-tau-M/K)/3
 for i,f in enumerate(forms(K,r*K+P,s*K+U,d,e,h)):
  f=f.expand()
  assert not any(f.coeff(K,j) for j in (2,3,4))
  g=f.coeff(K,1)
  assert S.degree(g,P)<=3 and S.degree(g,M)<=1
  if i==7:assert g.coeff(M)==6 and S.degree(g,P)<=2
  assert all(a+b*2<=3 for a,b in S.Poly(g,P,M).monoms())
 C=sum(17*j+t for i in range(13) for j in range(13-i) for a in [0,1]
       for b,t in [(0,0),(1,0),(1,2),(1,2),(1,11),(2,11)] if i+j+a+b<=12)
 assert C==55494 and C+9*math.comb(42,3)<160000
 assert 6*18**8<2**37 and math.factorial(72)<2**400
 assert (162000*72+400)*4+1000<47000000
 assert (12*50000000+162000)*625 < 183*41*50000000
 print('Symbolic cancellations and height budgets passed. Nonzero constants:',88-len(zero))
 return zero
if __name__=='__main__':
 for shift in audit():test(*shift,12,41)
