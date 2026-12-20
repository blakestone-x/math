"""Additional circuits with probe temperatures inside the lead range."""
import engine
from engine import dec,S,C
def data(h):
    if h==8:
        shift=26
        params='3.9955406813 42.25169959 7.9481800203 8.9781895815 44.810010667 3.8565428624e-05 7.1145613373e-08 2.768858595e-07 .00042037026633 .2'
        seed='6.0125203209760510527126509 2.10337264538554733523422367 31.8433701691607610040781601 1.03001082315480422520246441 -8.3360443505667533568565270'
    else:
        assert h==20
        shift=30
        params='7.9999056361 48.514597695 10.530084256 13.600550153 49.809863655 .00012857479292 4.2066329058e-06 1.7833538869e-05 .0022335655262 .15'
        seed='8.5483822366041789485347202 3.19432834787277625599387360 42.0365446281044721553547361 1.03196793591764277566796270 -15.4806074174733437176129669'
    V,x,p,a,y,w1,w2,wa,wx,wy=dec(params)
    assert min(w.l for w in (w1,w2,wa,wx,wy))>0
    assert (p+w2/2).h<(a-wa/2).l and (a+wa/2).h<(x-(w1+wx)/2).l and (x+(w1+wx)/2).h<(y-wy/2).l
    gates=[(x,w1,0,1),(p,w2,0,1),(a,wa,0,3),(y,wy,1,3)]
    for k in (-1,1):gates.append((x+k*(2*w1+wx)/4,wx/2,1,2))
    z=dec(seed)
    for i in (0,2,4):z[i]-=shift
    return C(h),V-shift,[(e-shift,w,i,j) for e,w,i,j in gates],z
if __name__=='__main__':
    for h in [8,20]:
        engine.certify(h,data)
