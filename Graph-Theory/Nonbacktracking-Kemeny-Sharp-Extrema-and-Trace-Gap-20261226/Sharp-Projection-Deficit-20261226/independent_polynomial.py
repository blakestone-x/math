"""Independent certificate reconstruction over rational polynomials."""
from sympy.polys.rings import ring
from sympy.polys.domains import QQ
R,u,v,t=ring('u,v,t',QQ)
def check(m,a,b,margin):
 d=u+(m if m not in [1,2,3] else 3)
 e=d+v
 s=(d-2)*QQ(1,2)
 j=(e-2)*QQ(1,2)
 r=s*e+j*d
 def endpoint(d,e,s,a):
  h=(s+a*d)*e
  z=m*h+(d-m)*r
  # d^2 z C = (s+23/40 d)z+(d-3)(d h-z)/2
  return (s+d*QQ(23,40))*z+(d-3)*(d*h-z)*QQ(1,2),d*d*z
 x,x0=endpoint(d,e,s,a)
 y,y0=endpoint(e,d,j,b)
 if m!=1:
  a=b=QQ(1,6)
 p=(s+a*d)*e*(e-m)+(j+b*e)*d*(d-m)
 q=(d-m)*(e-m)*r+(m-1)*p
 M=(p+q)**2*(r*r if m!=1 else 1)
 total=m*p*(p*QQ(1,2)+q*QQ(3,2))
 if m!=1: total=total*r*r+2*(m-1)*s*j*d*e*q*q
 poly=(total-margin*M)*x0*y0-m*M*(x*y0+y*x0)
 assert min(poly.values())>0
 print(m,a,b,len(poly),max(sum(k) for k in poly))
for a in [QQ(1,6),QQ(1,2)]:
 for b in [QQ(1,6),QQ(1,2)]:check(1,a,b,0)
check(2,QQ(1,2),QQ(1,2),QQ(16,225))
check(3,QQ(1,2),QQ(1,2),QQ(23,180))
check(4+t,QQ(1,2),QQ(1,2),(3+t)*QQ(71,480))
