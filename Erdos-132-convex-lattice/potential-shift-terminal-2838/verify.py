#!/usr/bin/env python3
"""Exact arithmetic companion. Run python3 -IB verify.py, without -O."""
from fractions import Fraction as F
from math import comb

if not __debug__:
    raise RuntimeError("Run without -O")
N = 500_000
ONE = F(1)
base = F('.6087')
nu = F('.044')
p2 = F(48,N)
# c lower, theta-pre upper (both in thousandths), minimum H/n
# (ten-thousandths), number of shells, v upper (hundredths).
rows = [
    (0, 500, 378, 10, 25),
    (470, 500, 320, 10, 25),
    (500, 500, 275, 10, 25),
    (520, 500, 250, 10, 25),
    (540, 500, 230, 10, 25),
    (550, 500, 220, 10, 25),
    (560, 500, 211, 13, 30),
    (565, 500, 207, 13, 30),
    (570, 150, 185, 13, 30),
    (570, 500, 203, 13, 30),
    (575, 100, 179, 13, 30),
    (575, 500, 199, 13, 30),
]


def poly(param,s,h,C,mix,refill,v,y,pre):
    wt,t,u,r,mode,angle = param
    assert all(type(j) is int for j in param)
    assert wt>=10 and t>=u>=r>=(4 if mix else 2)
    assert mode in (0,1) and angle in (0,1) and angle<=mix
    assert s>=1 and v>=h>=0 and v>0 and y>=0
    assert (mix,refill) in [(1,1),(0,0),(0,1),(0,2)]
    w=F(wt,10)
    m=v+(w-1)*h
    q=v+(w*w-1)*h
    z=C-v+((s-int(refill==2))*y if refill else 0)
    assert z>0
    if mode:
        assert s>=2 and v<=s*h
        X=h
    else:
        assert w==1
        X=v/s
    if s==1:
        assert t==u==r
    if refill:
        assert v>=s*y and v-h>=(s-1)*y
    th=F(mix,2) if not angle else pre*(C+F(1,100000))/z
    assert 0<=th<=1 and (not angle or pre in (F('.15'),F('.10')))

    def D(j):
        return F((j-1)*(j-2),6)+2*th*(1-F(1,j))-th**2/2

    def P(j):
        return F((2*j-3)*(2*j-2)*(2*j-1),6*j)

    R=4*(w*w*D(t)+2*w*(s-1)*D(u)+(s-1)**2*D(r))/N
    if refill==1 and not mix:
        assert mode==0 and v>=F('.32') and v*v-R>6*v*y
    J=(w*X)**2/t+2*w*X*(v-X)/u+(v-X)**2/r
    E=6*w+21*m if mix else w*(18*s+8)
    e=324 if mix else 40
    Q=y*q*(1-F(2,t))
    W=F(0)
    if refill:
        Q-=2*(F(1,r)-F(1,t))*(s-1)*y*y
        W=y*y*(v-X)*(2*w*(1-F(2,u))+(s-2)*(1-F(2,r)))
    G=8*th*y*(s-1)*(2*w*P(u)+(s-2)*P(r))/N
    assert Q>=0 and W>=0 and G>=0 and J>0
    return ((m*m-R)*z-2*m*E/N-Q-(2 if mix else 4)*J-G)*z-e*m*m/N-W


def bern(b):
    p0,p1,p2,p3,p4 = b
    u = 256*p1-81*p0-p4
    v = 256*p3-p0-81*p4
    r = 16*p2-p0-p4
    s,d = (u+v-18*r)/48,(u-v)/96
    coeffs = (p0,(s+d)/2,(r-4*s)/6,(s-d)/2,p4)
    for j in range(5):
        assert sum(a*comb(4,i)*j**i*(4-j)**(4-i) for i,a in enumerate(coeffs)) == 256*b[j]
    return coeffs


def parts():
    for cc,pp,hh,s,uu in rows:
        h,pre,stop=F(hh,10000),F(pp,1000),F(uu,100)
        mix,refill,C=((1,1,F(cc,1000)-F(1,100000)) if cc
                      else (0,2,F('.678')))
        yield mix,refill,s,h,C,h,min(stop,s*h),ONE/(s-1),-h/(s-1),pre
        if s*h<stop:
            yield mix,refill,s,h,C,s*h,stop,ONE/s,F(0),pre
        assert 7*stop/s>=(F('.16') if cc else F('.175'))
    half=F(1,2)
    yield 0,2,7,F(0),F('.678'),F('.175'),F('.34'),ONE/7,F(0),half
    yield 1,1,7,F(0),F('.46999'),F('.16'),F('.34'),ONE/7,F(0),half
    yield 1,1,5,F(0),F('.46999'),F('.24'),F('.37'),ONE/5,F(0),half
    yield 0,2,5,F(0),F('.678'),F('.24'),F('.37'),ONE/5,F(0),half
    for s in range(1,5):
        low=F('.37')-(5-s)*nu
        high=F('.52') if s<3 else F('.513')
        split=F('.32')
        if low<split:
            yield 0,0,s,F(0),base,low,split,F(0),nu,half
        yield 0,1,s,F(0),base,max(low,split),high,F(0),nu,half


# Preorder: 0 splits v, 1 splits the multiplier of the y cap.
# Each leaf is [10w,t,u,r,mode,angle].
trees=[
    [0,1,[400,16,9,5,1,0],0,[400,15,7,3,1,0],[100,15,10,6,1,0],1,[70,16,13,10,1,0],0,1,[70,15,12,9,1,0],[60,15,12,8,1,0],[38,15,13,11,1,0]],
    [0,1,[400,13,8,5,1,0],0,[400,12,6,4,1,0],1,[60,12,8,6,1,0],[35,11,8,5,1,0],1,0,[48,13,10,8,1,0],[50,13,12,10,1,0],0,[35,11,9,7,1,0],[30,10,10,9,1,0]],
    [0,1,[180,11,7,5,1,0],0,[400,11,6,4,1,0],[48,10,8,5,1,0],1,[60,11,10,9,1,0],0,[32,9,9,7,1,0],[35,10,10,9,1,0]],
    [0,1,[120,10,7,4,1,0],0,[400,10,5,4,1,0],[50,9,7,5,1,0],1,[70,11,10,9,1,0],[32,9,9,8,1,0]],
    [0,1,[150,10,6,4,1,0],0,[400,9,5,4,1,0],[55,9,7,5,1,0],1,[90,10,9,9,1,0],0,[35,8,8,7,1,0],[38,9,9,8,1,0]],
    [[10,10,10,10,0,0]],
    [0,1,[200,9,6,4,1,0],0,[400,9,5,4,1,0],1,[70,9,7,5,1,0],0,1,[70,9,6,4,1,0],0,[100,8,6,4,1,0],[55,8,6,5,1,0],[48,8,7,5,1,0],1,[90,9,9,8,1,0],[35,8,8,7,1,0]],
    [[10,10,10,10,0,0]],
    [0,1,[150,9,6,4,1,0],0,[400,9,5,4,1,0],1,[90,8,7,5,1,0],[80,8,6,5,1,0],1,[100,9,9,8,1,0],[45,8,8,7,1,0]],
    [0,[10,9,9,9,0,0],[10,10,10,10,0,0]],
    [0,1,[180,9,6,4,1,0],0,[400,9,5,4,1,0],[80,8,6,5,1,0],1,[100,9,9,8,1,0],[45,8,8,7,1,0]],
    [0,[10,9,9,9,0,0],[10,10,10,10,0,0]],
    [0,1,[180,8,6,4,1,1],0,[400,8,4,4,1,1],1,[90,8,6,5,1,1],[70,7,6,4,1,1],1,[120,8,8,7,1,1],0,[48,7,7,6,1,1],[70,8,8,8,1,1]],
    [[10,9,9,9,0,1]],
    [0,1,[200,9,6,4,1,0],[70,8,6,4,1,0],1,[120,9,9,8,1,0],[45,8,8,7,1,0]],
    [[10,9,9,9,0,0]],
    [0,1,[120,8,5,4,1,1],0,[400,8,4,4,1,1],[80,7,6,4,1,1],1,[120,8,8,7,1,1],[48,7,7,7,1,1]],
    [[10,9,9,9,0,1]],
    [0,[70,8,6,4,1,0],1,[100,9,8,8,1,0],0,[50,7,7,6,1,0],[70,8,8,8,1,0]],
    [[10,9,9,9,0,0]],
    [0,1,[10,15,15,15,0,0],0,[10,13,13,13,0,0],[10,15,15,14,0,0],[10,18,18,18,0,0]],
    [0,1,[10,13,13,13,0,0],0,1,[10,10,10,10,0,0],[10,10,10,9,0,0],[10,11,11,11,0,0],1,0,[10,16,16,16,0,0],1,0,[10,19,19,19,0,0],1,[10,21,21,21,0,0],[10,19,19,19,0,0],[10,16,16,16,0,0],[10,13,13,13,0,0]],
    [0,[10,16,16,16,0,0],1,0,[10,21,21,21,0,0],1,[10,26,26,26,0,0],[10,21,21,21,0,0],0,[10,16,16,16,0,0],1,[10,18,18,18,0,0],[10,16,16,16,0,0]],
    [[10,23,23,23,0,0]],
    [[10,64,64,64,0,0]],
    [[10,108,108,108,0,0]],
    [[10,45,45,45,0,0]],
    [0,[10,57,57,57,0,0],[10,77,77,77,0,0]],
    [[10,37,37,37,0,0]],
    [0,1,[10,44,44,44,0,0],0,[10,38,38,38,0,0],[10,44,44,44,0,0],[10,56,56,56,0,0]],
    [0,1,[10,36,36,36,0,0],0,[10,31,31,31,0,0],[10,35,35,35,0,0],1,0,[10,45,45,45,0,0],1,0,[10,52,52,52,0,0],[10,57,57,57,0,0],[10,50,50,50,0,0],[10,42,42,42,0,0]],
]

def verify_prefix():
    rho=F('.0434')
    assert (rho-F(2,N))**3>F(81,2*N)
    assert F(2,3)-4*rho/3-F(30,N)>base
    assert ONE-F('.47')/2-2*rho-F(30,N)>F('.678')
    assert F(5,N)==F('.00001')
    assert F('.34')*5/7>F('.24') and F('.37')>5*nu
    margins=[]
    assert len(trees)==len(list(parts()))
    for part,tree in zip(parts(),trees):
        mix,refill,s,h,C,L,H,M,I,pre=part
        it=iter(tree)
        def check(a,b,c,d):
            assert 0<a<b and 0<=c<=d<=1
            row=next(it)
            if row==0:
                check(a,(a+b)/2,c,d)
                check((a+b)/2,b,c,d)
                return
            if row==1:
                assert c<d
                check(a,b,c,(c+d)/2)
                check(a,b,(c+d)/2,d)
                return
            # Tensor degree <=(4,3), with y=q(Mv+I).
            raw=[]
            for q in (c,(2*c+d)/3,(c+2*d)/3,d):
                raw.append(bern([poly(row,s,h,C,mix,refill,v,q*(M*v+I),pre)
                                 for v in (a+(b-a)*i/4 for i in range(5))]))
            coeffs=[]
            for e,f,g,h3 in zip(*raw):
                A=(27*f-8*e-h3)/6
                B=(27*g-e-8*h3)/6
                left=(2*A-B)/3
                right=(2*B-A)/3
                assert 8*e+12*left+6*right+h3==27*f
                assert e+6*left+12*right+8*h3==27*g
                coeffs.extend((e,left,right,h3))
            # Extra consistency check away from the interpolation nodes:
            # local v at 1/3, normalized y-cap multiplier at 1/4.
            vv=(2*a+b)/3
            yy=(3*c+d)*(M*vv+I)/4
            exact=poly(row,s,h,C,mix,refill,vv,yy,pre)
            assert len(coeffs)==20
            assert sum(coeffs[4*i+j]*comb(4,i)*2**(4-i)*comb(3,j)*3**(3-j)
                       for i in range(5) for j in range(4))==exact*3**4*4**3
            assert min(coeffs)>F(1,10**6)
            margins.append(min(coeffs))
        check(L,H,F(0) if refill else ONE,ONE)
        assert next(it,None) is None
    print("prefix and tail domains:",len(trees),"leaves:",len(margins))
    print("degree (4,3) coefficients:",20*len(margins),"extra checks:",len(margins))
    print("minimum coefficient floor at 1e-13:",int(min(margins)*10**13))

verify_prefix()

def verify_five():
    margins=[]
    for left,right,ell,alpha,T in [(base,F('.75'),F('.61'),ONE,24),
                                   (F('.75'),ONE,F('.67'),F('.85'),21)]:
        for xi in (left,right):
            for mass in (F('.37'),ONE):
                for r in range(1,6):
                    x=[nu+(mass-5*nu)/r]*r+[nu]*(5-r)
                    assert sum(x)==mass
                    loss=3*alpha*(xi-base)+(1-alpha)*(x[0]+x[1])
                    b=xi-F(26,N)/nu-loss/5
                    upper=F(40,N)+4*xi/T
                    inv=sum(1/a for a in x)/5
                    upper+=4*xi*xi/N*F((T-1)*(T-2),6)*inv**2
                    swap=F(2,25)*sum(j*a for j,a in enumerate(x))
                    upper+=(1-F(2,T))*(xi/5+swap)
                    margins.append(2*ell*b-ell**2-upper)
    assert len(margins)==40 and min(margins)>F('.003')
    print("five-shell tests:",len(margins),
          "minimum margin floor at 1e-9:",int(min(margins)*10**9))


verify_five()

# Each pair of indices splits an edge at its midpoint; each leaf lists
# 1000 times each coefficient b, then 100 times each Young parameter.
simplex={
    2: [
        [1,0],
        [1275,855,1030,178,289,470],
        [1,0],
        [1291,1011,1201,205,254,315],
        [1291,1168,1263,230,246,264],
    ],
    3: [
        [2,0],
        [1075,751,629,840,568,541,214,290,364,392,492,618],
        [2,0],
        [1052,840,707,931,708,749,248,290,343,339,401,474],
        [2,1],
        [1028,943,710,989,710,754,271,285,359,300,377,474],
        [1016,921,833,969,858,904,290,307,328,325,348,372],
    ],
    4: [
        [3,0],
        [2,0],
        [1,0],
        [1011,617,566,523,566,439,353,408,302,250,223,334,365,394,499,546,589,597,644,695],
        [992,715,560,513,761,489,420,411,303,249,247,309,384,414,386,480,518,597,644,695],
        [3,1],
        [1,0],
        [2,0],
        [980,727,624,486,773,594,396,588,326,169,260,315,358,440,383,434,534,493,606,744],
        [3,2],
        [941,786,697,456,830,705,406,725,362,125,291,322,349,474,357,386,525,418,568,772],
        [962,766,629,489,817,610,428,606,350,209,274,314,364,444,360,417,508,484,590,719],
        [2,1],
        [955,839,556,475,883,534,443,434,271,173,276,297,403,453,319,433,487,587,661,744],
        [3,2],
        [929,831,677,450,866,677,421,695,350,125,298,317,361,480,336,383,509,436,580,772],
        [952,806,608,484,853,589,443,563,335,210,280,308,378,449,338,415,493,509,605,719],
        [3,2],
        [2,0],
        [973,709,656,504,745,647,414,656,383,246,266,327,347,430,401,426,528,453,561,695],
        [941,757,698,491,800,710,435,725,408,248,290,329,348,449,373,394,509,416,538,695],
        [981,680,627,544,699,594,454,594,426,372,259,331,355,400,425,455,512,487,548,618],
        [3,1],
        [1,0],
        [2,0],
        [957,730,615,572,771,587,525,576,488,473,278,328,372,394,386,439,465,499,528,559],
        [2,1],
        [937,782,632,540,825,619,505,616,450,402,291,322,373,419,357,413,463,478,536,602],
        [909,804,704,511,836,711,486,731,454,348,312,332,359,445,354,383,474,414,513,635],
        [2,1],
        [931,867,560,508,893,549,494,462,359,317,292,303,407,437,315,423,454,568,610,654],
        [2,0],
        [928,830,614,517,865,604,495,585,410,347,297,314,384,434,333,407,460,496,561,635],
        [898,861,688,485,875,689,476,709,418,284,318,324,368,463,331,376,472,427,536,674],
        [3,0],
        [2,0],
        [946,706,647,604,736,635,569,640,560,555,287,342,365,384,408,435,458,464,488,513],
        [3,2],
        [900,792,723,530,822,735,506,753,487,405,318,339,358,437,362,382,467,402,492,602],
        [917,748,683,592,783,688,566,701,555,540,308,344,364,401,384,407,449,431,475,523],
        [2,0],
        [3,1],
        [892,780,674,626,809,675,617,687,611,612,324,347,378,396,371,405,424,441,462,484],
        [872,753,715,664,778,728,665,738,667,673,338,364,374,390,391,403,420,414,432,451],
        [3,2],
        [867,827,749,542,840,755,535,774,519,457,338,346,364,440,354,372,450,391,473,573],
        [3,1],
        [864,823,706,603,836,709,599,728,587,580,341,349,378,414,357,386,423,418,459,503],
        [840,796,754,644,809,762,643,773,642,647,357,366,375,408,375,385,418,395,429,466],
    ],
}


def verify_angles():
    c=F('.0661')
    aim=F('1.998')
    assert c**3>F(144,N) and F(2*N,N+2)>aim
    assert p2<F('.01')**2 and (1+F('.01')+F(1,N))/2<F('.52')
    for k in (2,3,4):
        mass=F('.52') if k==2 else F('.513')
        tags=[(i,j) for i in range(k) for j in range(i,k)]
        J=len(tags)
        vertices=[[nu+(mass-k*nu)/r]*r+[nu]*(k-r)
                  for r in range(1,k+1)]
        it=iter(simplex[k])
        bounds=[]
        def test(X):
            row=next(it)
            assert all(type(v) is int for v in row)
            if len(row)==2:
                i,j=row
                assert 0<=j<i<k
                mid=[(a+b)/2 for a,b in zip(X[i],X[j])]
                for h in i,j:
                    Y=X[:]
                    Y[h]=mid
                    test(Y)
                return
            assert len(row)==2*J
            B=[F(a,1000) for a in row[:J]]
            R=[F(a,100) for a in row[J:]]
            assert min(B)>=0 and sum(B)>0 and min(R)>0
            for x in X:
                assert sum(x)==mass and min(x)>=nu
                S=F(0)
                V=F(0)
                H=F(20,N)*(sum(B)**2-sum(b*b for b in B))
                for b,l,(i,j) in zip(B,R,tags):
                    S+=b*x[i]
                    V+=b*(2*l*x[i]+1/(l*l*x[j]))/3
                    H+=b*b*(2*x[i]-2*x[j]/3+2*p2/(3*x[j]))
                H+=c*(1-F(1,J))*V*V
                assert 0<H<aim*(2*S-1)
                bounds.append(H/(2*S-1))
        test(vertices)
        assert next(it,None) is None and len(bounds)%k==0
        maxmicro=max(bounds)*10**6
        print("angular k:",k,"leaves:",len(bounds)//k,
              "maximum bound ceiling at 1e-6:",
              -(-maxmicro.numerator//maxmicro.denominator))


verify_angles()
