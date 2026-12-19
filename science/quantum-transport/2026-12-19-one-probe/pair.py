"""Full-line, two independent probes with complementary one-window routing.
Python 3.11+, mpmath 1.3.0. Run 'python3 pair.py > pair.json'.
"""

from mpmath import mp
import json


def trial(width, v):
    hot, cold = mp.mpf(2), mp.mpf(1)
    V, U = (hot-cold)*v, hot*v
    g = mp.exp(-v)/(1+mp.exp(-v))**2
    K = 9*hot*(hot-cold)**2*v**3*g/(8*cold)

    def moments(T, mu):
        def primitive(E):
            arg = -mp.exp((mu-E)/T)
            n = -T*mp.log1p(-arg)
            return n, E*n+T**2*mp.polylog(2,arg)
        return tuple(y-x for x,y in zip(primitive(U),primitive(U+width)))

    h, c = moments(hot,0), moments(cold,V)
    J0, Q0 = (x-y for x,y in zip(h,c))
    m_A, m_B = V+J0, -J0
    T_A = mp.sqrt(cold**2+6/mp.pi**2*(Q0-V*J0-J0**2/2))
    T_B = mp.sqrt(hot**2-6/mp.pi**2*(Q0+J0**2/2))
    assert T_A > 0 and T_B > 0
    A, B = moments(T_A,m_A), moments(T_B,m_B)
    J, Q = (u-x+y-w for u,x,y,w in zip(h,A,B,c))
    P = V*J
    deficit = 1-U*J/Q
    assert 0 < deficit < 1
    upper = K*(deficit/(1-deficit))**2

    # Use physical occupations directly in each of the three energy intervals.
    def integration(T1,mu1,T2,mu2,inside):
        def f(E):
            return 1/(1+mp.exp((E-mu1)/T1))-1/(1+mp.exp((E-mu2)/T2))
        intervals = [(U,U+width)] if inside else [(-mp.inf,U),(U+width,mp.inf)]
        return [sum(mp.quad(lambda E: E**k*f(E), region) for region in intervals)
                for k in (0,1)]

    HA = integration(hot,0,T_A,m_A,True)
    BC = integration(T_B,m_B,cold,V,True)
    HB = integration(hot,0,T_B,m_B,False)
    AC = integration(T_A,m_A,cold,V,False)
    balance = max(abs(a-b)/s for x,y in ((HA,AC),(HB,BC))
                  for a,b,s in zip(x,y,(J,Q)))
    residual = max(abs(a+b-s)/s for a,b,s in zip(HA,HB,(J,Q)))
    assert max(balance,residual) < mp.mpf("1e-45")

    def fmt(x):
        return mp.nstr(x,24)
    return {k:fmt(x) for k,x in dict(TH=hot,TC=cold,V=V,width=width,window_start=U,
            mu_A=m_A,mu_B=m_B,T_A=T_A,T_B=T_B,J=J,Q=Q,P=P,efficiency=P/Q,
            deficit=deficit,K_star=K,ratio_to_universal_direct_upper=P/upper,
            ratio_to_K_star_gap_squared=P/(K*deficit**2),
            normalized_probe_residual=balance,normalized_hot_residual=residual).items()}


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without -O")
    mp.dps = 70
    v = mp.findroot(lambda x:x*mp.tanh(x/2)-3,3)
    results = [trial(mp.mpf(w),v) for w in ("1","0.2","0.01","0.0001")]
    print(json.dumps(results, indent=2))
