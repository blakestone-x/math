from math import gcd
for n in range(7, 12):
    ell = (n-1)//2
    while gcd(ell,n-ell) != 1:
        ell -= 1
    big = n-ell
    D = 3*(2**ell + 2**big - 2)-big
    deficits = []
    for m in range(2,n+1):
        r = n-m
        for L in range(2,m+1):
            if m % L:
                continue
            h=m//L
            C=(2**L + (-1)**L*2)**h * 3**r
            B=m*3**((r+2)//3)
            deficits.append(C-B)
    print(n,D,min(deficits))
    assert min(deficits) > D
