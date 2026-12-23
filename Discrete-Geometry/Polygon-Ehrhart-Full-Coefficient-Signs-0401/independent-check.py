from math import factorial
from fractions import Fraction
N=120
# determinant recurrence independently via tridiagonal expansion: D_m=(2-z)D_{m-1}-D_{m-2}, D_0=1, D_1=1-z
dm2=[1];dm1=[1,-1];trace=[[0]*(2*N+4) for _ in range(N+1)]
for m in range(1,2*N+4):
    if m==1: d=dm1
    else:
        d=[0]*(min(m,N)+1)
        for j in range(len(d)):
            d[j]=2*(dm1[j] if j<len(dm1) else 0)-(dm1[j-1] if 0<j<=len(dm1) else 0)-(dm2[j] if j<len(dm2) else 0)
        dm2,dm1=dm1,d
    t=[0]*(N+1)
    for k in range(1,N+1):
        t[k]=-(k*d[k] if k<len(d) else 0)-sum(d[i]*t[k-i] for i in range(1,min(k,len(d))))
        trace[k][m]=t[k]
st=[[1]]
for j in range(1,2*N+3):
    old=st[-1];st.append([-(j-1)*(old[i] if i<len(old) else 0)+(old[i-1] if i>0 else 0) for i in range(j+1)])
count=0
for n in range(3,N+1):
    deg=2*n+2
    y=[sum((t+2-m)*trace[n][m] for m in range(1,t+2)) for t in range(deg+1)]
    dif=[]
    while y:
        dif.append(y[0]);y=[y[i+1]-y[i] for i in range(len(y)-1)]
    for r in range(deg+1):
        val=sum(dif[j]*st[j][r]*(factorial(deg)//factorial(j)) for j in range(r,deg+1))
        expected=-1 if 1<=r<=2*n-25 and (n-r//2)%2 else 1
        assert val*expected>0,(n,r,val)
        count+=1
print("independent recurrence and signed Stirling interpolation PASS: ",count,"coefficients through",N)
# exact Bernoulli rational via generating-function inverse independently
# B_n/n! coefficients of inverse series of (exp(t)-1)/t
b=[Fraction(1)]
for n in range(1,27):
    b.append(-sum(b[i]/factorial(n+1-i) for i in range(n)))
def bnorm(h,x):return sum(b[i]*x**(h-i)/factorial(h-i) for i in range(h+1))
vals=[Fraction(1)]
for h in range(1,27):vals.append(Fraction(5,2)*bnorm(h-1,Fraction(5,2))+(1-h)*bnorm(h,Fraction(5,2)))
r=[q*Fraction(44,7)**i for i,q in enumerate(vals)]
assert min(vals)>0
U=[72,200,1100,4100,12600,30000,53000]
for k,u in enumerate(U,1):assert max(r[max(0,27-2*k):])<u
assert max(r)<66000
for h,cap in [(27,6),(28,3)]:
    p=Fraction(22,7)
    assert 4*p*p*(2*p**(h-2)+(3*p)**(h-2))/factorial(h-2)<cap
x=Fraction(5,24)
bound=Fraction(101,100)*sum(Fraction(u,25)*x**k/factorial(k) for k,u in enumerate(U,1))+2*Fraction(66000,25)*x**8/factorial(8)/(1-x/9)
assert bound<1
print('independent normalized Bernoulli and exact majorants PASS:',bound)

