"""Estimate jumps for three point potentials using transfer matrices and one-sided samples."""
import mpmath as m

def main():
    m.mp.dps = 65
    atoms = [(m.mpf(a), m.mpf(v)) for a,v in
             [('0.45','0.55'), ('1','-0.35'), ('1.8','0.30')]]
    # The negative part has relative form bound .35 by |u(a)|^2 <= a int u'^2.
    # Thus the second scaled eigenvalue is at least 2.6 pi². Only the first
    # eigenvalue can be in the tested range.
    def scaled(radius):
        def boundary(z):
            k = z/radius
            x,u,d = 0,0,1
            for a,v in atoms+[(radius,0)]:
                if a > radius:
                    continue
                angle = k*(a-x)
                s,c = m.sin(angle),m.cos(angle)
                u,d = c*u+s*d/k, c*d-k*s*u
                d += v*u
                x = a
            return u
        z = m.findroot(boundary,(m.mpf(3),m.mpf('3.4')),tol=m.mpf('1e-54'))
        assert 0 < z < m.mpf('1.5')*m.pi and abs(boundary(z)) < m.mpf('1e-50')
        return z*z
    n = 7
    inv = m.matrix([[m.mpf(i)**j for j in range(n)] for i in range(n)])**-1
    print('Point defects from the moving first eigenvalue, 65 decimal digits')
    print('position  actual  estimated   absolute_error')
    for a,truth in atoms:
        errors=[]
        for h in [m.mpf('0.0001'),m.mpf('0.00001')]:
            def fit(h):
                y = inv*m.matrix([scaled(a*m.exp(i*h)) for i in range(n)])
                return y[0],y[1]/h,2*y[2]/h**2
            left,right = fit(-h),fit(h)
            assert abs(left[1]-right[1]) < m.mpf('1e-15')
            value = (right[2]-left[2])/(2*a*(2*left[0]-left[1]))
            errors.append(abs(value-truth))
        print(m.nstr(a,4),m.nstr(truth,4),m.nstr(value,19),m.nstr(errors[-1],4))
        assert errors[-1] < m.mpf('1e-16') and errors[-1] < errors[0]/1000
    print('Finite one-sided differences at known locations. No measurement noise.')

if __name__ == '__main__':
    main()
