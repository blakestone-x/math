from math import comb as C

def check():
    counts = {0:0, 2:0, 4:0}
    hist=[0]*5
    other={0:0,6:0}
    for n in range(60,12001,2):
        b=n%6
        counts[b]+=1
        if b==0:
            k=n//6
            s=1 if k%2 else 3
            num=n*C(n,2)+3*s*n
            assert num%12==0
            lam=num//12
            t=(C(n,4)-lam)%5
            hist[t]+=1
            e=n*s//2+2*t
            assert (C(n,2)-9*e)%3==0
            assert C(n,2)%3==0
            T=C(n,2)//3+e
            assert (C(n,3)+2*T)%4==0
            for d in (s,s+4):
                assert (n-1-5*d)%2==0
                assert (n-1+3*d)%2==0
                assert (C(n-1,2)+n-1+3*d)%3==0
                assert (n*(n-1)//6+d-C(n-1,3))%4==0
            for p in (1,4):
                assert (n-2+2*p)%2==0
                assert ((n-2+2*p)//2-C(n-2,2))%3==0
            assert (n*C(n,2)//2+3*e)%6==0
            leave=(n*C(n,2)//2+3*e)//6
            assert leave==lam+t
            assert (C(n,4)-leave)%5==0
            assert (C(n,4)-leave)//5==(C(n,4)-lam)//5
        else:
            assert C(n,3)%4==0
            lam=C(n,3)//4
            tau=6 if n%5==3 else 0
            other[tau]+=1
            assert (C(n,4)-lam)%5==tau%5
            assert C(n-1,2)%3==0
            d0=C(n-1,2)//3
            assert (d0-C(n-1,3))%4==0
            assert (n-2)%2==0
            assert ((n-2)//2-C(n-2,2))%3==0
            mult=4*tau
            assert mult%2==mult%3==mult%4==0
            assert (C(n,3)+mult)%4==0
            assert ((n-2+mult)//2-C(n-2,2))%3==0
            assert (d0+mult//3-C(n-1,3))%4==0
            assert (C(n,4)-lam-tau)%5==0
    print('PASS',sum(counts.values()),'even orders; residues',counts)
    print('n=0 mod6 correction histogram:',hist)
    print('n=2,4 mod6 correction counts:',other)

if __name__=='__main__':
    check()
