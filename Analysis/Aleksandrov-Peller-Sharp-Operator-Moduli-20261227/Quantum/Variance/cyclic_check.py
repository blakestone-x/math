"""Exact local inertia on the three-line configuration space."""
import sympy as sp


def inertia(H):
    assert H.is_symmetric()
    # det(t I + H) has only real roots. Its positive roots are exactly
    # the negative eigenvalues of H, counted with multiplicity.
    poly = (-H).charpoly().all_coeffs()
    assert poly[-1] != 0
    signs = [1 if c > 0 else -1 for c in poly if c]
    return sum(a != b for a, b in zip(signs, signs[1:]))


def blocks():
    R = sp.Matrix([[0, 2, 1, -3, 0, 1],
                   [2, 1, -2, -1, 2, -3],
                   [1, -2, 2, 2, 1, -1],
                   [-3, -1, 2, 5, 2, -4],
                   [0, 2, 1, 2, 7, 2],
                   [1, -3, -1, -4, 2, -4]])
    T = 64
    data = []
    for a in range(3):
        b, c = (a+1) % 3, (a+2) % 3
        B = sp.zeros(6, 3)
        B[b,a], B[a,b], B[c+3,c] = -1, 1, 1
        G = sp.zeros(9)
        G[a,b] = G[b,a] = 1
        G[c,c] = T*T
        G[3:,:3], G[:3,3:] = T*T*B, T*T*B.T
        perm = [3*(i//3) + ((i-a) % 3) for i in range(6)]
        G[3:,3:] = T**3*R.extract(perm, perm)
        data.append(G)
    return data + [T*T*sp.eye(9)]


def core(sign, data):
    columns = [j for j in range(27) if j not in (0, 10, 20)]
    Y = [sp.eye(27)[9*a:9*a+9, columns] for a in range(3)]
    h = sp.zeros(24)
    linear = sp.zeros(1, 24)
    value = 0
    for a in range(3):
        b = (a+1) % 3
        for G in data:
            c = G[a,b]
            L = sign*G[:,b].T*Y[a] + G[a,:]*Y[b]
            value += c*c
            if sign == 1:
                linear += 2*c*L
            Z = Y[a].T*G*Y[b]
            h += L.T*L + c*(Z+Z.T) - c*c*(Y[a].T*Y[a]+Y[b].T*Y[b])
    assert value == 3 and linear.is_zero_matrix
    return inertia(h)


def extra(sign):
    Y = [sp.eye(6)[2*a:2*a+2,:] for a in range(3)]
    B = sp.Matrix([[1,0,1],[0,1,1]])
    H = [sp.Matrix([[-2,-3],[-3,-6]]), sp.Matrix([[-1,2],[2,2]]),
         sp.Matrix([[1,2],[2,5]])]
    h = -2*sp.eye(6)
    for a in range(3):
        b = (a+1) % 3
        L = sign*B[:,b].T*Y[a] + B[:,a].T*Y[b]
        Z = Y[a].T*H[a]*Y[b]
        h += 256**2*L.T*L + 64*(Z+Z.T)
    return inertia(h)


def check():
    data = blocks()
    base = [core(s, data) for s in (1, -1)]
    add = [extra(s) for s in (1, -1)]
    print("Three-line loss. Core and extra block indices (real, imaginary):", base, add)
    assert base == [3,4] and add == [1,0]


if __name__ == "__main__":
    check()
