import mpmath as mp
import random
mp.mp.dps = 50
rng = random.Random(721)
worst = mp.mpf('0')
count = 0
for th in [mp.mpf(0), mp.pi/12, mp.pi/4, mp.pi/3, mp.pi/2]:
    for i in range(12):
        q0 = mp.mpc(rng.uniform(-2, 2), -rng.uniform(.2, 2))
        q = mp.mpc(rng.uniform(-2, 2), -rng.uniform(.2, 2))
        a = mp.log(q0) + 2j*mp.pi*rng.randint(-1, 1)
        b = mp.log(1-q0) + 2j*mp.pi*rng.randint(-1, 1)
        rot = mp.exp(-1j*th)
        def xy(z):
            return rot*(mp.log(z)-a), rot*(mp.log(1-z)-b)
        def primitive(z):
            l, k = mp.log(z), mp.log(1-z)
            return -2*mp.polylog(2,z)-l*k-b*l+a*k
        def energy(z):
            X, Y = xy(z)
            return (mp.im(rot**2*primitive(z)) +
                    mp.im(X)*mp.re(Y)-mp.im(Y)*mp.re(X))/2
        X, Y = xy(q)
        for direction in [1, 1j]:
            actual = mp.diff(lambda t:energy(q+t*direction), 0)
            predicted = (mp.re(Y)*mp.im(rot*direction/q) +
                         mp.re(X)*mp.im(rot*direction/(1-q)))
            worst = max(worst, abs(actual-predicted))
            count += 1
print(count, mp.nstr(worst, 8))
assert count == 120 and worst < mp.mpf('1e-40')
