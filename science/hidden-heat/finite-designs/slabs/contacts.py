"""Exact algebra for the massless coating model. Python 3 and SymPy."""
import sympy as s
q=s.Rational
c,h,L,p=s.symbols("c h lambda p")
J=s.Matrix([[1,L/p],[0,1]])
M=s.Matrix([[c,h/p],[p*h,c]])
assert s.simplify(J*M*J-s.Matrix([[c+L*h,(h+2*L*c+L**2*h)/p],
                                   [p*h,c+L*h]]))==s.zeros(2)
print("Coated transfer form passed.")
rho=s.symbols("rho",nonnegative=True)
peaks=[]
for widths,b,share,constant,linear in (
        ([5,3,9,3,15,15],q(3,5),q(67,250),16776,17208),
        ([5,15,3,3,9,15],q(1,5),q(103,250),15048,15336)):
    # Use physical thickness, flux = share - X. Integrate dT = flux dR.
    temp=x=0
    for i,n in enumerate(widths):
        length=q(n,50)
        k=q(n,3)**2
        face=rho*length/(2*k)
        j=share-x
        temp+=face*j
        if i==2:
            assert j==length*b and 0<b<1
            peak=s.expand(temp+j*j/(2*k))
            assert peak==(constant+linear*rho)/10**6
            peaks.append(peak)
            print("Left share",share,"peak",peak)
        temp+=length*(j-length/2)/k+face*(j-length)
        x+=length
    assert x==1 and s.expand(temp)==0
r=peaks[0]/peaks[1]
assert s.cancel(s.diff(r,rho)*peaks[1]**2)>0
assert r.subs(rho,0)==q(233,209) and s.limit(r,rho,s.oo)==q(239,213)
assert q(67,250)/q(98,100)<q(274,1000)
assert q(103,250)*q(98,100)>q(403,1000)
print("Peak ratios and separate current margins passed.")
