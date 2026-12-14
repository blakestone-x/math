"""2817 exact clipped-disk and reflected-pocket lower comparisons."""
from fractions import Fraction as Q

def atan_box(x,n):
    a=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(n))
    b=a+(-1)**n*x**(2*n+1)/(2*n+1)
    return min(a,b),max(a,b)

if __name__=='__main__':
    if not __debug__:raise RuntimeError('assertions must be enabled')
    pi_lo=16*atan_box(Q(1,5),20)[0]-4*atan_box(Q(1,239),12)[1]
    assert pi_lo>Q(314159,100000)
    t=Q(3,5)
    u=Q(643,1000)
    assert 0<u<pi_lo/2 and u-u**3/6+u**5/120<t
    B,C=Q(3012,1000),Q(3282,1000)
    assert B*B/4<pi_lo/4+u+t*Q(4,5)+t*t
    assert C*C/4<pi_lo/2+u+t*Q(4,5)
    A=Q(1,10)
    a,b,c,d=(Q(v,10000) for v in (3162,4472,5477,6324))
    for i,x in enumerate((a,b,c,d),1):assert x*x<i*A
    p,s2,s3=Q(56,100),Q(1414,1000),Q(1732,1000)
    assert p*p<pi_lo*A and s2*s2<2 and s3*s3<3
    Y=Q(5797,5000) # exact existing 2747 local Y lower, used independently of q_D
    z=[
      B*(2*b+2*a)+4*C*a-4*t+4*p,
      B*(d+3*a)+3*C*a-4*t+p*(1+2*s2+s3),
      B*(c+3*a)+4*C*a-4*t+2*Y,
    ]
    T=Q(8459412,1000000)
    assert z==[Q(85897952,10**7),Q(85888772,10**7),Q(85767292,10**7)] and min(z)>T
    for k,v in zip(('2,1+1','1,3','1,2'),z):print(k,int(v*10**7),'over',10**7)
    print('all strict floors exceed twice 4.229706')
