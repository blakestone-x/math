"""Check concrete integer witnesses at K=1; no Lean or geometric verification."""

J = 10**30
s = 10**20
n = 10**320000
M0 = 36 * 81
C0 = 16 * M0**2 + 1
N = 2*M0

def require(value):
    if not value:
        raise ArithmeticError("failed bound")

def circle(q):
    # q is reciprocal density. All reciprocal inputs in this replay are integers.
    b = 2*q
    ei = 4*(b+1)*q
    di = 8*(b+1)**2*q
    hi = 16*32*di*ei**2
    require(hi <= 2**24*q**7)
    threshold = max(8, 1, 81*hi**3, 10*hi, 10*di, 10+2*b, (7+2*b)*q)
    require(threshold <= 2**80*q**21)
    return threshold

def anchors(q, B):
    T = 12*(4*B+1)*q
    zi = 72*T*q
    gi = max(256*zi**14, 2*zi**5+12*zi**4+64*zi**8+2*zi)
    require(zi <= 2**16*q**2 and gi <= 2**232*q**28)
    threshold = max(circle(q*gi), 3, 8*q+1, 3*q*gi+1)
    require(threshold <= 2**5000*q**610)
    return threshold

require(22*11 < 7*36 and C0 == 136048897 and s**3 == J**2)
require(n > 2*J**2+2 and n >= 400*J**2)
require(6*J*200*J == 1200*J**2)
require(100*J*4 - 3*4 - 8*J*3*4 > 100*J*3)
require(J-1 > 16*C0*s + 2)
print("one-band geometry constants and final strict contradiction: PASS")

r = 42*J**15
ei = 2*(32*N*N*J**2+1)
Q = 2**38*J**17
q1, q2, q3, q4 = 1200*J**2, 2*(4*N*J**2+1), 4*(J+1), ei*(r+1)
require(ei <= 2**32*J**2 and max(q1,q2,q3,q4) <= Q)
require(2**5000*Q**610 == 2**28180*10**311100 < n)
require(2**100 < 10**31 and 282*31 + 311100 < 320000)
for label, value in [
        ("minimum-distance chain", anchors(q1,2)),
        ("few-layer circle", circle(q2)),
        ("long edges", max(5,circle(q3))),
        ("pair bound", max(1,anchors(q4,1))),
        ("remainder", max(2,256*N*N*J*s))]:
    require(value <= n)
    print(label + ": PASS; threshold bit length =", value.bit_length())
print("n >= 10^320000: arithmetic PASS")

