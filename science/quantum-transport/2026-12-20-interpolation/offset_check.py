"""Independent numerical diagnostic for the finite-offset transition."""
from mpmath import mp
mp.dps=60
sinh,cosh,coth=mp.sinh,mp.cosh,mp.coth
for b in (mp.mpf('0.5'),mp.mpf('1'),mp.mpf('1.5')):
    G=lambda z:z*coth(z)
    d=mp.findroot(lambda z:G(z)-1-b,b+1)
    C=(cosh(d)-d/sinh(d))/b
    print('b, critical d, C, a/s', *(mp.nstr(x,18) for x in (b,d,C,mp.acosh(C))))
    for v in (mp.mpf('.01'),mp.mpf('.1'),mp.mpf('.5'),1,3,10):
        u=mp.findroot(lambda z:G(z)-G(v)-b,v+b)
        c=(v*cosh(u)/sinh(v)-u*cosh(v)/sinh(u))/b
        assert c>C
        x,y=u-v,u+v
        R=lambda z:b*(cosh(z)+c)/sinh(z)
        V,U=v/sinh(v)**2,u/sinh(u)**2
        err=[R(x)-y,R(y)-x,mp.diff(R,x)+(V+U)/(coth(v)-coth(u)),
             mp.diff(R,y)+(V-U)/(coth(v)+coth(u))]
        assert max(map(abs,err))<mp.mpf('1e-48')
        assert mp.diff(R,x)*mp.diff(R,y)<1
        print(' u-v, u+v, C',*(mp.nstr(z,16) for z in (x,y,c)))
