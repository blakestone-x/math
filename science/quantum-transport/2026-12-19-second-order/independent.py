"""Independent algebraic and high-precision checks, outside proof dependencies."""
from sympy import symbols, I, im, re, expand, series, oo, factor, sqrt, Matrix
from mpmath import mp

if not __debug__:
    raise RuntimeError('Enable assertions')


def jacobian():
    F,d,r,w,v=symbols('F d r w v',real=True)
    u=1+r
    y=1-r
    A=-d*u/F
    B=-d*y/F
    za=-d/A
    zb=-v/B
    zab=(d-v)/(B-A)
    residual=Matrix([(1+w)*za-w*zab,(1-w)*zb+w*zab])
    var={w:r,v:-d}
    assert all(factor(x)==0 for x in residual.subs(var))
    J=residual.jacobian([w,v]).subs(var)
    assert factor(J.det()+F**2/(d*r*u*y))==0
    print('Nondegenerate return Jacobian passed.')


def costs():
    mp.dps=70
    v=mp.findroot(lambda z: z*mp.tanh(z/2)-3,3)
    g=lambda z:1/(4*mp.cosh(z/2)**2)
    def cost(f,r):
        # Direct substitution of three signed currents and actual slope gaps.
        a=(0,-(1+r)/f,-(1-r)/f)
        b=(0,1,-1)
        result=0
        for i,j,charge in [(0,1,1+r),(0,2,1-r),(1,2,r)]:
            gap=a[j]-a[i]
            Z=(b[i]-b[j])/gap
            result+=mp.sqrt(abs(charge)**3*abs(gap)/g(v+Z))
        return 2*mp.sqrt(mp.mpf('1.5')*v*g(v))*result
    for F,R,low in [(4.72,-1.52,"10.56331502806"),
                    (1.55,-.29,"8.9168636931798"),
                    (.75,.15,"13.56056254609"),
                    (.91,1.12,"40.31853513912")]:
        x,y=mp.findroot(lambda f,r:(mp.diff(lambda t: cost(t,r),f),mp.diff(lambda t:cost(f,t),r)),
                        (F,R),tol=mp.mpf("1.e-55"))
        val=cost(x,y)
        assert mp.mpf(low)<val<mp.mpf(low)+mp.mpf("1.e-11")
        print(*(mp.nstr(t,30) for t in [x,y,val]))


if __name__=='__main__':
    jacobian()
    costs()
