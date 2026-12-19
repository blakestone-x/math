"""Two reciprocal laws with identical total routing and opposite power decisions."""
from copy import deepcopy
from certify_moments import (F, I, ALL, Q, R, TOL, load, yrows, quad, direct, terms,
                             assess, synth, TV)

WITNESSES = [("-1.20646121", "-0.85389005", "-1.68024978", "-0.53045973"),
             ("-1.20457092", "-0.84904824", "-1.67548728", "-0.53041531")]


def test(adverse):
    index = 8
    row = load(index)
    assert TV[index] >= F(".004")
    limits = list(terms(index, [[F(0)]*4 for _ in Q]))
    r = deepcopy(row)
    v = row["v"]
    y = r["center"] = list(map(F, WITNESSES[int(adverse)]))
    box = F(".002")
    assert all(abs(q-w)+F("1.4")*box*h < F("1.4")*h
               for q, w, h in zip(y, row["center"], row["radius"]))
    r["states"] = [(v, F(".5")), (-y[0], -y[1]), (-y[2], -y[3]), (v, F(1))]
    ct = [0]
    _, _, m = next(quad([F(-64), F(64)], r, ct))
    assert ct[0] < 10**6
    E = 128*TOL + F(1, 10**20) + F(2, 10**9)
    beta = F(".002") if adverse else F(0)
    alpha = R - 2*beta
    bounds = []
    for k, (C, (_, _, lip, th)) in enumerate(zip(yrows(row), limits)):
        mid = (C[1][1]-C[1][2])*F(".05")*(1/r["states"][1][1]-1/r["states"][2][1])
        er = F(0)
        for e, (i, j) in enumerate(ALL):
            for q in Q:
                z = alpha*m["t", -1, e][q] if e < 4 else 0
                if e in (1, 2, 4, 5):
                    z += beta*m["one", -1, e][q]
                weight = C[q][i]-C[q][j]
                mid += z*weight
                er += E*abs(weight)
        er += box*lip
        if k in I:
            assert lip < th and abs(mid)+er < box*th
        else:
            bounds.append((mid-er, mid+er))
    (p, P), (q, H) = bounds
    star, cap = direct()
    assert q > 0 and H+F(".0004") < cap.lo
    if adverse:
        assert F(".3109") < p < P < F(".3112") < star.lo
        assert F("1.4970") < q < H < F("1.4973")
    else:
        assert star.hi < F(".3336") < p < P < F(".334")
        assert F("1.4839") < q < H < F("1.4843")
        assert F(".999")*p-F(".0001") > star.hi
    print("bad" if adverse else "good", "gross_P", float(p), float(P), "Q", float(q), float(H))


if __name__ == "__main__":
    for bad in (False, True):
        test(bad)
    for n in (2, 8):
        assert assess(8, synth(8)[:n], forward=True)[0]
