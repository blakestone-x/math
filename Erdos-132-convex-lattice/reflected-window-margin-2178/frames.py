"""Independent floating checks of the angle map, secondary to exact proof."""
from cmath import exp
from math import sqrt,cos,sin,acos,asin
from itertools import product
n=m=0
for s,k,x in product((.00001,.001,.009,.022,.04,.054),[i/23 for i in range(1,24)],[i/100 for i in range(28,101)]):
    D=1+s; p=s*(2+s);delta=k*p;d=sqrt(1-delta)
    if x>d: continue
    A=x/(2*D); B=(p+delta+x*x)/(2*D*x); E=(delta+x*x)/(2*x)
    if max(A,B,E)>1: continue
    alpha=2*asin(A);beta=asin(B)-alpha/2;theta=asin(E)-alpha/2
    omega=acos(D/2)
    if not (0<alpha<omega and 0<beta<omega and beta/2<=theta<beta): continue
    P=D*(1-exp(-1j*alpha));U=D;V=D*exp(1j*beta);C=exp(1j*theta)
    y=abs(V-U)
    if y>d or not abs(V-C)<1:continue
    assert abs(abs(V-P)-d)<1e-12 and abs(abs(P-C)-d)<1e-12
    k0=(delta+y*y)/(2*y)
    if k0>1: continue
    phi=asin(k0)-beta/2
    if not 0<phi<=omega: continue
    Y=V-exp(1j*(beta+phi))
    assert abs(abs(U-Y)-d)<1e-12
    T=sin((beta-theta)/2)/s
    R=2*cos(phi)-s+4*T*cos((beta-theta)/2)*sin(phi)-4*(D-cos(phi))*s*T*T-k*(D+1)
    assert R>.2 and abs((d*d-abs(C-Y)**2)/s-R)<1e-8
    n+=1
    for m0 in range(6):
        t=phi+(omega-phi)*m0/5
        Z=V-exp(1j*(beta+t))
        if abs(P-Z)<=d:
            assert abs(U-Z)<d+1e-12 and abs(Z-C)<=abs(Y-C)+1e-12
            m+=1
print('coordinate frames:',n,'actual ray tests:',m)
