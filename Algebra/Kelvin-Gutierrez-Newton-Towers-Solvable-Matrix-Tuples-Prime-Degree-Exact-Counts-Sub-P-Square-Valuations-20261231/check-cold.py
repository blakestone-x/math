from fractions import Fraction
from math import comb
def vp(z,p):
    if z==0:return None
    n,d=abs(z.numerator),z.denominator
    a=0
    while n%p==0:n//=p;a+=1
    while d%p==0:d//=p;a-=1
    return a
def check(p,m,f):
    q=p**f;a=q**(m-1);S=(q**m-1)//(q-1)
    C1=q**(p-1)*(q**m-1)*q**p*(q**(p*(m-1))-q**(m-1))
    C2=q**(p-2)*(q**m-1)*(q**m-q)*(q**(p*m)-q**(p+m))
    I=Fraction(C1+C2,(q-1)*q**(2*p-3))
    H=Fraction((q**m-1)*(q**m-q)*q**m,q*(q*q-1))
    Asp=Fraction((q**m-1)*q**(m+2)*(a-1)**2,2*(q-1))
    Ans=Fraction((q**m-1)*q**(m+2)*(a*a-1),2*(q+1))
    A=Fraction(q**(2*m)*(q**m-1)*((q+1)*q**((p-1)*(m-1))-q**m-1),q*q-1)
    assert I==S*q**(m+1)*(a**p-q*a+q-1) and A==I-q*H-Asp+Ans and vp(A,p)==2*m*f
    # Derive P coefficients by integer polynomial division of A numerator by (x²−1)(x−1).
    K=(p-1)*(m-1);N=2*m+m+K+1
    # (x^m−1)*((x+1)x^K−x^m−1)*x^(2m)
    vals={}
    for i,c in [(m,1),(0,-1)]:
        for j,d in [(K+1,1),(K,1),(m,-1),(0,-1)]:
            vals[i+j+2*m]=vals.get(i+j+2*m,0)+c*d
    # denominator (x²−1)(x−1)=1−x−x²+x³, solve from low end
    P=[]
    for i in range(N+1):
        P.append(vals.get(i,0)+(P[i-1] if i>=1 else 0)+(P[i-2] if i>=2 else 0)-(P[i-3] if i>=3 else 0))
    assert P[-3:]==[0,0,0] and min(P)>=0 and sum(c*q**i for i,c in enumerate(P))==A/(q-1)
    weights=[i for i,c in enumerate(P) for _ in range(c)]
    T=[0]
    for w in weights[:p-1]: T.append(T[-1]+w)
    z=[1]+[0]*(p-1)
    for w in weights:
        for j in range(p-1,0,-1):z[j]-=q**w*z[j-1]
    assert all(vp(Fraction(z[j]),p)==f*T[j] for j in range(p))
    nmax=p*p-1
    b=[Fraction(1)]
    for n in range(1,nmax+1):b.append(b[-1]*q**m/(1-q**n))
    B=[sum(z[j]*b[n-p*j] for j in range(n//p+1)) for n in range(nmax+1)]
    aa=[Fraction(1)]
    for n in range(1,nmax+1):
        E=m*(n%p)+T[n//p]
        assert vp(B[n],p)==f*E
        aa.append(-sum(B[k]*q**((m-1)*k*(n-k))*aa[n-k] for k in range(1,n+1)))
        assert vp(aa[n],p)==f*E
    return nmax
cases=0;ns=0
for p in [3,5,7]:
    for m in range(2,7):
        for f in [1,2]:
            ns+=check(p,m,f);cases+=1
print('PASS',cases,'fixtures',ns,'exact recurrence degrees')

