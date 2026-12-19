"""Independent midpoint forward solver plus illustrative noise replay. NumPy 2 and SciPy."""
from certify_moments import assess, synth, F, ROOT
from drive_masks import panels
from survey import reduce, parameters, UNIT
from scipy.optimize import root
from scipy.special import expit
import numpy as np
import json

SEED = 202612199
TRIALS = 64


def responses(index, beta, cells):
    row = json.loads((ROOT / "2026-12-19-loss" / "loss.json").read_text())[index]
    v, c = row["v"], np.array(row["center"])
    d = .25 / cells
    x = np.arange(-64, 64, d)+d/2
    p, z, g = row["s"]
    A = g*np.prod(x[None, :]-np.array(z)[:, None], axis=0)
    B = np.prod(x[None, :]-np.array(p)[:, None], axis=0)
    s = A*A/(A*A+B*B)
    perm = np.eye(4)
    X = perm[[2, 3, 0, 1]]
    Y = perm[[3, 2, 1, 0]]
    Z = perm[[1, 0, 3, 2]]
    T = (.99-2*beta)*(Y[:, :, None]+(X-Y)[:, :, None]*s)
    T += (.01*perm+beta*(Y+Z))[:, :, None]
    L = perm[:, :, None]-T
    assert np.max(abs(T.sum(axis=0)-1)) < 1e-14 and T.min() >= 0

    def occ(y):
        st = np.array([[v, .5], -y[:2], -y[2:], [v, 1.]])
        return expit(-st[:, 0, None]-st[:, 1, None]*x)

    def moments(y):
        current = np.einsum("abx,bx->ax", L, occ(y))
        flux = current @ np.column_stack((np.ones_like(x), x))*d
        flux[1:3, 1] += np.array([1., -1.])*.05*(1/y[3]-1/y[1])
        return flux
    sol = root(lambda y: moments(y)[1:3].ravel(), c, tol=1e-11)
    assert sol.success and np.max(abs(sol.fun)) < 1e-10
    flux = moments(sol.x)
    assert np.max(abs(flux.sum(0))) < 1e-10
    P = v*flux[0, 0]
    Q = 2*P+flux[0, 1]
    keep = abs(x) < 32
    b = (np.arange(cells)+.5)/cells
    bern = np.array([(1-b)**3, 3*b*(1-b)**2, 3*b*b*(1-b), b**3])
    f = occ(c)
    ideal = [f, x*f]
    for n, p in ((1, 2.5), (2, 5)):
        g = f[n]*(1-f[n])*perm[:, n, None]
        ideal.extend((g, x**2*g, (x+p)**2*g))
    exact, actual = [], []
    for j, scale in enumerate((4.25, 17.5, 1.2, 8, 7, 2, 42, 30)):
        coeff = np.array([coef for _, _, coef in panels(index, j)], float).reshape(256, 4, 4)
        shapes = np.einsum("bni,ns->ibs", coeff, bern).reshape(4, -1)
        assert shapes.min() >= 0
        for dest, drive in ((exact, ideal[j][:, keep]/scale), (actual, shapes)):
            dest.append(np.einsum("abx,bx->a", L[:, :, keep], drive)*d)
    return np.array(actual), np.array(exact), P, Q


def trial(z, count, rng, precise=False):
    # A heavy-tailed observation example. Statistical perturbations here are
    # synthetic instrument errors, not a physical four-port phase simulator.
    frames = []
    bias = np.array([.31, -.08, -.11, .9])
    for j in range(count):
        n, _, V, _ = parameters(8, count, j, precise)
        # Rademacher contamination at 0.005 incidence. Independent across
        # exposures. Project onto port contrasts and standardize the variance.
        take = (rng.random((n, 4)) < .005)*rng.choice([-1, 1], size=(n, 4))
        noise = np.sqrt(float(V)/(.005*.75))*(take-take.mean(axis=1, keepdims=True))
        raw = z[j]+noise+bias+rng.normal(size=(n, 1))
        corrected = raw-bias
        corrected -= corrected.mean(axis=1, keepdims=True)
        frames.append(np.rint(corrected/float(UNIT)).astype(int).tolist())
    return reduce(8, frames, precise)


if __name__ == "__main__":
    rng = np.random.default_rng(SEED)
    print("seed", SEED, "trials per device and plan", TRIALS)
    for beta in (0., .001, .002):
        a, e, P, Q = responses(8, beta, 256)
        b, f, P2, Q2 = responses(8, beta, 512)
        assert max(abs(P-P2), abs(Q-Q2)) < 1e-11
        assert np.max(abs(a-b)) < 1e-10 and np.max(abs(e-f)) < 1e-10
        if not beta:
            assert np.max(abs(f-np.array(synth(8), float))) < 1e-9
        print("beta", beta, "gross", P2, "heat", Q2, "shape deviation", np.max(abs(b-f)))
        for count, precise in ((2, False), (8, False), (8, True)):
            count_ok = count_miss = 0
            for _ in range(TRIALS):
                out = trial(b, count, rng, precise)
                ok = assess(8, out, precise=precise)[0]
                count_ok += int(ok)
                count_miss += int(ok and (.999*P2-.0001 <= .31634672 or Q2+.0004 >= 1.52092505))
            print("drives", count, "precise" if precise else "standard", "accepted", count_ok, "abstained", TRIALS-count_ok,
                  "accepted below target or over cap", count_miss)
