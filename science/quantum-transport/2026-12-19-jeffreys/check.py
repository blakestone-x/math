"""Independent scalar quadrature for the hot and cold signs. Requires mpmath."""
import mpmath as m
m.mp.dps=45
M=m.pi**2/3
K=(7*m.pi**2-15)/240
B=(56*m.pi**2-135)/480
C=-(1151*m.pi**4-71295*m.pi**2+177975)/201600
for lam in map(m.mpf, ['.001','-.001','.0001','-.0001']):
    def sample(x):
        h=m.tanh(x/2)
        rhs=lam*x
        d=rhs/2
        for _ in range(6):
            d-=(d+m.sinh(d)+h*(m.cosh(d)-1)-rhs)/(1+m.cosh(d)+h*m.sinh(d))
        assert abs(d+m.sinh(d)+h*(m.cosh(d)-1)-rhs)<m.mpf('1e-40')
        delta=1/(1+m.exp(x))-1/(1+m.exp(x+d))
        return (x+1j*d)*delta
    result=2*m.quad(sample,[0,1,4,16,64,160])/M
    y,j=result.real,result.imag
    jf=y*(1/m.sqrt(1-2*y)-1)
    gap=(jf-j)/y**4
    print('lambda',m.nstr(lam,6),'y',m.nstr(y,10),'scaled gap',m.nstr(gap,15),'order-seven residue',m.nstr((gap-K-B*y-C*y**2)/y**3,8))
    assert abs((gap-K-B*y-C*y**2)/y**3-m.mpf('4.61570'))<m.mpf('.01')
