"""Exact transfer from the certificates at b=5000. Run the form checks first."""
from verify import F, load, prepare

if not __debug__:
    raise RuntimeError("Enable assertions")

# Each row stores the enclosure, j, tau, the largest deletion upper
# bound, then the pairs (relative spectral margin, sup norm bound).
cases = [
    ("main", F(50,10**15), F(5,10**7), F("11.050186401"),
     [(F(2,10**5), F(1,8))]),
    ("D3", F(1,10**19), F(2,10**9), F("11.056287533"),
     [(F(1,10**7), F(1,8)), (F(15,10**9), F(1,100))]),
    ("D4", F(6,10**20), F(64,10**11), F("11.056376113"),
     [(F(2,10**8), F(1,8)), (F(1,10**8), F(1,50)),
      (F(45,10**10), F(1,100))])]
rho = F(1,10**11)
prev = None
for dim,(name,inc,tau,deleted,bands) in enumerate(cases,2):
    d = load(name)
    _,_,_,scale,I,J,L = prepare(d,dim>2)
    lam = F(d['l'],scale)*(1+inc)/I**2
    j = J/I**2
    U = j+5000*lam
    assert 0<=U-L<tau**2 and 1<=j and j+7*tau<5
    # The exact minimizer at b' is at most 2 rho from the one at b.
    e = tau+2*rho
    assert (1-rho)*L>(1+rho)*deleted and e<1
    lower = ((1-rho)*L-j-7*e)/(5000*(1+rho))
    for delta,C in bands:
        upper = (1+delta/2)*(1-delta)*lam+(1+2/delta)*C*e**2
        assert 0<upper<lower
    print("d =", dim, "support unchanged for relative b shift <= 1e-11")
    if prev is not None:
        V,k = prev
        r = F(1,25) if dim==3 else F(1,200)
        margin = L-V-r*(abs(L-V-j+k)+7*tau)-r*r*(j-1+7*tau)
        assert L>V and margin>(F('0.00036') if dim==3 else F('0.00000082'))
        print("over d =",dim-1,"for relative b shift <=",r,
              "margin in billionths exceeds",(int(margin*10**9)-1))
    prev = U,j
