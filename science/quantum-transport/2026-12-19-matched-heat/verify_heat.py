"""Matched-heat construction. Every test uses rational interval enclosures."""

import json
from itertools import product
from pathlib import Path

from heat_intervals import F, benchmark, moments, weights


P0,Q0 = benchmark()


def run(row, t_hc=1, t_ba=1, k_hb=0, k_ba=0, k_ac=0):
    v,z = row["v"],row["z"]
    A,B = row["A"],row["B"]
    states = {"H":(v,F(1,2)), "C":(v,F(1)), "A":A,"B":B}
    ta,tb = 1/A[1],1/B[1]
    assert 1 < ta < tb < 2
    if row["name"]=="bounded potentials":
        for a,b in (A,B):
            assert v/100 < 2*v-a/b < 99*v/100
    l,r,*s = row["BA"]
    d,*e = row["HC"]
    assert 0 < z < l < r < d
    assert A[1] > B[1] and A[0]+A[1]*l > B[0]+B[1]*l
    h,hx = [t_hc*y for y in moments(states,"HC",z,d)]
    m,mx = [t_ba*y for y in moments(states,"BA",l,r)]
    if s:
        assert r < s[0] < d and not e
        delta = moments(states,"BA",r,s[0])
    else:
        assert d < e[0]
        delta = moments(states,"HC",d,e[0])
    p = v*(m+h)
    flux = k_ba*(tb-ta)
    q = 2*p+mx+hx+flux
    dp = v*delta[0]
    dq = 2*dp+delta[1]
    assert dp.lo > 0 and dq.lo > 0
    mode = row["mode"]
    if mode == "heat":
        trim = (Q0-q)/dq
    elif mode == "power":
        trim = (P0-p)/dp
    else:
        assert mode == "both"
        trim = (2-p/P0-q/Q0)/(dp/P0+dq/Q0)
    trim.inside(0,1)
    if s:
        m += trim*delta[0]
        mx += trim*delta[1]
    else:
        h += trim*delta[0]
        hx += trim*delta[1]
    # The same (particle,shifted energy) vector including the phonon flow
    # crosses each of HB, BA, AC. Correct electronic targets separately.
    w = []
    for pair,k,dT in (("HB",k_hb,2-tb),("AC",k_ac,ta-1)):
        pivot = row[pair+"_split"]
        assert -32 < pivot < 0
        u = moments(states,pair,-32,pivot)
        v2 = moments(states,pair,pivot,z)
        assert u[0].hi < 0 < u[1].lo and v2[1].hi < 0 < v2[0].lo
        assert (u[0]*v2[1]-u[1]*v2[0]).hi < 0
        w.extend(weights(u,v2,(m,mx+flux-k*dT)))
    p = v*(m+h)
    q = 2*p+mx+hx+flux
    gain = p/P0-1
    saving = 1-q/Q0
    eta = (p/q).inside(0,F(1,2))
    gap = {"heat":saving, "power":gain, "both":gain-saving}[mode]
    assert gap.lo <= 0 <= gap.hi
    assert all(x.hi-x.lo < F(1,10**22) for x in [trim,*w,p,q,gain,saving,eta])
    return [p,q,eta,gain,saving,trim,*w]


def check():
    rows = json.loads(Path(__file__).with_name("designs.json").read_text(),
                      parse_float=F,parse_int=F)
    print("Elastic",P0.brief(),Q0.brief(),(P0/Q0).brief())
    print("P, Q, efficiency, gain, saving, trim, HB-low, HB-high, AC-low, AC-high")
    checks = [(3,".1701428",".1701429"), (4,".2979994",".2979996"),
              (3,".1204574",".1204575"), (3,".0793339",".0793341")]
    for row,(index,low,high) in zip(rows[:-1],checks,strict=True):
        q = run(row)
        q[index].inside(low,high)
        if row["mode"] == "both":
            q[4].inside(low,high)
        print(row["name"],*(x.brief() for x in q))
    row = rows[-1]
    results = []
    for th,tb in product([row["Tmin"],F(1)],repeat=2):
        for khb,kba,kac in product([F(0),row["Kmax"]],repeat=3):
            results.append(run(row,th,tb,khb,kba,kac))
    for values in results:
        values[3].inside(".1200886",".1445572")
        values[0].inside(".3543363",".3620770")
        values[2].inside(".2329742",".2380636")
        for x in values[5:]:
            x.inside(".05",".95")
        for x in values[6:]:
            x.inside(".74",".95")
    print("worst",*(x.brief() for x in min(results,key=lambda r:r[3].lo)))
    print("limits",*(f"[{float(min(x.lo for x in col)):.10f},{float(max(x.hi for x in col)):.10f}]" for col in zip(*results)))


if __name__ == "__main__":
    check()
