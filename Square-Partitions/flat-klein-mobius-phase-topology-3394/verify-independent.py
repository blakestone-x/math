"""Independent checks of the elementary numerical comparisons in the Klein phase proof.
Run with Python 3. All decimals are converted directly to fractions.
The calculus arguments and the three prior theorems are not checked by this script.
"""
from fractions import Fraction as F
q=F
P,p=map(q,('3.14160','3.14159')); s,S=map(q,('1.73205','1.73206')); checks=[]
def ok(x,l):
 if not x: raise ValueError(l)
 checks.append(l)
# Prove the coarse inputs via Machin's identity and alternating arctan pairs.
def atan_pair(n):
 z=q(1,n)
 lower=sum((-1)**j*z**(2*j+1)/(2*j+1) for j in range(6))
 return lower,lower+z**13/13
L,U=atan_pair(5)
l,u=atan_pair(239)
ok(p<16*L-4*u and 16*U-4*l<P and s*s<3<S*S, 'pi and sqrt 3')
# Lower and upper bounds on c^2, h_0, k^2.
cl=8*p/3-2*S;cu=8*P/3-2*s
hl=p/3+s/2;hu=P/3+S/2
kl=16*(2*p/3+s/4);ku=16*(2*P/3+S/4)
u=q('.1');v=q('.18');a=q('.349');b=q('.350')
ok((4*u+hl)**2>ku*u and (4*v+hu)**2<kl*v and (4+hu)**2<kl,'md')
ok((4*a+hu-2)**2<cl*a and (4*b+hl-2)**2>cu*b and hu<2,'mL')
ok(4*a+hl>q('3.309'),'D* lower')
d=q('3.311')
ok((d-2)**2 > cu*(d-hl)/4,'D* upper')
ok(v<1/cu<1/cl<a and a>cu/16 and cl>4 and cu<q('4.92'),'ordering')
ok((6*q('1.85')-5)**2>37 and q('1.85')**2/q('5.76')<q('.6'),'extended pressure')
ok(2*P/9-s/6<q('.41'),'M2beta')
# Enclose X, the angle at y=.62 and the bounds leading to y<.62.
wl=q('.452');wu=q('.61');t=q('.24');zz=q('.38');yy=q('.62')
ok(q('1.5')-P/3>wl and d/2-p/3<wu,'X box')
def arg(x,t=t):return t/(x+2*yy*zz/wl)
dlo=arg(S);dhi=t/(s+2*yy*zz/wu)
ok(dlo-dlo**3/3>q('.084') and dhi<q('.096') and P/6-q('.084')<q('.44'),'delta')
ok((P/3-s/2)<q('.347')*(p/6) and q('.347')*q('.44')<q('.153') and q('.347')*q('.097')<q('.034'),'M secant')
ok(p/3-1>q('.047'),'e')
ok(4/q('4.92')*(wl+q('.047'))**2-zz*wl-zz**2*q('.153')-q('.034')*wl**2>q('.0016'),'quadratic margin')
ok(8*(wl+q('.047'))/q('4.92')-zz-2*q('.034')*wl>0 and 4/q('4.92')>q('.034'),'quadratic monotonicity')
ok(1/(1-(P/6+dhi)**2/6)<q('1.07') and 1/(1-dhi**2/6)<q('1.002') and q('.42')*q('1.002')+q('1.07')<q('1.5'),'W')
# The alternating segment majorant and distance to the compact face.
r=q('.663');ok(P/6+t/s<r and r*(q(1,3)-r*r/15+2*r**4/315)/(1-r*r/6)**2<q('.236'),'M upper')
ok(q('.236')*yy**2+q('.182')*zz**2<q('.117') and P/3-s/2<q('.182'),'Sseg')
ok(p/3-d/3+a/2>q('.118') and (d-2)/cl<q(1,3),'area face')
# Derivative signs in the long-exit box.
rx=q('.42');D=s+2*yy*zz/wu
ok(t/2/(rx**2*D**2)<q('.11') and 2*(1/D+t**2/(rx*D**2))<q('.85'),'partials')
ok(1/(p/6-dhi)<q('2.4') and wu/zz<q('1.61') and 4-2*s*p/3<q('.38'),'slope input')
ok(s/(s+yy/rx)>q('.539'),'U')
ok(2-2*q('1.61')*q('2.4')*q('.11')-q('.11')>0 and 1/wu>q('2.4')*q('.11'),'Gx')
ok(1-2*q('.539')+2*q('1.61')*q('.034')*(1-q('.539'))<0 and q('1.61')**2*q('.38')<1,'Gy')
ok(q('.5')-2*wu*q('.034')-wu**2*q('.38')*q('.11')>0 and rx-wu**2*q('.38')*q('.85')>0,'n')
# The band crossing is after D*, before 4. The upper cut exceeds 4/3.
ok(9*(d-2)**2<cl*d and 9>cu and 12/cu>q(4,3),'band')
print('PASS',len(checks), 'rational groups')
