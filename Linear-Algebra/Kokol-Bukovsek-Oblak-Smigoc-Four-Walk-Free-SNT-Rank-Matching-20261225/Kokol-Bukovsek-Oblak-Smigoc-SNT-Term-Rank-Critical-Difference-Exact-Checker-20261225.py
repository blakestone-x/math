from itertools import combinations

checked=good=entries=0
for n in range(1,6):
    E=[(i,j) for i in range(n) for j in range(i,n)]
    for mask in range(1<<len(E)):
        a=[[0]*n for _ in range(n)];bits=[0]*n
        for e,(i,j) in enumerate(E):
            if (mask>>e)&1:
                a[i][j]=a[j][i]=1+(e*17+mask)%97
                bits[i]|=1<<j;bits[j]|=1<<i
        mt=[-1]*n
        def dfs(i,seen):
            for j in range(n):
                if a[i][j] and not ((seen[0]>>j)&1):
                    seen[0]|=1<<j
                    if mt[j]<0 or dfs(mt[j],seen):
                        mt[j]=i;return 1
            return 0
        nu=sum(dfs(i,[0]) for i in range(n))
        best=-1
        for s in range(1<<n):
            neigh=0
            for i in range(n):
                if (s>>i)&1:neigh|=bits[i]
            d=s.bit_count()-neigh.bit_count()
            if d>best:best=d;U=s;N=neigh
        T=U&~N;NT=0
        for i in range(n):
            if (T>>i)&1:NT|=bits[i]
        assert T&NT==0 and T.bit_count()-NT.bit_count()==best==n-nu
        S=[i for i in range(n) if not (T>>i)&1]
        N=[i for i in range(n) if (NT>>i)&1]
        k=len(S)+len(N);assert k==nu
        if k:
            B=[[int(i==v) for v in S]+[a[i][v] if (T>>i)&1 else 0 for v in N] for i in range(n)]
            C=[[a[u][v] for v in S]+[int(u==v) for v in N] for u in S]+[[int(u==v) for v in S]+[0]*len(N) for u in N]
            BC=[[sum(B[i][h]*C[h][j] for h in range(k)) for j in range(k)] for i in range(n)]
            for i in range(n):
                for j in range(n):
                    assert sum(BC[i][h]*B[j][h] for h in range(k))==a[i][j]
                    entries+=1
        else:assert all(x==0 for row in a for x in row)
        checked+=1
        if all((bits[i]&bits[j]).bit_count()<=1 for i,j in combinations(range(n),2)):
            good+=1
print('all symmetric looped supports n<=5',checked,'no positive 2x2',good,'weighted entry checks',entries,'PASS')
