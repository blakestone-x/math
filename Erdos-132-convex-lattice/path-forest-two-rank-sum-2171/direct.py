"""Standalone diagnostics. All finite checks here supplement analytic proof."""
from itertools import product
from math import acos,asin,cos,sin,sqrt,hypot
from cmath import exp
from collections import Counter
codes=Counter()
def stair(t,e):
    return ''.join('XY'[(u+e)%2] for u in range(t-1))+'Z'
spec=[(t,e) for t in range(1,6) for e in range(1 if t<2 else 2)]
for profile in product(spec,repeat=4):
    half=''.join(stair(*p) for p in profile)
    full=half+half.translate(str.maketrans('XY','YX'))
    twice=full*2
    M=sum(max(0,t-2) for t,e in profile)
    l=sum(t-1 for t,e in profile)
    count=0
    for a in range(len(full)):
        x=y=0
        for b in range(a,a+4):
            c=twice[b]
            x+=c!='Y'; y+=c!='X'
            if max(x,y)>2: break
            if twice[a]=='Y' or c=='X': continue
            word=twice[a:b+1]
            if word=='XZY': continue  # passed leaf cannot see site at 2-step
            assert word in ('Z','XY','XZ','ZY','XYZ','ZXY','ZZ','XYXY')
            if word=='XY': count+=1
            codes[word]+=1
    assert count==M
    r=sum(t==1 for t,e in profile)
    assert 2*r+4*(4-r)+3*M==8+2*l+M
print('oriented cyclic profiles',len(spec)**4,sorted(codes.items()))
stress=Counter()
for t in range(3,11):
    # 0 none; 1 own Q single tie; 2 own U single tie; 3 seam tie
    # with its Q slot witness lying on own half; 4 same on next half.
    for state in product(range(5),repeat=t-2):
        # When it is on next half and next tie uses U, that tie
        # must use a DIFFERENT single by the strict ray calculation.
        debits=[]
        for j,s in enumerate(state,1):
            if s==0: continue
            v=j if s==2 else j+1
            half=j+(s==4)
            label='ordinary'
            if s==2 and j>1 and state[j-2]==4: label='separate'
            debits.append((v,half,label))
        assert len(debits)==len(set(debits))
        stress['word']+=1
        stress['debit']+=len(debits)
print('directed payments',sorted(stress.items()))
trials=Counter()
def norm(t): return abs(t)**2
for p in (0.0001,.001,.007,.02,.05,.074,.11,.143,.1715):
    D=sqrt(1+p); sg=p/(D+1); w=p/(sqrt(.75+p)+sqrt(.75))
    for ix,iy in product(range(1,60),repeat=2):
        x,y=ix/60,iy/60
        a,b=2*asin(x/(2*D)),2*asin(y/(2*D))
        P=D*(1-exp(-1j*a));V=D*exp(1j*b)
        d=abs(P-V)
        if not max(x,y)<d<=1 or 1-d*d>p: continue
        t0=asin(x/2)-a/2; f0=asin(y/2)-b/2
        J=exp(1j*t0);K=D-exp(-1j*f0)
        assert 0<t0<b/2 and 0<f0<a/2
        assert abs(V-J)<y and abs(K-P)<x
        assert abs(K)<=w
        assert 1-norm(J-K)>=(p-sg*w*w)/D>p-2*w*w
        trials['frame']+=1
        for i in range(4):
            X=exp(1j*(t0+(b/2-t0)*i/4));X2=exp(1j*(t0+(b/2-t0)*(i+1)/4))
            for j in range(4):
                Z=D-exp(-1j*(f0+(a/2-f0)*j/4));Z2=D-exp(-1j*(f0+(a/2-f0)*(j+1)/4))
                assert abs(X-Z)>max(abs(X2-Z),abs(X-Z2))
                trials['monotone']+=1
        t=asin((1+x*x-d*d)/(2*x))-a/2
        assert t0<t<b-t0
        assert abs(exp(1j*t)-K)<abs(J-K)
        trials['pastbisector']+=int(t>b/2)
print('floating geometry checks',sorted(trials.items()))
