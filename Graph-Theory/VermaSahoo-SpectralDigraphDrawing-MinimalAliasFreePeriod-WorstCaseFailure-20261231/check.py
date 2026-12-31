from fractions import Fraction as F
def window(points,m,closed):
    p=sorted(points); n=len(p); p+= [x+m for x in p]
    best=0; j=0
    for i in range(n):
        j=max(i,j)
        while j<i+n and (p[j]-p[i]<=1 if closed else p[j]-p[i]<1):
            j+=1
        best=max(best,j-i)
    return best
for M in range(3,18,2):
    R=K=M-1; q=(M+1)//2
    for L in (2*R+2,4*R+2,12*R+2):
        B=L+K; n=K*B
        signs=[-1 if j%2==0 else 1 for j in range(n)]
        signs[:2*R]=[-1]*R+[1]*R
        levels=[0]
        for e in signs:levels.append(levels[-1]+e)
        assert levels[-1]==0 and max(levels)-min(levels)==R
        rev=set()
        for h in range(K):
            rev.add(h*B+L-1)
            for k in range(1,q):rev.add(h*B+L+2*k-1)
        assert len(rev)==K*q and all(signs[j]==1 and (j+1)%n not in rev for j in rev)
        c=[0]
        for j in range(n):c.append(c[-1]+(signs[j] if j in rev else 0))
        assert c[-1]==K*q
        for m,r in ((M,1),(M+1,0)):
            assert (-2*c[-1]-r)%m==0 and abs(r)*2<m
            points=[(2*c[j]+F(r*j,n))%m for j in range(n)]
            lo=window(points,m,False); hi=window(points,m,True)
            if m==M:
                assert L<=lo<=hi<=L+K*K
                for h in range(K):
                    assert all(points[h*B+l]==F(h)+F(h,K)+F(l,n) for l in range(L))
            else:
                assert lo>=K*L
                assert all(points[h*B+l]==0 for h in range(K) for l in range(L))
            # Check eigenvector ratio modulo phase period exactly:
            for j in range(n):
                gain=-2*signs[j] if j in rev else 0
                assert (gain+points[(j+1)%n]-points[j]-F(r,n))%m==0
            print('PASS',M,L,n,m,'open/closed counts',lo,hi)
print('PASS all 48 instances; exact rational coordinates and windows')
