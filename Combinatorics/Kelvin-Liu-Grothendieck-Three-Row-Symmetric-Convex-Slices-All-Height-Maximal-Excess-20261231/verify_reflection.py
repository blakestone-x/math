import sympy as S
a,b,c,d,p,q,r=S.symbols('a b c d p q r');t=b+d
def bounds(e2,z):
    ell='L' in z; rr='R' in z
    # R gives alpha2>0 and alpha3>0; L alone gives alpha1>0 and alpha2+alpha3>0
    L=[e2-b if e2 else -b,r-t,r-a,c+e2+int(ell)-p,e2+r-q,d+e2+int(rr)-q]
    U=[r-b-int(rr),e2-int(e2),c+e2-q]
    # if e2=1 beta3>=1 -> h>=1-b yes, beta2>=1 -> h<=0
    return L,U
def ts(e2,z):
    e=e2+(0 if z=='N' else len(z));pval=a+b+c+d+e-q-r
    L,U=bounds(e2,z)
    E={S.expand((u-l+1).subs(p,pval)) for u in U for l in L}
    # exclude constants p-c positive restrict via interval? include later
    return E
def sw(E):return {x.xreplace({a:c,c:a,b:d,d:b}) for x in E}
for X,Y in [((0,'L'),(0,'L')),((1,'R'),(1,'R')),((0,'R'),(1,'N')),((0,'LR'),(1,'L'))]:
    E=ts(*X);F=sw(ts(*Y));
    if X==Y: assert E==F
    print(X,Y,'common',len(E&F),'only X',sorted(map(str,E-F)),'only Y',sorted(map(str,F-E)))
for z in [0,1]:
 e=z+1;pval=a+b+c+d+e-q-r
 L=[-2*b,2*(r-t)-1,2*(r-a)-1,2*(c+z-p),2*(r-q),2*(d-q)+1]
 U=[2*(r-b)-1,0,2*(c-q)+1]
 E={S.expand((u-l+1).subs(p,pval)) for u in U for l in L}; F=sw(E)
 assert E==F
 print('pair',z,'common',len(E&F),'only X',sorted(map(str,E-F)),'only Y',sorted(map(str,F-E)))
for X in [(0,'L'),(1,'R')]:
 E=ts(*X); print(X, sorted(map(str,E)))
for z in [0,1]:
 e=z+1;pval=a+b+c+d+e-q-r
 L=[-2*b,2*(r-t)-1,2*(r-a)-1,2*(c+z-p),2*(r-q),2*(d-q)+1]
 U=[2*(r-b)-1,0,2*(c-q)+1]
 E={S.expand((u-l+1).subs(p,pval)) for u in U for l in L}
 print('pair',z,sorted(map(str,E)))
