"""Numerical scalar inequality witness for separated support; NOT evolution."""
import mpmath as m
m.mp.dps=100
M0=m.mpf(1); P=m.mpf('.5'); M=M0+P
Rd=m.mpf('2.8')
def x(r):return r+2*M0*m.log(r/(2*M0)-1)
for delta in ['.025','.002','1e-7']:
    R1=2*M0*(1+m.mpf(delta))
    R2=2*M0*(1+2*m.mpf(delta))
    d=min(1-2*M0/R1,m.mpf('.5'))
    c=m.sqrt(3)/2*m.sqrt(d)*m.exp(-2*M/(d*R1))
    # tiny but strictly positive angular momentum support; choose L_i to cap exponential cost
    L_i=c*R1**2
    wmin=2/m.sqrt(d)*m.sqrt(1+L_i/R1**2)
    wmax=2*wmin
    Ci=m.sqrt(1+wmax*wmax)*m.exp(L_i/(2*c*R1**2))
    vi=m.sqrt(1-d/Ci**2); vo=(1+vi)/2
    B=max(8*M,4*Rd)
    def b(B):return m.sqrt(1-4*M/B)*m.exp(-4*M/(B*(1-4*M/B)))
    for _ in range(1000):
        if b(B)>vo:break
        B*=2
    else: raise AssertionError()
    Qo=max(3,2/m.sqrt(1-(vo/b(B))**2))
    assert m.sqrt(1-Qo**-2)*b(B)>vo
    assert B/2>R2 and vo>vi
    delay=x(Rd)-x(R2)
    print('delta=',delta,'log10 B/M=',m.nstr(m.log10(B/M),7),'delay/M0=',m.nstr(delay/M0,7))
print('PASS separated-pulse scalar inequalities (not realistic particle support or PDE checks)')
# Fixed pulse variant; all numbers in total-M units
Q=m.sqrt(m.mpf('.8'))*m.sqrt(1+m.mpf('.75')**2/m.mpf('1.01'))
c=m.sqrt(1-Q**-2)*m.sqrt(m.mpf('.8'))*m.exp(-2/(m.mpf('.8')*10))
C=m.sqrt(1+m.mpf('.8')**2)*m.exp(1/(2*c*10**2))
vi=m.sqrt(1-m.mpf('.8')/C**2)
b=m.sqrt(m.mpf('.96'))*m.exp(-4/(100*m.mpf('.96')))
qo=m.sqrt(m.mpf('.98'))*m.sqrt(1+9/m.mpf('1.0001'))
vo=b*m.sqrt(1-qo**-2)
assert Q>1.11 and c>.3 and C<1.31 and vi<.74 and b>.93 and qo>3.12 and vo>.88
print('PASS fixed pulse speed margins: inner <=',m.nstr(vi,8),'outer >=',m.nstr(vo,8))
