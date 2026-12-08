#!/usr/bin/env python3
"""Independent trial-prime and explicit divisor-sum audit of the four p43 pilot receipts."""
import hashlib
import json
import math
import resource
import sys
import time

PINS = {"43,283,2887":[1248,"39e024683ff279e5ff521faac0222e97c787c9d27571468e9c5dec7893554b9d","ff17a933e1cff424d9e8728cddd314ba8d66fe66d8aa3a9f82eba88a548acaae","b562c05ce9a0ad3804e5e0d6a23c4f51dd24830149e2d5ffd89199f9a9df506b",1],"43,263,14173":[1611,"8ea4f9fca351150a65575a710af38f4374387d871039993393c86e5756f7bfc9","1306bad57386832b07ce55690745e3d1ff127de910f503f7f37dbf69a73c1eec","b28c0d546f8cbcfb16b96cd75fea697a3c16f8f73c4fe5ff34141dd5a6403b10",1],"43,269,6329":[766,"cef24f23535827701a6c9b1dd0eab11f4c58ec682faaf0f8e888caf06b504aaf","c6fc25a63c8ff3d4b3e7d6509c2c853655cd65e10c0f9e8c6a4b2b85f24f549b","4fc457c9ea1b6e59862c0667c5d4d555a7114764e30fdf2d979d3b21b9f8b5ea",1],"43,271,5351":[649,"51c20efc7ed23c1d91c310c76edec52149ec959ac4305644ad34076ac6503b9c","a7b77eec6d16af1172a1ca74e985206802e9e1b3075f9167e294ff4e3f261f35","2db86b2446620da816572d9ba27bc2de847ac0122bf6e1a87f81dbc539482059",50]}
T0 = time.monotonic()
CAP = 20_000
GATES = ("oneZero", "oppositeSign", "shiftTooSmall", "outsideOwner",
         "valuationBit", "notDivisible", "different")


def need(ok, detail):
    if not ok:
        raise RuntimeError(detail)


def guard():
    need(time.monotonic() - T0 < 44, "wall guard")
    need(resource.getrusage(resource.RUSAGE_SELF).ru_maxrss <= 150 * 1024, "RSS guard")


def line(value):
    return (json.dumps(value, ensure_ascii=True, separators=(",", ":")) + "\n").encode()


def sha(b):
    return hashlib.sha256(b).hexdigest()


def trial_prime(v):
    return v > 1 and all(v % d for d in range(2, math.isqrt(v) + 1))


def explicit_local(v, e):
    # Ascending enumeration of all divisors of v^e; no geometric closed form.
    need(0 <= e < CAP and v >= 2, "explicit local exponent")
    H = S = 0
    power = 1
    for i in range(e + 1):
        H += (i + 1) * power
        S += power
        if i < e:
            power *= v
    return H, S, (e + 1) * power


def audit(obj):
    guard()
    r = obj["receipt"]
    p, q, s = V = list(map(int, r["selector"].split(",")))
    key = r["selector"]
    ix, block, owner_sha, receipt_sha, target = PINS[key]
    need(p == 43 and p < q < s and all(trial_prime(v) for v in V), "ordered trial primes")
    need(obj["mode"] == "exact" and r["originalIndex"] == ix and r["inputBlockSHA"] == block
         and r["ownerSHA"] == owner_sha and sha(line(r["owners"])) == owner_sha
         and obj["digest"] == receipt_sha and sha(line(r)) == receipt_sha,
         "immutable terminal receipt identity")
    auth = r["bounds"]
    need(auth["V"] == V and auth["slots"] == target and len(r["owners"]) == auth["windows"],
         "interval extent")
    dyadic = explicit_local(2, 36)
    data, min_d, max_d, max_valuation, signs = [], None, None, -1, {}
    ray_h = hashlib.sha256()
    seen = set()
    for idx, owner in enumerate(r["owners"]):
        i, e, j, u, lo, hi, k, v, floor, ub, pb = owner
        need(sorted([i, j, k]) == [0, 1, 2] and V[j] == u and V[k] == v and v == 43,
             "owner prime rank")
        need(1 <= e < CAP and 1 <= lo < hi < CAP and 1 <= floor < ub < CAP and ub <= auth["zMax"]
             and pb <= auth["powerBits"], "owner prior exponent/bit cap")
        H0, S0, U0 = explicit_local(V[i], e)
        need(r["windowGates"][idx] == {kk: hi - lo if kk == "valuationBit" else 0 for kk in GATES},
             "per-owner observed gates")
        for f in range(lo, hi):
            guard()
            identity = (i, e, j, f, k)
            need(identity not in seen, "disjoint owner slot")
            seen.add(identity)
            H1, S1, U1 = explicit_local(u, f)
            HH, SS, UU = dyadic[0] * H0 * H1, dyadic[1] * S0 * S1, dyadic[2] * U0 * U1
            w = v - 1
            z = w * SS - HH
            theta = 2 * w * UU - v * HH  # W=2n_prefix*tau(n_prefix), including the dyadic factor.
            need(z != 0 and theta != 0 and (z > 0) == (theta > 0), "signed coefficients")
            B, rem = divmod(v * abs(z), w * abs(theta))
            need(0 <= rem < w * abs(theta), "divmod")
            d = B - 1
            need(d >= floor and d >= abs(z).bit_length() and abs(z).bit_length() <= ub,
                 "integer exponent and independent coefficient bound")
            # Independent repeated division certificate; no v^d is formed.
            vz, val = abs(z), 0
            while vz % v == 0:
                vz //= v
                val += 1
                need(val < CAP, "valuation loop guard")
            need(d > val, "final prime-power cannot divide nonzero coefficient")
            ray = [idx, f, "valuationBit", str(B), abs(z).bit_length()]
            data.append(ray)
            packed = [idx, i, e, j, u, f, v, z, theta, B, "valuationBit", "", ""]
            ray_h.update((",".join(map(str, packed)) + "\n").encode())
            min_d = d if min_d is None else min(min_d, d)
            max_d = d if max_d is None else max(max_d, d)
            max_valuation = max(max_valuation, val)
            sg = str(int(z > 0))
            signs[sg] = signs.get(sg, 0) + 1
    st = r["stats"]
    need(len(data) == target and r["rays"] == data and r["rayDigest"] == ray_h.hexdigest()
         and st["counts"] == {k: target if k == "valuationBit" else 0 for k in GATES}
         and st["entered"] == target and all(st[k] == 0 for k in
             ("comparisonOriginal", "comparisonScaled", "confirmed", "largestTestExponent",
              "largestTestPowerBits")) and not r["residualRows"], "complete observed gate audit")
    return {"selector": key, "slots": target, "forcedD": [min_d, max_d],
            "maxV43OfZ": max_valuation, "signCounts": signs, "rayDigest": ray_h.hexdigest()}


def main():
    raw = sys.stdin.buffer.read(25_001)
    need(0 < len(raw) <= 25_000, "exact receipt input size")
    rows = [json.loads(s) for s in raw.splitlines()]
    need([r["receipt"]["selector"] for r in rows] == list(PINS), "exact disjoint scope and order")
    results = [audit(r) for r in rows]
    need(sum(r["slots"] for r in results) == 53, "four support total")
    guard()
    sys.stdout.buffer.write(line({"inputSHA": sha(raw), "audit": results, "slots": 53}))


if __name__ == "__main__":
    main()
