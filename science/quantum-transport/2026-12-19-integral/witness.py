"""Exact missed-power bounds for rational witnesses with calibration-independent errors."""
from weights import *
from math import prod
SET={4:(841,[707,4483,17896,42358]),
     5:(826,[261,1657,6808,21434,43559]),
     6:(820,[105,667,2750,9006,24293,44381]),
     7:(818,[45,287,1184,3902,11041,26639,44987])}
def score(n,drift=0):
    d,c=SET[n]
    assert 0<d<1000 and len(c)==n and min(c)>0 and max(c)<M//2
    @lru_cache(None)
    def t(x):
        a=x-L;b=x-R
        return abs(1000*d*a*b),(1000*a)**2+(d*b)**2
    def upper(a,b):
        if a<L<b or a<R<b:return Q
        u,v=t(a);p,q=t(b)
        if p*v<q*u:u,v,p,q=p,q,u,v
        for s in (-1,1):
            k=(1000*L-s*d*R);g=1000-s*d
            if a*g<=k<=b*g:p,q=1,2
        top=bot=1
        for z in c:
            num=abs(u*M-z*v);den=u*M+z*v
            num2=abs(p*M-z*q);den2=p*M+z*q
            if num*den2<num2*den:num,den=num2,den2
            top*=num;bot*=den
        return ceil(Q*top**2,top**2+bot**2)
    out=[0]*4
    for a,b,k,w in CELLS:
        h=25 if min(abs(a-L),abs(a-R))<=M else 500
        assert (b-a)%h==0
        missed=sum(h*upper(x-drift,x+h+drift) for x in range(a,b,h))
        for i,(m,p) in enumerate([*w,mixed(w)]):
            out[i]+=missed*(m+p)
    return [F(u*N,Q*M*mass) for u,mass in zip(out,[*MASS,MIX_MASS])]
if __name__=='__main__':
    for n in SET:
        for d in (0,50):
            t=score(n,d)
            b=F(".00005")
            print(n,d/M,*(float(y) for y in t))
            if n==4:assert max(t[:3])+b<F(".00214") and t[3]+b<F(".00135")
            if n==5:
                assert max(t[:3])+b<F(".00095") and t[3]+b<F(".00059")
            if n==6:assert max(t[:3])+b<F(".00049") and t[3]+b<F(".00031")
            if n==7:
                assert max(t[:3])+b<F(".00030")
                assert t[3]+b<F(".00019")
                assert max(t[:3])+b+2*F(".001")<min(EPS)
                assert t[3]+b+2*F(".00047")<MIX_LIMIT
