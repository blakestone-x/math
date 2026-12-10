from verify_wu import bad,triangle
from itertools import combinations
def norm(n,complete,B):
    def go(i,b,e):
        if i==n:yield tuple((b>>(3*j))%8 for j in range(n));return
        final=complete and i==n-1
        for m in ([3] if i==0 else [3,6] if final else [0,1,2,3,4,6]):
            v=e+m.bit_count()-1
            if (final and v!=2) or not 0<=v<=2 or (i+1)%2 and v!=1:continue
            if not any(b&u==u for u in B[i][m]):yield from go(i+1,b+m*8**i,v)
    return go(0,0,0)
def endcheck():
    B=bad(4)[3];D={0:0};V=[D]
    for n in range(1,13):
        E={}
        for s,d in D.items():
            for m in range(8):
                if any(s&u==u for u in B[m]): continue
                t=s//8+64*m;E[t]=max(E.get(t,-99),d+m.bit_count())
        D=E;V.append(D)
        if n>=6 and n%2==0:
            zs={s//64 for s,v in D.items() if v==n+2}
            assert zs and zs<= {3,5,6}
    assert V[12]=={k:v+4 for k,v in V[8].items()}
def six():
    # Exhaustive genuine 18-point geometry sans symmetry/clique reductions.
    B=bad(6)
    def go(i,b):
        if i==6:
            if b.bit_count()==8:yield tuple((b>>(3*j))%8 for j in range(6))
            return
        if b.bit_count()+3*(6-i)<8:return
        for m in range(8):
            if not any(b&u==u for u in B[i][m]):yield from go(i+1,b+(m<<(3*i)))
    return sorted(go(0,0))
def main():
    endcheck();B=bad(19)
    X=six()
    assert X==[(3,4,4,4,4,3),(5,5,0,0,5,5),(6,1,1,1,1,6)]
    print('All width-6 maximizers by full enumeration:',X)
    for n in range(8,20,2):
        assert list(norm(n,True,B))==[(3,)+(4,)*(n-2)+(3,)]
    print('Widths 8,10,12,14,16,18: only canonical after normalizing first endpoint.')
    X=list(norm(19,False,B));L=min(next((i for i in range(1,19) if w[i]!=4),19) for w in X)
    assert len(X)==2 and L==17
    print('Normalized width-19 prefix possibilities:',X,'; minimum departure 17.')
if __name__=='__main__':main()
