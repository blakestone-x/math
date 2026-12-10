from math import comb,gcd,prod
# Direct differentiation of defining EGF (not the short recurrence).
C=[comb(2*n,n)//(n+1) for n in range(130)]
a=[1]
for n in range(128):
    f=1; v=0
    for j in range(n+1):
        v+=f*C[j+1]*a[n-j]
        f*=n-j
    a.append(v)
def block(k,length):
    a,b=0,1
    for n in range(length):
        yield b
        a,b=b,((n*n+7*n+1)*b-2*n*n*(2*n+1)*a)%k
assert [v%1000000007 for v in a]==list(block(1000000007,len(a)))
from fractions import Fraction as F
from math import factorial
for n in range(1,129):
    lhs=sum((-1)**(n-1-j)*(comb(2*n+1,j)-(comb(2*n+1,j-1) if j else 0))*factorial(n-1)//factorial(n-1-j) for j in range(n))
    assert lhs==a[n]
def period(k):
    return 1 if k<=2 else k*(1+k%2)
# Minimal period on two copies of the claimed complete block via prefix function.
for k in range(1,1001):
    L=period(k); x=list(block(k,2*L)); pre=[0]*len(x)
    if k==1:x=[0]*len(x)
    for i in range(1,len(x)):
        j=pre[i-1]
        while j and x[i]!=x[j]: j=pre[j-1]
        pre[i]=j+(x[i]==x[j])
    assert len(x)-pre[-1]==L,(k,pre[-1])
ps=[p for p in range(2,101) if all(p%d for d in range(2,int(p**.5)+1))]
free=[]; witnesses=[]
for p in ps:
    r=[i for i in range(p) if a[i]%p==0]
    if r:witnesses.append((p,r[0]))
    else:free.append((p,prod(a[i]%p for i in range(p))%p))
assert [p for p,v in free]==[2,5,13,29,31,37,41,43,53,71,97]
print('Independent EGF, Lagrange and short recurrence agree through 128.')
print('Exact least periods agree for moduli 1..1000.')
print('Prime nondivisors <=100, product checks:',free)
print('Other primes <=100, first index divisible:',witnesses)
