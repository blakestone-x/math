"""Independent diagnostic via digamma and width derivatives."""
import mpmath as mp
from poles import cases
mp.mp.dps=54
Q=mp.mpf('.75')
pi=mp.pi
c=pi**2/6
xi=Q/(4*c)
p2=Q*(1-(xi+mp.sqrt(1-xi+xi*xi))/(2*(1-xi)))
print('Two-probe power',mp.nstr(p2,17))
for line in cases.splitlines():
    p,v,n,g,s,k=map(mp.mpf,line.split())
    I=p/v
    A=mp.sqrt(4-(Q+I**2/2)/c)
    B=mp.sqrt(1+(Q-p-I**2/2)/c)
    def pair(h,t):
        z=mp.digamma(.5+(h+1j*(t+I))/(2*pi*A))-mp.digamma(.5+(h+1j*(t-v-I))/(2*pi*B))
        cur=-h*z.imag
        return mp.mpc(cur,t*cur+h*h*(z.real+mp.log(A/B)))
    def column(t):
        f=lambda x:pair(x,t)
        coef=[mp.mpf(1)]
        for i in range(1,int(n)):
            a=[mp.mpf(0)]*(i+1)
            for j,q in enumerate(coef):
                a[j]+=q*(1-mp.mpf(j)/(2*i))
                a[j+1]-=q/(2*i)
            coef=a
        return sum(a*g**i*mp.diff(f,g,i) for i,a in enumerate(coef))
    residual=lambda t:(lambda y:y.imag-Q*y.real/I)(column(t))
    w=mp.mpf('1e-8' if n==1 or p==mp.mpf('.22') else '1e-9')
    center=mp.findroot(residual,(s-w,s+w))
    weight=I/(column(center).real*k)
    assert abs(center-s)<w and 0<weight<1
    print(line.split()[0],int(n),mp.nstr(center,18),mp.nstr(weight,17))
    assert abs(k*weight*column(center).imag-Q)<1e-39
