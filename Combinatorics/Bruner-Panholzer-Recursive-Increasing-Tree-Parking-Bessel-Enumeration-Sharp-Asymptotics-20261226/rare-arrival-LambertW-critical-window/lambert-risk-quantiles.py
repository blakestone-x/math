"""Illustrative quadrature, not certified error bounds or finite-n predictions.
Rate mixture credited in lambert-jump-appendix.md (KJC 2011; Pakes 2026).
"""
import math

def rates(n):
    result=[]
    for i in range(n):
        v=math.pi*(i+0.5)/n
        log_r=math.log(v/math.sin(v))+1-v/math.tan(v)
        result.append(math.exp(log_r) if log_r<709.7 else math.inf)
    return result

def cdf_two(x, rs):
    n=len(rs); survival=0.0
    for i,a in enumerate(rs):
        if not math.isfinite(a): continue
        ea=math.exp(-a*x)
        if ea==0: continue
        survival+=ea*(1+a*x)
        for b in rs[i+1:]:
            if not math.isfinite(b):
                term=ea
            else:
                d=b-a
                if d<=1e-12*max(1.,a):
                    term=ea*(1+a*x)
                else:
                    term=ea*(1-a*math.expm1(-d*x)/d)
            survival+=2*term
    return 1-survival/(n*n)

def quantile(p, rs):
    lo,hi=0.,5.
    for _ in range(35):
        mid=(lo+hi)/2
        if cdf_two(mid,rs)<p: lo=mid
        else: hi=mid
    return (lo+hi)/2

if __name__=="__main__":
    for n in (128,256,512):
        rs=rates(n)
        q=[quantile(p,rs) for p in (.05,.5,.95)]
        print(n, [(round(v,8),round(-math.log(v),6)) for v in q])
