"""Three-line lower bound. Uses the fixed-point integer intervals in pair.py."""
from pair import I, S, span, iv, exppoint, fixed, g, b
from functools import lru_cache
if not __debug__:
    raise RuntimeError("enable assertions")

D = iv('13.01640479237')
A = iv('1.003140632442')
one = [(0, iv(1))]
outer = [(0, iv(1)), (D, A), (2*D, iv(1))]
middle = [(-D, iv(1)), (0, A), (D, iv(1))]

@lru_cache(None)
def thermal(l,h):
    # Work with a nonnegative argument. g is even, tanh is odd.
    if h <= 0 and l < 0:
        G,H = thermal(-h,-l)
        return G,-H
    assert l >= 0
    y = I(l,h)/2
    q = I(exppoint(y.l).l, exppoint(y.h).h)
    F = 1/(1+q*q)
    return F*(1-F), 1-2*F

def terms(sites,x,w):
    for shift,m in sites:
        z = x+shift
        G,H = thermal(z.l,z.h)
        yield z, m*G, H

def hessian(sites,x,w):
    xx,xw,ww = iv(0),iv(0),iv(0)
    for z,G,H in terms(sites,x,w):
        xx += w*G*((z-w)*(3*H*H-1)/2 - 2*H)
        xw += G*(1 - (z-2*w)*H)
        ww -= 2*G
    return xx,xw,ww

def localize():
    l,h = iv('2.39935728'),iv('2.39935729')
    assert (l*b(l)).h<2*S and (h*b(h)).l>2*S
    z = span(l,h)
    assert (z*z*g(z)/4).h < iv('.10982').l
    assert g(2).h < iv('.1051').l and g(3).l > iv('.045').h
    assert (9*g(3)/4).h < iv('.102').l
    assert (169*g(13)/4).h < iv('.000096').l
    assert iv('1.004').l > A.h >= A.l > S and D.l > 13*S
    for p in (iv('.1051'), iv('.10982')-iv('.045')*iv('.14')*iv('.14')):
        assert (iv('1.004')*(p+2*iv('.000096'))).h < iv('.10978').l
    print("Localization passed.")

def certify_curvature():
    for i in range(100):
        x = 2+span(i,i+1)/100
        for j in range(-14,14):
            w = x/2+span(j,j+1)/100
            for sites in (one, outer, middle):
                a,c,d = hessian(sites,x,w)
                a += iv('.001')
                d += iv('.001')
                assert a.h<0 and (a*d-c*c).l>0
    print("Curvature passed on 2800 boxes for all three objectives.")

def certify_peak(sites,label,x,w):
    x,w = iv(x),iv(w)
    assert x.l>2*S and x.h<3*S and abs(w-x/2)<iv('.14').l
    p,u,v = iv(0),iv(0),iv(0)
    for z,G,H in terms(sites,x,w):
        p += w*(z-w)*G
        u += w*G*(1-(z-w)*H)
        v += (z-2*w)*G
    assert p.l>iv('.10978').h
    assert abs(u)+abs(v)<S//10**37
    print(label,"trial power",fixed(p))
    # For any stationary point in the strip.
    return p,w+span('-1e-34','1e-34')

if __name__ == '__main__':
    localize()
    certify_curvature()
    _,w0 = certify_peak(one,'Single',
      '2.39935728051546766783273969728228388852292',
      '1.19967864025773383391636984864114194426146')
    p,w = certify_peak(outer,'Outer',
      '2.399322809780463219738551332033198151769535',
      '1.199678676966818309556019788538002969165005')
    q,_ = certify_peak(middle,'Middle',
      '2.390796964049025082843862043904838976152613',
      '1.193365920000603478661336041217122451368565')
    assert (p-q).l > iv('1.46e-13').h
    assert (w-w0).l > iv('3.67090844756e-8').h
    assert (w-w0).h < iv('3.67090844757e-8').l
    print("Trial power gap",fixed(p-q))
    print("Voltage gain",fixed(w-w0))
