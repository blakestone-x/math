from fractions import Fraction as F
from itertools import product
from math import lcm
import random
def inverse(A):
    n=len(A);B=[list(map(F,row))+[F(i==j) for j in range(n)] for i,row in enumerate(A)]
    for i in range(n):
        j=next(j for j in range(i,n) if B[j][i]);B[i],B[j]=B[j],B[i];d=B[i][i]
        B[i]=[x/d for x in B[i]]
        for j in range(n):
            if j==i:continue
            r=B[j][i]
            if r:B[j]=[u-r*v for u,v in zip(B[j],B[i])]
    return [row[n:] for row in B]
def norm(A):
    n=len(A);d=lcm(*(x.denominator for row in A for x in row))
    B=[[int(x*d) for x in row] for row in A]
    best=max(sum(abs(sum(a*z for a,z in zip(row,sign))) for row in B) for sign in product((-1,1),repeat=n))
    return F(best,d)
def test(a):
    m=len(a);W=sum(a);K=2*(W+1)**2;eps=F(1,4);eta=F(1,4*m)
    part=any(sum(x*y for x,y in zip(a,s))==0 for s in product((-1,1),repeat=m))
    star=[[F(-1,eps**2)+F(sum(x*x for x in a),K*eps**2)]+[F(x,K*eps) for x in a]]
    star.extend([[F(a[i],K*eps)]+[F(i==j,K) for j in range(m)] for i in range(m)])
    N=norm(inverse(star))
    threshold=F(m*K)+F(1,16)-F(1,4)
    assert (N>threshold)==part and N!=threshold
    dstar=min(abs(sum(x*y for x,y in zip(a,s))) for s in product((-1,1),repeat=m))
    assert N==(F(m*K)+eps**2 if dstar==0 else m*K-(dstar-eps)**2)
    T=16*m*m*(W+1)**2
    A=[[F(0) for _ in range(2*m)] for _ in range(2*m)]
    # interleaved c_i,l_i order, after the core congruence
    for i,ai in enumerate(a):
        c=2*i;l=c+1
        A[c][c]=(T*((i>0)+(i<m-1))-F(1,m)+F(ai*ai,K))/eta**2
        A[l][l]=F(1,K)
        A[c][l]=A[l][c]=F(ai,K*eta)
        if i:A[c][c-2]=A[c-2][c]=-F(T,eta**2)
    assert all(x==0 for i,row in enumerate(A) for j,x in enumerate(row) if abs(i-j)>2)
    assert all(A[i][j]==A[j][i] for i in range(2*m) for j in range(2*m))
    M=inverse(A);C=norm(M)
    assert C!=threshold and ((C>threshold)==part)
    lim=[[F(0)]*(2*m) for _ in range(2*m)]
    for i in range(m):
        for j in range(m):
            lim[2*i][2*j]=-eta**2
            lim[2*i][2*j+1]=eta*a[j]
            lim[2*i+1][2*j]=eta*a[i]
            lim[2*i+1][2*j+1]=F(K*(i==j)-a[i]*a[j])
    err=norm([[M[i][j]-lim[i][j] for j in range(2*m)] for i in range(2*m)])
    assert err<F(1,8)
    assert abs(C-norm(lim))<=err
    return 2**(m+1)+3*2**(2*m),part
if __name__=="__main__":
    rng=random.Random(6159);n=0;corners=0;yes=0
    for m in range(2,7):
        for _ in range(20 if m<=4 else 8):
            a=[rng.randrange(1,24) for _ in range(m)]
            c,p=test(a);corners+=c;yes+=p;n+=1
    print(f"partition instances={n}; yes={yes}; independent exact inverse sign-norm evaluations={corners}; star formula, bandwidth-two gap, exact inverse norm error PASS")
