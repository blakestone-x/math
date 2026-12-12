if not __debug__: raise RuntimeError("Enable Python assertions")
from fractions import Fraction
import sys
Z=10**10; F=10**6; D=10**40
# 420 times integral derivative products
basis=[[1,0,-3,2],[0,1,-2,1],[0,0,3,-2],[0,0,-1,1]]
pairs=[(0,0),(0,1),(1,1),(0,2),(0,3),(1,2),(1,3),(2,2),(2,3),(3,3)]
def gram():
 return [sum(u*v*(420//(a+b+1)) for a,u in enumerate(basis[i]) for b,v in enumerate(basis[j])) for i,j in pairs]
G=[]
for r in range(3):
 G.append(gram())
 basis=[[i*v for i,v in enumerate(p) if i] for p in basis]
coeff=list(zip(*G))
def test(k):
 # s=S/H; v=V/H²
 H=(F*Z)**2
 for n,(l,g) in enumerate(mesh):
  S=(l*k)**2;V=S*(S-(l*g)**2)
  if S>4*H:
   if k>=g: return n==0 or (a>0 and a*c>b*b)
   return False
  R=420*H**2+min(0,V)
  if R<=0:return False
  X=V*(R-2*V);Y=2*S*H*R;W=(R-8*S**2)*H**2
  den=420*R*H**2*l**3
  m=[(X*x+Y*y+W*w)*D*Z**(3-i%2-j%2)*l**(i%2+j%2)//den-(4 if i==j else 0) for (x,y,w),(i,j) in zip(coeff,pairs)]
  if n:
   u,v,w,p,q,r,t,A,B,C=m
   u+=a;v+=b;w+=c
   det=u*w-v*v
   if u<=0 or det<=0:return False
   a=A-(w*p*p-2*v*p*r+u*r*r)//det-2
   b=B-(w*p*q-v*(p*t+r*q)+u*r*t)//det
   c=C-(w*q*q-2*v*q*t+u*t*t)//det-2
  else:a,b,c=m[7:]
 return a>0 and c>0
for arg in sys.argv[1:]:
 budget=int(arg)
 mesh=[tuple(map(int,line.split())) for line in open(arg+'.txt')]
 assert sum(l for l,g in mesh)*2==Z
 assert all(l>0 and g>0 for l,g in mesh)
 assert all(g>=h for (_,g),(_,h) in zip(mesh,mesh[1:]))
 k=F;count=0
 ratio=Fraction(101,100)
 while k<max(g for l,g in mesh):
  if not test(k):
   raise ArithmeticError(("FAIL",k))
  k=k*ratio.numerator//ratio.denominator
  count+=1
 else:
  I=Fraction(2*sum(l*g for l,g in mesh),Z*F)
  J=Fraction(2*sum(l*g*g for l,g in mesh),Z*F**2)
  U=(J+budget**2*(ratio+1/ratio)/4)/I**2
  if budget in (100,1000) and U>Fraction({100:11061708,1000:271871430}[budget],10**6):raise ArithmeticError(U)
  print(arg,count,U,float(U))
