from fractions import Fraction as F
from math import isqrt
from itertools import product
def ceil_sqrt(x):
    t=isqrt(x.numerator//x.denominator)
    return t+(t*t<x)
def floor_sqrt(x):return isqrt(x.numerator//x.denominator)
def rootpow(n,p,q):
    z=n**p
    for _ in range(q.bit_length()-1):z=isqrt(z)
    return z
def point2(lo,hi,mean):
    assert lo<=mean<=hi
    if lo==hi:return [(lo,F(1))]
    return [(lo,F(hi-mean,hi-lo)),(hi,F(mean-lo,hi-lo))]
def moments(dist,mean):
    return [sum(pr*(val-mean)**d for val,pr in dist) for d in (1,2,3)]
for d in (1,2):
 z=4**(8*d+7)+1
 for p,n,mu in ((F(1,3),6*z*z,4*z),(F(1,4),4*z*z,3*z)):
    B=4**d;assert B**16<=n<(4*B)**16 and mu**2==12*p*(1-p)*n
    qmat=[[0]*B for _ in range(B)];raw=[]
    for e in range(1,d+1):
      h=4**e
      for l in range(0,B,h):
        us,vs,ws=[[0]*l+[vec[4*i//h] for i in range(h)]+[0]*(B-l-h) for vec in ((1,-1,-1,1),(1,-3,3,-1),(3,1,-1,-3))]
        raw.extend(((us,h,1),(vs,5*h,1),(ws,5*h,0)))
        for j in range(l,l+h):
          for i in range(l,l+h):qmat[j][i]+=B//h*(us[j]*vs[i]-vs[j]*us[i])
    assert all(sum(row)==sum(i*x for i,x in enumerate(row))==0 for row in qmat)
    assert sum(qmat[j][i] for j in range(B) for i in range(j))==B*B*d//4
    assert sum(qmat[j][i] for j in range(B) for i in range(B) if j+i<B-1)==0
    q=F(mu,n);theta=(p-q/2)/(1-q);jrank=int(n*p)
    # direct categorical centered third tensor
    cat3={(i,j,k):sum((F(x==i)-F(1,B))*(F(x==j)-F(1,B))*(F(x==k)-F(1,B))/B for x in range(B)) for i,j,k in product(range(B),repeat=3)}
    for m in (mu-rootpow(n,5,16),mu-1,mu,mu+1,mu+rootpow(n,5,16)):
      N=n-m;r=B*(m//(8*B));rem=m-8*r;Vmid=4*r//B;amp=isqrt(Vmid//(5*B));eta=5*B*amp*amp
      Y=[[amp*x for x in row] for row in qmat]
      vars=[F(Vmid-eta if sel else Vmid,norm) for _,norm,sel in raw];T=[ceil_sqrt(x) for x in vars]
      assert all(8*r//B-2*r//B-max(abs(row[i]) for row in Y)-sum(t*abs(a[i]) for (a,_,_),t in zip(raw,T))>0 for i in range(B))
      for i,j in product(range(B),repeat=2):
        mcov=F(sum(row[i]*row[j] for row in Y),B)+sum(v*a[i]*a[j] for (a,_,_),v in zip(raw,vars))+F(4*r+rem,B)*(int(i==j)-F(1,B))
        assert mcov==F(m,B)*(int(i==j)-F(1,B))
      for i,j,k in product(range(B),repeat=3):
        # signed main exact cancellation; independent symmetric coefficients third zero
        main=sum(F(S**3*row[i]*row[j]*row[k],2*B) for row in Y for S in (-1,1))
        assert main+(8*r+rem)*cat3[i,j,k]==m*cat3[i,j,k]
      s=rootpow(n,1,4);u,v=divmod(N,s**3)
      M0=(s**3-s)*u*theta;V0=(s**3-s**2)*u*theta*(1-theta)
      flo=M0.numerator//M0.denominator;f=M0-flo
      d1=point2(0,1,f);m1=moments(d1,f)[2]
      if m1:
        d2=point2(-1,1,f) if f<F(1,2) else point2(0,2,f);m2=moments(d2,f)[2];w=-m2/(m1-m2)
        dist=[(x+flo,pr*w) for x,pr in d1]+[(x+flo,pr*(1-w)) for x,pr in d2]
      else:dist=[(x+flo,pr) for x,pr in d1]
      assert all(pr>=0 for x,pr in dist) and sum(pr for _,pr in dist)==1
      mean,v0,skew=moments(dist,M0);assert mean==skew==0
      t=2*(floor_sqrt(12*(V0-v0-1)/(B*B-1))//2)
      V1=V0-v0-F(t*t*(B*B-1),12);W=ceil_sqrt(V1);assert V1>=1
      assert t%2==0 and W*W>=V1
      assert (s*u+v)*theta+M0==N*theta
      assert (s*s*u+v)*theta*(1-theta)+v0+V1+F(t*t*(B*B-1),12)==N*theta*(1-theta)
      assert (s**3*u+v)*theta*(1-theta)*(1-2*theta)+skew==N*theta*(1-theta)*(1-2*theta)
      assert min(x for x,pr in dist)-W-t*(B-1)//2>=0
      assert s*u+v+max(x for x,pr in dist)+W+t*(B-1)//2<=N
      for i in range(B):
        assert sum((B-1-2*j)*Y[j][i] for j in range(B))==0
        for k in range(B):
           assert sum(S**3*(B-1-2*j)*Y[j][i]*Y[j][k] for S in (-1,1) for j in range(B))==0
        assert sum(S**3*(B-1-2*j)**2*Y[j][i] for S in (-1,1) for j in range(B))==0
      # rank good-event sufficient bounds, no simulation
      noise=2*rootpow(n,13,32)+W+2;znoise=2*rootpow(n,5,16)
      for J,S in product(range(B),(-1,1)):
        Jstar=J if S==1 else B-1-J
        xc=F(S*t*(B-1-2*J),2);rankc=F(jrank)-N*theta-xc
        def prefix_bounds(h):
            Hbound=sum(Tv*abs(sum(vec[:h])) for (vec,_,_),Tv in zip(raw,T))
            base=8*r//B*h+S*sum(Y[J][:h]);dev=znoise if 0<h<B else 0
            return base-Hbound-dev+(rem if h==B else 0),base+Hbound+dev+(rem if h else 0)
        assert rankc-noise>prefix_bounds(Jstar)[1] and rankc+noise<=prefix_bounds(Jstar+1)[0],(d,p,m,J,S,rankc,noise,prefix_bounds(Jstar),prefix_bounds(Jstar+1))
    print('PASS',p,'B',B,'n',n,'5 typical m incl endpoints, covariance, full cubic tensors, exact outer fractional mean and rank bounds',flush=True)


