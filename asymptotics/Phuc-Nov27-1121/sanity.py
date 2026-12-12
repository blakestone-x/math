"""Cross-check OEIS prefixes and numerically test all first corrections.
Nothing in this file is needed for the analytic proof."""
from math import comb,prod

import mpmath as mp
from verify import G,targets,d,x,y,u,Poly,cancel
# Initial terms, index 0, adding the empty slot at index 0 of A200757.
prefix={
'198953':[1, 2, 9, 56, 400, 3095, 25240, 213633, 1859006, 16527544],
'198951':[1, 1, 1, 2, 6, 16, 39, 99, 271, 763],
'198888':[1, 1, 1, 2, 7, 22, 61, 172, 528, 1695],
'199874':[1, 1, 3, 10, 37, 147, 611, 2625, 11564, 51953],
'200074':[1, 1, 3, 9, 30, 108, 406, 1577, 6280, 25499],
'200075':[1, 1, 3, 11, 45, 198, 914, 4367, 21414, 107155],
'082489':[1, 121, 114121, 169417921, 308238414121, 629799991355641, 1387152264043496161, 3220175519103433952161, 7771784978946238318454761, 19326687177288750280293146161],
'101785':[1, 1, 1, 2, 5, 12, 30, 79, 213, 584],
'187925':[1, 1, 3, 10, 35, 121, 426, 1520, 5475, 19855],
'122446':[1, 1, 2, 7, 24, 88, 336, 1321, 5316, 21788],
'229049':[1, 721, 7489441, 137322405361, 3249278494922881, 88913838899388373921, 2672932604015450235911761, 85821373873727899097881489201, 2892941442791065880984595547275841, 101239016762863657789924022384195015281],
'212383':[1, 1, 1, 1, 2, 6, 16, 37, 83, 199],
'246455':[1, 3, 14, 75, 439, 2718, 17483, 115575, 779716, 5342937],
'216490':[1, 1, 2, 6, 21, 78, 302, 1210, 4979, 20913],
'218251':[1, 2, 5, 15, 48, 160, 550, 1937, 6954, 25355],
'200725':[1, 1, 4, 16, 76, 399, 2206, 12664, 74790, 451420],
'216617':[1, 1, 2, 5, 13, 37, 112, 351, 1130, 3716],
'243412':[1, 1, 2, 5, 13, 37, 112, 352, 1136, 3742],
'200028':[1, 1, 5, 23, 123, 714, 4371, 27789, 181703, 1214166],
'200755':[1, 1, 2, 7, 29, 129, 602, 2910, 14447, 73234],
'216359':[1, 2, 3, 13, 32, 147, 445, 2067, 7019, 32590],
'216447':[1, 1, 2, 6, 19, 64, 228, 841, 3181, 12277],
'200029':[1, 1, 4, 18, 89, 483, 2765, 16441, 100553, 628496],
'200030':[1, 1, 1, 3, 11, 42, 167, 685, 2879, 12338],
'023433':[1, 1, 1, 1, 1, 2, 4, 7, 12, 21],
'075514':[1, 3, 154, 7941, 429036, 24123105, 1399303662, 83176893681, 5041470373624, 310449199290489],
'101786':[1, 1, 1, 3, 9, 25, 77, 247, 801, 2657],
'200757':[0, 1, 3, 13, 68, 395, 2450, 15892, 106489, 731379, 5121392],
'218250':[1, 1, 3, 7, 18, 49, 135, 383, 1104, 3228],
}

def implicit(key,N):
    # Solve F(x,y)=0 recursively in powers, using y-b to avoid unknown terms.
    b=int(key!='200757')
    F=cancel(y-G[key]).as_numer_denom()[0]
    F=Poly(F.subs(y,y+b),x,y)
    m=F.degree(y)
    a=[[0]*(N+1) for _ in range(m+1)]
    a[0][0]=1
    delta=int(F.coeff_monomial(y))
    assert abs(delta)==1
    terms=[(i,j,int(c)) for (i,j),c in F.terms()]
    for n in range(1,N+1):
        for j in range(2,m+1):
            a[j][n]=sum(a[j-1][k]*a[1][n-k] for k in range(1,n))
        a[1][n]=-delta*sum(c*a[j][n-i] for i,j,c in terms if i<=n)
    a[1][0]=b
    return a[1]

def direct(key,n):
    if key in ('082489','229049'):
        r={'082489':5,'229049':6}[key]
        return sum(prod(comb(n+j*k,k) for j in range(r)) for k in range(n+1))
    if key=='075514':
        return 1 if not n else sum(comb(n,k)*comb(n+k,k+1)**2*comb(n+k,k) for k in range(n+1))
    if key=='187925':
        return 1 if not n else sum((-1)**k*comb(n,k)*comb(2*n-5*k-1,n-1) for k in range(n//5+1))
    assert key=='246455'
    # Literal defining sum; extract the remaining coefficient from (1-2x)^(-2l-1).
    s=0
    for l in range(n+1):
        c=[comb(l,j)**2 for j in range(l+1)]
        q=[comb(r+2*l,r)*2**r for r in range(n-l+1)]
        for i in range(min(l,n-l)+1):
            s+=c[i]*sum(c[j]*2**j*q[n-l-i-j] for j in range(min(l,n-l-i)+1))
    return s

mp.mp.dps=90
def mpv(e):
    return mp.mpf(str(e.evalf(mp.mp.dps)))
N=240
def check(key,correction):
    if key in G:
        row=implicit(key,N)
    else:
        row={i:direct(key,i) for i in list(range(len(prefix[key])))+[N//2,N]}
    assert [row[i] for i in range(len(prefix[key]))]==prefix[key]
    k,D,C=targets[key]
    ds=mp.findroot(lambda z:mp.polyval([int(c) for c in Poly(D,d).all_coeffs()],z),
                   (mp.mpf(k)/10000,mp.mpf(k+1)/10000))
    if C.has(d):r2=mpv((-C.subs(u,0)/C.diff(u)).subs(d,str(ds)))
    else:
        a=[int(c) for c in Poly(C,u).all_coeffs()]
        r2=mp.findroot(lambda z:mp.polyval(a,z),(mp.mpf(0),mp.mpf(4)),solver='bisect',maxsteps=350)
    power={'082489':4,'229049':5,'075514':3,'246455':2}.get(key,1)
    exponent=mp.mpf(3 if key in G else power)/2
    z=mpv(correction.subs(d,str(ds)))
    def scaled(n):return n*(row[n]*n**exponent/ds**n*mp.sqrt(mp.pi**power/r2)-1)
    est=2*scaled(N)-scaled(N//2)
    print('A'+key,'coefficient',mp.nstr(z,11),'extrapolated',mp.nstr(est,11),'abs error',mp.nstr(abs(z-est),5))
    assert abs(z-est)<mp.mpf('0.01')

if __name__=='__main__':
    from verify import implicit as cert, remaining, corrections
    for key in G:cert(key)
    remaining()
    for key,v in sorted(corrections.items()):check(key,v)
    print('PASS 29 prefixes and 29 finite extrapolation tests; not used as proof')
