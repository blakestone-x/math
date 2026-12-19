"""Check the finite part of the edge integral against limit quadrature."""
from pathlib import Path
import sys, math
source=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent
sys.path.insert(0,str(source))
from blur_check import limit
from scipy.special import ellipj
from scipy.integrate import quad
from scipy.special import ellipkm1,expit
pi=math.pi
print("log(4a)    I(a)-U/4        corrected      U^3 error")
for u in [5.,6.,8.,10.,11.,13.,16.,20.,25.,32.,40.,45.,49.]:
    a=math.exp(u)/4
    # Reconstruct I(a) from 2 C(a)/(3 phi(a)), adding the endpoint term.
    _,_,k=limit(a,32)
    y=2/pi*quad(lambda w:ellipkm1(math.exp(-2*w))*expit(math.log(a)-w),0,u+54,epsrel=2e-13)[0]
    sn,cn,dn,_=ellipj(y,a**-2)
    I=.75*k*dn+sn*sn/(2*(1+dn))
    c=I-u/4
    corrected=c+pi/(16*u)*math.sin(2*u**2/pi+pi/3)
    error=u**3*(corrected-.125)
    print(f"{u:6.2f}     {c:12.9f}   {corrected:12.9f}   {error:10.7f}")
    assert abs(error)<1
