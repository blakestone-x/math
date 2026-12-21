"""Independent partial-wave check of the acoustic constants for real layered balls.
Uses continuity of the field and its derivative at two interfaces. No integral
equation or small-contrast expansion enters the simulated measurements.
"""
import mpmath as mp

def block(l,k,r,out=False):
    # j_l, y_l (or outgoing h_l), then their derivatives with respect to r.
    t=k*r
    c=mp.sqrt(mp.pi/(2*t))
    j,y=c*mp.besselj(l+mp.mpf('.5'),t),c*mp.bessely(l+mp.mpf('.5'),t)
    jp=l*j/r-k*c*mp.besselj(l+mp.mpf('1.5'),t)
    yp=l*y/r-k*c*mp.bessely(l+mp.mpf('1.5'),t)
    if out:
        return mp.matrix([[j,j+1j*y],[jp,jp+1j*yp]])
    return mp.matrix([[j,y],[jp,yp]])

def measure(k,r,a,b,L):
    ans=0
    for l in range(L+1):
        ki,ks=k*mp.sqrt(1+a),k*mp.sqrt(1+b)
        inside=block(l,ki,r)[:,0]
        shell=block(l,ks,1)*(block(l,ks,r)**-1*inside)
        ext=block(l,k,1,True)
        def det(v,w):
            return v[0]*w[1]-v[1]*w[0]
        c=-det(shell,ext[:,0])/det(shell,ext[:,1])
        ans+=(2*l+1)*c
    return -4j*mp.pi*ans/k**3

def run():
    mp.mp.dps= 90
    print("Forward amplitudes by spherical wave matching. Two constant layers.")
    print("inner  outer   mean integral   Newton energy    ratio at threshold    ratio at 1/4")
    for a,b,r in [(1,'-.25',mp.root(mp.mpf('.2'),3)),
                  ('-.9',2,mp.mpf('.75')),(12,0,mp.mpf('.8')),
                  ('.4','.4',mp.mpf('.5'))]:
        a,b=mp.mpf(a),mp.mpf(b)
        # Integrate radial Newton field squared, including the exterior.
        mass=(b+(a-b)*r**3)/3
        X2=4*mp.pi*(a*a*r**5/45+mass**2+mp.quad(
            lambda x: ((b*x**3+(a-b)*r**3)/(3*x))**2,[r,1]))
        if a==b: assert abs(X2-8*mp.pi*a*a/15)<mp.mpf('1.e-60')
        ratios=[]
        for t in [1,4]:
            k=1/(40*t*mp.sqrt(1+max(abs(a),abs(b))))
            assert (400+128*max(abs(a),abs(b)))*k*k*17/12 < .5
            def ratio(L):
                return mp.re(measure(k,r,a,b,L)-measure(k/2,r,a,b,L))/(X2*3*k*k/4)
            y=ratio(8)
            assert abs(y-ratio(6))<mp.mpf('1.e-22')
            assert .5<y<1.5
            ratios.append(y)
        assert abs(ratios[1]-1)<abs(ratios[0]-1)/10
        print(*(mp.nstr(z,11) for z in [a,b,4*mp.pi*mass,X2,*ratios]))
    print("Includes a zero-mean contrast. Finite partial-wave checks, no certified errors.")

if __name__=='__main__':
    run()
