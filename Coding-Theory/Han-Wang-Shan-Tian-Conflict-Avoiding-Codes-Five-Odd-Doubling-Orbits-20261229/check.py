from itertools import combinations_with_replacement
for xi in (0, 1):
    for i in range(1, 5):
        j = 5-i
        T = [(x,y) for x in range(i+1) for y in range(j+1)
             if (x,y) != (i,j)]
        A = [k for k,t in enumerate(T)
             if not (xi and t == (i,j-1))]
        B = sum(1<<k for k in A
                if T[k][0] == i or T[k][1] == j)
        D = set()
        for inds in combinations_with_replacement(A, 3):
            tr = [T[k] for k in inds]
            if all(sum(t[c] == min(v[c] for v in tr)
                       for t in tr) >= 2 for c in (0,1)):
                a,b,c = inds
                D.add((1<<a) ^ (1<<b) ^ (1<<c))
        S = {0}
        counts = []
        for h in range(1, 4-xi):
            S = {v^w for v in S for w in D}
            d = min((B^v).bit_count() for v in S)
            assert d == 5-xi-h
            counts.append((len(S),d))
        print(i,j,xi,len(T),len(D),counts)

