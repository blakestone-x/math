rows = """00000000000000
00022032213210
00111303232022
00133321120132
00302123001222
01232231032010
01310223323101
02002111233302
02031202311133
02120022002331
02201320210320
02323013121013
03210101023223
03223200201201"""
E = [[int(c) for c in r] for r in rows.splitlines()]
d = len(E)
assert d == 14 and all(len(r)==d and set(r)<=set(range(4)) for r in E)
pairs = 0
for x in range(d):
    for z in range(x):
        h = [0]*4
        for y in range(d):
            h[(E[x][y]-E[z][y])%4] += 1
        assert h[0]==h[2] and h[1]==h[3]
        pairs += 1
assert pairs == 91
n = d*d
C = [1,0,-1,0]
K = [[d*(i==j)+C[(E[j//d][i%d]-E[j//d][j%d]+E[i//d][j%d]-E[i//d][i%d])%4] for j in range(n)] for i in range(n)]
assert all(K[i][j]==K[j][i] for i in range(n) for j in range(n))

def detmod(K,p):
    assert p>1 and all(p%a for a in range(2,1+int(p**.5)))
    M = [[x%p for x in row] for row in K]
    det = 1
    for k in range(len(M)):
        pivot = next((i for i in range(k,len(M)) if M[i][k]),None)
        if pivot is None:
            return 0
        if pivot != k:
            M[k],M[pivot] = M[pivot],M[k]
            det = -det
        v = M[k][k]
        det = det*v % p
        inv = pow(v,p-2,p)
        for i in range(k+1,len(M)):
            a = M[i][k]*inv % p
            for j in range(k,len(M)):
                M[i][j] = (M[i][j]-a*M[k][j]) % p
    return det%p

for p,res in [(101,47),(1009,796),(1000003,273750)]:
    assert detmod(K,p)==res
print("91 orthogonality pairs; 196-dimensional determinant nonzero: PASS")
