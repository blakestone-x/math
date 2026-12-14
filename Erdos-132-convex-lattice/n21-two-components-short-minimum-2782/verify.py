from fractions import Fraction as Q
from math import isqrt

def cap(n):
    if not n: return 0
    a = isqrt(12*n-3)
    return 3*n-a-(a*a<12*n-3)

def partitions(n,lim):
    if not n: yield ()
    for j in range(min(n,lim),0,-1):
        for tail in partitions(n-j,j):
            yield (j,)+tail

def coslo(x): return 1-x*x/2+x**4/24-x**6/720

angles = [
    (0,Q(7,6),Q(54,100),Q(0),Q(377,1000)),
    (1,Q(9,8),Q(47,100),Q(69,100),Q(1,3)),
    (2,Q(12,11),Q(0),Q(592,1000),Q(288,1000)),
]
for r,d,psi,gamma,s in angles:
    assert coslo(psi)>1/d
    assert coslo(gamma)>(3-d*d)/(2*d)
    assert s*s<=1-1/d
    assert 2*((2-r)*psi+r*gamma)+Q(282,100)*s>Q(22,7)
assert Q(282,100)**2<8 and 4*Q(47,100)+4*Q(1,3)>Q(22,7)
assert 4*Q(7,6)-3<Q(1732,1000)
assert 9*Q(1,8)>1 and 8*Q(1,8)==1 and 11*Q(1,11)==1
assert Q(9,8)+(2+Q(1733,1000))*Q(1,8)<Q(1732,1000)
assert Q(1732,1000)**2<3<Q(1733,1000)**2

d=Q(28,25)
assert coslo(Q(46,100))>1/d
assert Q(327,1000)**2<1-1/d
assert 4*(Q(46,100)+Q(327,1000))>Q(22,7)
w=Q(11,80)
assert w*w+Q(1732,1000)*w>d*d-1
assert 14*(d-1)<2*(d-2*w)

d=Q(11,10)
assert coslo(Q(42,100))>1/d
assert Q(3,10)**2<1-1/d
assert Q(489,100)**2<24
assert 4*Q(42,100)+Q(489,100)*Q(3,10)>Q(22,7)
assert 1+Q(173,1300)+Q(1,169)>Q(16,15)**2 and Q(173,100)**2<3
assert coslo(Q(354,1000))>Q(15,16)
assert (Q(11,14)-Q(354,1000))**2<Q(3,16)
assert 2+4*Q(11,32)>Q(22,7) and Q(11,2)**2<31

out=[]
for r in range(3):
    for beta in (1,2):
        for stars in (0,1):
            if beta==1 and stars: continue
            A0=7 if beta==1 else 8
            A1=11 if beta==1 else 12
            for a in range(A0,15):
                for u in range(max(0,a-A1),a-A0+1):
                    for i in range(min(21-a,a-2*u-3-beta)+1):
                        if r==0 and beta==1 and a==7 and u==0: continue
                        I,B=21-a,21-a-i
                        if r and B<2: continue
                        active=u+stars
                        bmin=B
                        if r:
                            ell=9 if r==1 else 12
                            if B<2*ell: bmin=B-1
                            if B<=ell: bmin=B-2
                        top=-1
                        for K in range(cap(i)+1):
                            for T in range(min(i,K)+1):
                                if K>i*(i-1)//2-(i-T)*(i-T-1)//2: continue
                                C=3*i-T
                                top=max(top,active+min(cap(I),(3*B+C)//2+K,bmin+C+K))
                        if top>=22: out.append((r,beta,stars,a,u,i,top))
expected=[
 (0,1,0,8,0,4,23),(0,1,0,9,0,4,22),(0,1,0,9,0,5,24),
 (0,2,0,9,0,4,22),(0,2,1,9,0,4,23),(0,2,1,10,0,5,22),
 (1,1,0,8,0,4,22),(1,1,0,9,0,5,24),(1,2,1,9,0,4,22),(1,2,1,10,0,5,22),
 (2,1,0,8,0,4,22),(2,1,0,9,0,5,24),(2,2,1,9,0,4,22),(2,2,1,10,0,5,22),
]
assert out==expected
print("surviving rows (r,beta,stars,a,u,i,upper):")
for row in out: print(*row)
expected_parts={11:[],12:[(11,1)],13:[(12,1),(11,2),(10,3)]}
for I,E in ((11,21),(12,21),(13,22)):
    parts=[j for j in partitions(I,I-1) if sum(map(cap,j))>=E]
    assert parts==expected_parts[I]
    print("heavy components",I,E,parts)
print("rational angle, support normal and perimeter thresholds verified")
