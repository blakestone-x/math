"""Independent symbolic and numerical evaluation of the k>=8 trial."""
import sympy as s
import mpmath as m
z,k=s.symbols('z k',positive=True)
w=2*k*z**2*(1-z)**2*(1+3*z)*s.exp(-k*z)
a=s.expand((w.diff(z,2)/k-k*w)**2/8)
D=s.integrate(a,(z,0,1)).simplify()
print(D)
p=[2,6,-51,-180,3240,-13500,20250]
q=[32,264,1569,6300,16740,27000,20250]
assert s.simplify(D-sum((j-l*s.exp(-2*k))/(2*k**(i+1)) for i,(j,l) in enumerate(zip(p,q))))==0
m.mp.dps=45
E=m.euler-m.harmonic(7)+sum(p[i]*m.zeta(i+1,8)/2 for i in range(1,7))-sum(q[i]*m.lerchphi(m.exp(-2),i+1,8)*m.exp(-16)/2 for i in range(7))
def S(r):
    x=m.exp(-2*r)
    return x**8*(64-111*x+49*x*x)/(1-x)**3
def V(r):
    return 4*r**3*(1-r)**4*(34+(1+3*r)**2*S(r)+(4-3*r)**2*S(1-r))
A=m.quad(lambda r:(1/V(r)-1)/r if r>m.mpf('1e-20') else -2,[0,.1,.25,.5])
G=lambda t:m.exp(-2*t)*(1+2*t+2*t*t)
I=m.quad(lambda t:1/(m.mpf('.5625')+t*(1-G(t))),[0,1])+m.quad(lambda t:1/(m.mpf('.5625')+t*(1-G(t)))-1/t,[1,10,m.inf])
center=m.mpf(136)*247/36000
c=(E+center+A+I-m.log(2)-2*m.log(m.mpf(16)/9))/4-3*m.log(2)
print('E,center,A,I,c',E,center,A,I,c)
