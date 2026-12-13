"""Diagnostics for checkpoint 18. Only the last normal comparison uses floats."""
import csv
from fractions import Fraction as F
from math import comb, erf, exp, pi, sqrt

if not __debug__:
    raise RuntimeError("Keep assertions enabled.")


# Direct original words, packed by number of descents, ending in 1/2/3,
# then again in 2/3 when an earlier 32 bars each subsequent one.
assert 3**(3*34)<1<<192
A={(0,0):(1,0,0,0,0)}
empty=(0,)*5
rows={}
with open("full.txt") as data:
    for a in range(1,35):
        S={}
        for b in range(a+1):
            for c in range(b+1):
                x,y,z,e,f=A.get((b,c),empty)
                u=x+((y+z)<<192)
                x,y,z,e,f=S.get((b-1,c),empty)
                v,w=(x+y,0) if not c else (0,x+y+e+((z+f)<<192))
                x,y,z,e,f=S.get((b,c-1),empty)
                S[b,c]=u,v,x+y+z,w,e+f
        A=S
        value=sum(A[a,a])
        row=[]
        while value:
            row.append(value%(1<<192))
            value>>=192
        assert row==[int(x,16) for x in next(data).split()[2:]][::-1]
        rows[a]=row

with open('schedule.tsv') as f:
    entries=list(csv.DictReader(f,delimiter='\t'))
tests=0
for item in entries:
    if not item['k']:
        continue
    k,j=int(item['k']),int(item['j'])
    r=rows[k]
    R=F(r[j]**2,r[j-1]*r[j+1])
    d=len(r)-1
    B=F(comb(d,j)**2,comb(d,j-1)*comb(d,j+1))
    assert R==F(item['R_or_theta']) and B==F(item['B_or_beta'])
    assert R**500<B**973
    tests+=1
assert tests==36
print('Direct word rows through 34, all',tests,'singletons checked by powers.')


def sample(x,y,t):
    return [(i,j,comb(x,i)*comb(y,j)*comb(x+1,t-i-j))
            for i in range(min(x,t)+1) for j in range(min(y,t-i)+1)
            if t-i-j<=x+1]


# Check the drift sign using the exact two samples.
count=fail=0
witness=None
for x in range(1,8):
    for y in range(1,x+1):
        U,V=2*x+y+1,2*y+x+1
        for t in range(1,V):
            m,l=U-t,V-t
            weight=comb(U,t)*comb(V,t)
            N=sig=HS=JS=partial=0
            for A,B,pa in sample(x,y,t):
                for E,C,pb in sample(y,x,t):
                    H=(x-A)*l*t+(y-E)*m*t-(C+B)*l*m
                    J=(x-C)*m*t+(y-B)*l*t-(A+E)*l*m
                    HS+=H*pa*pb
                    JS+=J*pa*pb
                    if A>=C:
                        N+=pa*pb
                        sig+=(H-J)*pa*pb
                        partial+=(H**2+J**2)*pa*pb
            assert HS==-JS and HS<=0
            if t<=l:
                assert weight*sig>=N*(HS-JS)
                count+=1
            elif weight*sig<N*(HS-JS):
                fail+=1
                if witness is None:
                    witness=(x,y,t)
assert fail and count
print('Sign covariance passes',count,'cases, fails without guard',fail,
      'first failure (x,y,t)',witness)


def hyper(n,x,t):
    return [comb(x,i)*comb(n-x,t-i) if t-i>=0 else 0 for i in range(x+1)]


normal=0
for K in (430,580,1000):
    k=2*(K-1)//3
    for t in (142,K//2,K-104):
        L=K-t
        for d in (0,2,7,13,22):
            U,V=K+d,K-d
            for x in (k//2+d,k//2-d):
                a,b=hyper(U,x,t),hyper(V,x,t)
                den=sum(a)*sum(b)
                # Exact hypergeometric central moments via direct sums.
                moments=[]
                for n,pmf in ((U,a),(V,b)):
                    m=F(t*x,n)
                    v=sum((i-m)**2*w for i,w in enumerate(pmf))/sum(pmf)
                    c=sum((i-m)**3*w for i,w in enumerate(pmf))/sum(pmf)
                    assert c==v*(n-2*x)*(n-2*t)/(n*(n-2))
                    moments.append((m,v,c))
                m,v,c=moments[0]
                m-=moments[1][0]
                v+=moments[1][1]
                c-=moments[1][2]
                if v<25:
                    continue
                absolute=pos=0
                for i,u in enumerate(a):
                    if not u:continue
                    for j,w in enumerate(b):
                        absolute+=abs(i-j)*u*w
                        if i>j:pos+=u*w
                # Floating-point diagnostics only. The proof uses no normal CDF calls.
                s=sqrt(v)
                x=float(-m)/s
                approx=sqrt(2/pi)*exp(-x*x/2)+x*erf(x/sqrt(2))
                assert abs(absolute/den/s-approx)<0.16/float(v)+0.12*abs(float(c))/s**3
                prob=0.5*(1-erf((x+0.5/s)/sqrt(2)))
                assert abs(pos/den-prob)<0.08/float(v)+0.08*abs(float(c))/s**3
                normal+=1
print('Numerical Gaussian diagnostics with exact input moments',normal)
