"""Run with Python 3 and SymPy 1.14.0. No numeric root guesses or network calls."""
from sympy import *
corrections={}
x,y,d,u,t=symbols('x y d u t')
G={
'198953':(1+x*y)*(1+x*y**3),
'198951':(1+x*y)*(1+x**3*y**3),
'198888':(1+x*y)*(1+x**3*y**4),
'199874':(1+x*y**2)*(1+x**2*y**2),
'200074':(1+x*y**2)*(1+x**2*y),
'200075':(1+x*y**2)*(1+x**2*y**3),
'101785':1+x*y/(1-x**2*y**2),
'122446':1+x*y**2+2*x**2*(y**2-y),
'212383':1+x*y/(1-(x*y)**3),
'216490':1+x*y**2+x**3*y**5,
'218251':(1+x*y)**2*(1+x**3*y),
'200725':(1+x**2)*(1+x*y**3),
'216617':(1+x*(1-x)*y**2)*(1+x**2*y),
'243412':1+x*y**2-x**4*y**3/(1+(x**3+x**2)*y),
'200028':1+x*y**3+2*x**2*y**2+x**3*y,
'200755':1+x*y**3-x**2*y**2,
'216359':(1+x*y**2)*(1+x/y),
'216447':(1+x*(1-x)*y**2)*(1+x**2*y**2),
'200029':1+x*y**3+x**2*y**2+x**3*y,
'200030':1+x*y**3-2*x**2*y**2+x**3*y,
'023433':1+x**3*y**2+(x-x**3-x**4)*y,
'101786':1+x*y/(1-2*x**2*y**2),
'200757':x+(x+y)**2/(1-x-y)-y**2/(1-y),
'218250':(1+x*y)*(1+x**2*y)**2
}
# Exact target data. D(d)=0, C(d,u)=0 with u denoting the squared
# constant AFTER removing the indicated inverse power of pi.
# k is the floor of 10000*d; signs/ranges are certified, not fitted.
targets={
'198953':(105255, 4*d**5 - 72*d**4 + 324*d**3 - 108*d**2 + 108*d - 27, 1064*d**4 - 7944*d**3 - 34884*d**2 - 27351*d + 1147500*u + 31806),
'198951':(32340, 27*d**3 - 112*d**2 + 180*d - 324, -7859*d**2 + 17343*d + 54621*u - 41715),
'198888':(36863, 283*d**5 - 1424*d**4 + 2880*d**3 - 5632*d**2 + 768*d - 256, -2886141257*d**4 - 30108163672*d**3 + 77270060032*d**2 - 30732844032*d + 2045413182336*u + 3666337280),
'199874':(52824, 31*d**5 - 148*d**4 - 68*d**3 - 92*d**2 + 64*d - 16, 10589104*u**5 - 9222768*u**4 + 870944*u**3 - 46589*u**2 + 772*u - 4),
'200074':(47705, d**7 - 20*d**5 - 12*d**4 - 8*d**3 + 12*d**2 - 4, 21186*d**6 + 63456*d**5 - 660222*d**4 - 649767*d**3 + 66884*d**2 - 583935*d + 6160324*u - 21800),
'200075':(58982, 256*d**4 - 1301*d**3 - 1028*d**2 - 1188*d - 108, 569901056*u**4 - 272097840*u**3 + 11581968*u**2 - 129420*u - 135),
'082489':(31299968, d**5 - 3130*d**4 + 10*d**3 - 10*d**2 + 5*d - 1, 72*d**4 - 225344*d**3 - 49360*d**2 - 561*d + 10000*u + 193),
'101785':(32287, 4*d**4 - 12*d**3 + 4*d**2 - 24*d + 5, 36*d**3 - 2160*d**2 - 1059*d + 33124*u + 2180),
'187925':(38344, 27*d**4 - 94*d**3 - 15*d**2 - 50*d - 125, -3834*d**3 + 2413*d**2 + 3975*d + 635800*u - 66075),
'122446':(47975, d**4 - 4*d**3 - 4*d**2 + 4, 5184*u**4 - 320*u**3 - 2032*u**2 - 944*u - 59),
'229049':(466619996, d**6 - 46662*d**5 + 15*d**4 - 20*d**3 + 15*d**2 - 6*d + 1, 231928233984*u**6 - 43486543872*u**5 - 43694161920*u**4 + 8414167040*u**3 + 1199808000*u**2 + 521166720*u - 141420761),
'212383':(29170, 27*d**6 - 108*d**5 + 162*d**4 - 162*d**3 - 189*d**2 + 18*d + 23, -19710*d**5 + 87423*d**4 - 161569*d**3 + 193999*d**2 + 52224*d + 128744*u - 29371),
'246455':(76985, d**4 - 10*d**3 + 19*d**2 - 10*d + 1, -d**3 + 5*d**2 - d + 64*u),
'216490':(49527, 256*d**3 - 1573*d**2 + 2142*d - 3125, -432656*d**2 + 1205333*d + 16443304*u - 1584375),
'218251':(42142, d**7 - 20*d**5 + 12*d**4 - 8*d**3 - 12*d**2 + 4, -206752*d**6 + 909307*d**5 - 847812*d**4 + 1251664*d**3 + 1889808*d**2 - 133160*d + 6160324*u - 415908),
'200725':(71535, 4*d**7 - 27*d**6 - 81*d**4 - 81*d**2 - 27, 52*d**5 - 351*d**4 - 28*d**3 - 864*d**2 + 144*u - 513),
'216617':(38781, d**6 - 12*d**4 - 8*d**3 - 16*d**2 + 4*d + 4, 245714*d**5 - 1043860*d**4 - 876655*d**3 + 2748766*d**2 + 796064*d + 27436644*u + 87424),
'243412':(38821, d**8 - 2*d**7 - 10*d**6 + 12*d**5 - 5*d**4 - 2*d**3 - 5*d**2 - 8*d - 3, 53215*d**7 - 156201*d**6 - 244495*d**5 + 710022*d**4 - 2291552*d**3 + 713591*d**2 + 120576*d + 5339912*u - 610566),
'200028':(79182, 4*d**6 - 27*d**5 - 36*d**4 - 8*d**3 + 4*d + 4, -272856*d**5 + 2044146*d**4 + 902664*d**3 + 138236*d**2 + 129057*d + 289444*u - 357804),
'200755':(59911, 4*d**4 - 23*d**3 - 5*d**2 - 4*d - 4, -4308*d**3 + 29335*d**2 - 21720*d + 29768*u - 708),
'216359':(47705, d**7 - 20*d**5 - 12*d**4 - 8*d**3 + 12*d**2 - 4, -5092*d**6 + 160521*d**5 + 135130*d**4 - 3253293*d**3 - 2758068*d**2 - 574519*d + 6160324*u + 2059844),
'216447':(45447, 31*d**5 - 187*d**4 + 272*d**3 - 384*d**2 + 512*d - 256, 1739968*u**5 + 1737337*u**4 - 886816*u**3 - 807296*u**2 + 165888*u - 12288),
'200029':(74064, 4*d**9 - 27*d**8 - 18*d**7 - 11*d**6 + 14*d**4 + 10*d**3 - 3, -15821028*d**8 + 44879319*d**7 + 447020667*d**6 + 596661405*d**5 + 422978325*d**4 + 93725181*d**3 - 125291698*d**2 - 194395245*d + 120870152*u - 68124564),
'200030':(50462, 4*d**6 - 27*d**5 + 36*d**4 - 8*d**3 - 4*d + 4, -322008*d**5 + 1774578*d**4 - 322056*d**3 - 2218316*d**2 + 80673*d + 2280100*u + 219564),
'023433':(20423, d**5 - 2*d**4 + d**3 - d**2 - 2*d - 1, -d**4 + 2*d**3 - 5*d**2 - d + 4*u),
'075514':(713929, 4*d**4 - 284*d**3 - 112*d**2 - 16*d + 1, -1288*d**3 + 90921*d**2 + 64619*d + 421572*u + 10453),
'101786':(39027, 2*d**4 - 6*d**3 - 2*d**2 - 22*d + 9, 36*d**3 - 6080*d**2 - 3151*d + 192200*u + 12456),
'200757':(82246, 4*d**3 - 32*d**2 - 8*d + 5, -105*d**2 + 758*d + 1369*u + 815),
'218250':(33619, 4*d**5 - 8*d**4 - 16*d**3 - 11*d**2 + 12*d - 4, -28256*d**4 - 222036*d**3 + 23711*d**2 + 82292*d + 739600*u - 25932),
}

def reduce_at(q,m):
    a,b=cancel(q).as_numer_denom()
    return rem(a*invert(b,m,x,domain=QQ),m,x,domain=QQ).expand()

def sign_at(q,m,lo,hi):
    q=reduce_at(q,m)
    if q==0:return 0
    # Simple rational interval evaluation on the positive real axis.
    L=U=S.Zero
    for (j,),c in Poly(q,x).terms():
        a,b=c*lo**j,c*hi**j
        L+=min(a,b)
        U+=max(a,b)
    assert 0<L or U<0,(q,lo,hi,L,U)
    return 1 if 0<L else -1

def certify_target(key,M,lo,hi,delta,R):
    k,D,C=targets[key]
    assert sign_at(delta-Rational(k,10000),M,lo,hi)>0
    assert sign_at(delta-Rational(k+1,10000),M,lo,hi)<0
    assert reduce_at(D.subs(d,delta),M)==0
    assert sign_at(R,M,lo,hi)>0
    assert reduce_at(C.subs({d:delta,u:R}),M)==0
    if degree(C,u)>1:
        assert not C.has(d) and Poly(C,u).count_roots(0,oo)==1
    else:
        assert degree(C,u)==1 and C.diff(u).is_Integer and C.diff(u)>0
    print('PASS A'+key,'10000*d floor',k,'field degree',degree(M,x),'constant degree',degree(C,u))

def correction(key,modulus,delta,corr):
    # Express the relative 1/n coefficient in the printed growth parameter.
    k,D,C=targets[key]
    assert degree(D,d)==degree(modulus,x)
    z=reduce_at(delta,modulus)
    v=reduce_at(corr,modulus)
    m=int(degree(D,d))
    def vec(q):return Matrix([q.coeff(x,j) for j in range(m)])
    cols=[S.One]
    for _ in range(m-1):cols.append(rem(cols[-1]*z,modulus,x,domain=QQ))
    coeff=Matrix.hstack(*[vec(q) for q in cols]).inv()*vec(v)
    w=sum(coeff[j]*d**j for j in range(m))
    assert reduce_at(w.subs(d,z)-v,modulus)==0
    # Certify sign and distinguish the repeated growth rate with different constants.
    lo,hi=Rational(k,10000),Rational(k+1,10000)
    assert Poly(D,d).count_roots(lo,hi)==1
    lo,hi=refine_root(D,lo,hi,eps=Rational(1,10**55))
    assert sign_at(w.subs(d,x),D.subs(d,x),lo,hi)==(1 if key=='200757' else -1)
    corrections[key]=w

def implicit(key):
    k,D,C=targets[key]
    b=int(key!='200757')
    F=cancel(y-G[key]).as_numer_denom()[0]
    assert F.subs({x:0,y:b})==0
    F=expand(F/F.diff(y).subs({x:0,y:b}))
    assert F.diff(y).subs({x:0,y:b})==1
    M=cancel(D.subs(d,1/x)).as_numer_denom()[0]
    assert Poly(M,x).is_irreducible
    left,right=Rational(10000,k+1),Rational(10000,k)
    assert Poly(M,x).count_roots(left,right)==1
    lo,hi=refine_root(M,left,right,eps=Rational(1,10**35))
    red=lambda q:reduce_at(q,M)
    sgn=lambda q:sign_at(q,M,lo,hi)
    # Finite exceptional set, including possible drops of degree.
    E=sqf_part(resultant(F,F.diff(y),y),x)
    if E.subs(x,0)==0:E=cancel(E/x)
    assert rem(E,M,x)==0
    exceptional=int(key=='218251')
    assert Poly(E,x).count_roots(-right-I*right,right+I*right)==1+exceptional
    if exceptional:
        assert Poly(E,x).count_roots(-left,0)==1
        assert all(c>=0 for c in Poly(G[key],x,y).coeffs())
    # F(x,b) is strictly negative from 0 to the critical point.
    base=cancel(F.subs(y,b)/x)
    assert base.subs(x,0)<0 and Poly(base,x).count_roots(0,right)==0
    A=subresultants(F,F.diff(y),y)[-2]
    assert degree(A,y)==1
    tau=red(-A.coeff(y,0)/A.coeff(y,1))
    assert sgn(tau-b)>0
    ev=lambda z:red(z.subs(y,tau))
    assert ev(F)==ev(F.diff(y))==0
    fx=ev(F.diff(x)); fyy=ev(F.diff(y,2))
    assert sgn(fx)==sgn(fyy)==-1
    signs=[sgn(c) for c in Poly(F.subs(y,y+b),y).all_coeffs()]
    nz=[c for c in signs if c]
    variations=sum(a!=c for a,c in zip(nz,nz[1:]))
    assert variations==2 or (key=='200757' and variations==3 and signs[0]==1)
    V=red(2*x*fx/fyy) # square of the positive radical coefficient
    certify_target(key,M,lo,hi,1/x,V/4)
    fxy=ev(F.diff(x,y)); fyyy=ev(F.diff(y,3))
    B=red((x*fxy-V*fyyy/6)/fyy)
    C=red((B**2*fyy/2-x*B*fxy+x**2*ev(F.diff(x,2))/2+
        V*B*fyyy/2-x*V*ev(F.diff(x,y,2))/2+V**2*ev(F.diff(y,4))/24)/(V*fyy))
    correction(key,M,1/x,Rational(3,8)+3*C/2)

if __name__=='__main__':
    for key in G:implicit(key)

def saddle(key,M,delta,R,corr):
    M=expand(M)
    assert Poly(M,x).is_irreducible
    assert Poly(M,x).count_roots(0,1)==1
    lo,hi=refine_root(M,0,1,eps=Rational(1,10**42))
    certify_target(key,M,lo,hi,reduce_at(delta,M),reduce_at(R,M))
    correction(key,M,delta,corr)

def laplace(h,l,b):
    return (b+(l.diff(x)+l*l)/(2*h)-l*h.diff(x)/(2*h*h)
            -h.diff(x,2)/(8*h*h)+5*h.diff(x)**2/(24*h**3))

def remaining():
    for r,key in [(5,'082489'),(6,'229049')]:
        A=1+(r-1)*x; B=1-x
        h=r/x+1/B-(r-1)**2/A
        l=((r-1)/A+1/B-r/x)/2
        b=(1/A-1/B-r/x)/12
        saddle(key,A**(r-1)*B-x**r,A/B,A/(2**(r-1)*B*x**r*h),laplace(h,l,b))
    A=1+x; B=1-x; h=4/x+1/B-3/A
    l=(3/A+1/B-8/x)/2
    b=(3/A-1/B-4/x-2)/12-2/x
    saddle('075514',A**3*B-x**4,A**3/B,A**3/(8*B*x**8*h),laplace(h,l,b))
    P=1+x+x**2+x**3+x**4
    cumulant=[log(P)]
    for j in range(4):cumulant.append(cancel(x*cumulant[-1].diff(x)))
    _,_,V,Q,R=cumulant
    saddle('187925',x*P.diff(x)-P,P/x,P/(2*x**2*P.diff(x,2)),R/(8*V**2)-5*Q**2/(24*V**3))
    # Here x = sqrt(2) - 1, not the radius.
    e=1+x
    M=e**2-2
    k,D,C=targets['246455']
    m=d**2-(5+2*e)*d+1
    assert rem(rem(D,m,d),M,x)==0
    assert rem(rem(cancel(C.subs(u,d**2/(16*e))*e),m,d),M,x)==0
    # m(k/1e4) negative; m((k+1)/1e4) positive at sqrt(2).
    lo,hi=refine_root(M,0,1,eps=Rational(1,10**35))
    assert sign_at(m.subs(d,Rational(k,10000)),M,lo,hi)<0
    assert sign_at(m.subs(d,Rational(k+1,10000)),M,lo,hi)>0
    assert k>10000
    D0=D.subs(d,x)
    red=lambda z:reduce_at(z,D0)
    e=red((x+1/x-5)/2)
    t=red((1-1/x)/(1+e))
    assert red(t*t*x-1)==red(e*e-2)==0
    z=[t,red(e*t)]
    L=red(2+sum(2*a/(1+a) for a in z)+8*t*t/(1-2*t*t))
    J=red(2*t*t/(1-2*t*t)-sum((1-a)/(1+a) for a in z)/4+
          3*L*sum((1+a)**2/(12*a)-S.Half for a in z)/8)
    correction('246455',D0,x,J)
    print('PASS A246455 10000*d floor',k,'positive quadratic extension')

if __name__=='__main__':
    remaining()
    assert len(corrections)==29 and corrections.keys()==targets.keys()
    print("Relative 1/n correction, as a polynomial in d:")
    for key,c in sorted(corrections.items()):print('A'+key, str(factor_terms(c)).replace('**','^'))
