from fractions import Fraction as Q
from math import isqrt

if not __debug__: raise RuntimeError('Run with assertions')
a=Q(57,100); p=Q(13,100); alpha=Q(86603,100000)
assert Q(86602,100000)**2<Q(3,4)<alpha*alpha and alpha+p<1
M=100000; U=10**9
# r[k] is a right sum on [0,k/M] in units 1/(MU).
r=[0]
for j in range(1,M+1):
    r.append(r[-1]+isqrt((M*M-j*j)*U*U)//M)
m=86603; k=13000
assert Q(m,M)==alpha and Q(k,M)==p
cap=Q(127,100)
small=Q(13,10)*a+Q(r[9*m//10],m*U)
wide=Q(13,40)+Q(r[7*m//20]+r[13*m//20],m*U)
assert small>cap and wide>cap
N=300
assert N%20==0
best=100*U; at=None; boxes=0
for i in range(N//10,13*N//20):
    # i/N <= B <= (i+1)/N ; j/N <= t <= (j+1)/N.
    z=m*(i+1)+k*N
    first=U*57*k*N//(100*M*(i+1))
    Jbase=r[m+k]-r[m]
    for j in range(N):
        second=r[m*(N*N-(i+1)*(j+1))//(N*N)]//m
        third=i*r[z*j//(N*N)]//z
        fourth=i*(Jbase+r[m+k]-r[m+(k*(j+1)+N-1)//N])//(N*k)
        s=first+second+third+fourth
        if s<best: best=s;at=(i,j)
        boxes+=1
print('Small and wide guards:',small,wide)
print('Cap boxes:',boxes,'minimum lower bound:',Q(best,U),'at:',at,'on grid',N)
assert Q(best,U)>cap
assert Q(1,2)+4*a*Q(86602,100000)+2*cap>Q(5001,1000)
