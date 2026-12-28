import sympy as s
import mpmath as mp
M,r,a,x=s.symbols("M r a x", real=True)
D=r**2-2*M*r+a**2; S=r*r+a*a*x*x; A=(r*r+a*a)**2-a*a*D*(1-x*x)
assert s.simplify(A-(r*r+a*a)*S-2*M*r*a*a*(1-x*x))==0
assert s.simplify(A*s.diff(S*D/A,r)/(2*S)-(s.diff(D,r)+D*(s.diff(S,r)/S-s.diff(A,r)/A))/2)==0
rh=s.symbols("rh", positive=True)
sub={M:(rh**2+a**2)/(2*rh),r:rh}
assert s.simplify((2*M*a*r/A-a/(rh**2+a**2)).subs(sub,simultaneous=True))==0
assert s.simplify((M-2*a/(rh**2+a**2)*M*a-(rh-M)).subs(M,(rh**2+a**2)/(2*rh)))==0
print("PASS exact lapse flux, frame dragging, Komar deficit")
mp.mp.dps=50
for a in map(mp.mpf,["0","0.9","0.99","0.999"]):
 rh=1+mp.sqrt(1-a*a); rm=2-rh; k=(rh-rm)/(2*(rh*rh+a*a)); O=a/(rh*rh+a*a)
 def D(r): return (r-rh)*(r-rm)
 def A(r,x): return (r*r+a*a)**2-a*a*D(r)*(1-x*x)
 Fh=4*mp.pi*mp.sqrt(1-a*a)
 for exp in [3,6,9,12]:
  d=mp.mpf(10)**(-exp); R=rh+d
  F=mp.pi*mp.quad(lambda x:2*(R-1)+D(R)*(2*R/(R*R+a*a*x*x)-(4*R*(R*R+a*a)-2*a*a*(R-1)*(1-x*x))/A(R,x)),[-1,1])
  N=mp.sqrt(D(R)/(R*R+a*a))
  L=mp.quad(lambda y: mp.sqrt(A(rh+mp.exp(y),0))/D(rh+mp.exp(y))*mp.exp(y),[mp.log(d),mp.log(4-rh)])
  if exp==12: assert abs(F/Fh-1)<mp.mpf("1e-8")
  print("a",str(a),"delta",exp,"F/Fh",mp.nstr(F/Fh,9),"cost sqrt(delta)",mp.nstr(F/N*mp.sqrt(d),9),"gate-normalized",mp.nstr(F/N*mp.exp(-k*L),9))
print("PASS sampled fixed-spin asymptotics; not PDE validation")
