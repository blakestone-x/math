"""Independent double-precision cross-check. Run from this directory."""
import numpy as np
from scipy.optimize import root
from scipy.special import roots_legendre, expit

# Integrate in physical energy, combining six subintervals at each end.
X,W=roots_legendre(56)
def rule(a,b):
    return a+(b-a)*(X+1)/2,W*((b-a)/2)
def grid(V,cut=()):
    points=sorted(set([u+T*x for u,T in [(0,2),(V,1)]
                       for x in [-96,-48,-24,-12,-6,-3,0,3,6,12,24,48,96]]
                       +list(cut)))
    return [np.concatenate(x) for x in zip(*(rule(a,b) for a,b in zip(points,points[1:])))]

def contact(x,w,t,d=0):
    # Solve the stationarity condition by bracketing the odds multiplier.
    # Stable even far down the occupied tail.
    b=t*x+d
    lo=np.exp(np.minimum(0,b))
    hi=np.exp(np.maximum(0,b))
    a,h=expit(-x),expit(x)
    for _ in range(62):
        s=(hi+lo)*.5
        test=(np.log(s)+(s-1)*(h+a/s) >= b)
        hi,lo=np.where(test,s,hi),np.where(test,lo,s)
    j=w*a*h*(s-1)/(a+h*s)
    return np.array([sum(j),x@j,np.log(s)@j])

e,w=grid(0)
def eq(z,q):
    th,tc,p=z
    H=contact(e/2,w,th)
    C=contact(e,w,tc)
    return [2*H[1]-q,C[1]+q-p,H[2]+C[2]+p-q/2]

print('heat   zero-charge    directional    voltage-penalty coefficient')
c=np.pi**2/6
for q in (.001,.01,.1,.25,.5,.75,1,1.066):
    t,s,p=root(eq,[q/(4*c),-q/(2*c),q/2],args=(q,),tol=1e-12).x
    assert max(abs(np.array(eq((t,s,p),q))))<2e-13
    r=q/c/(2+np.sqrt(4-q/c))
    dh=contact(e/2,w,t,1e-5)[0]/1e-5
    dc=contact(e,w,s,1e-5)[0]/1e-5
    print('%5.3f  %.11f  %.11f    %.9g'%(q,p,2*c*r*(1-r),p*p*(1/dh+1/dc)/(2*(1+s))))
assert .37273018<p<.37273019

v=3.11
p=.37273030
a,b=2*(v+.33603923920853),2*(v+3.61623630635806)
e,w=grid(v,(a,b))
h,k=e/2,e-v
inside=(a<e)&(e<b)
direct=w*inside*(expit(-h)-expit(-k))
outside=w*(~inside)
H=contact(h,outside,.158659936424712,.111588039510727)
C=contact(k,outside,-.259782788154070,-.177791084282943)
residual=max(abs(np.array([H[0]+direct.sum()-p/v,C[0]-direct.sum()+p/v,
                           2*H[1]+e@direct-q,C[1]-k@direct-p+q])))
reserve=q/2-p-H[2]-C[2]-(k-h)@direct
print('Physical moment residual below 1e-13, reserve %.10g'%reserve)
assert residual<1e-13 and 3.67642e-7<reserve<3.67643e-7
