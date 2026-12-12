"""Independent positive-side certificate for A356211. Run with Python 3 (no -O).
Prior solution: https://github.com/lefttosolve2/open-math-agents/pull/64177
"""
from fractions import Fraction
from math import prod
E={3,7,13,15,27,29,31,53,57,59,61,63,107,123,127}
S={233:[3,3,3,5,13,147,4543],241:[3,3,3,3,31,3087,302575],249:[3,3,3,3,11,115,16807],1009:[3,3,3,3,9,65,8685,38105437,519053210095]}
W=[[3,7,0,0],[0,3,0,1],[0,3,0,0],[0,7,0,1],[0,5,0,0],[0,5,0,2],[0,7,0,2],[0,15,0,0],[7,5,1,5],[0,19,0,4],[0,15,0,1],[15,7,2,0],[0,19,0,1],[7,45,0,0],[0,59,0,3],[3,19,2,4],[0,25,0,3],[5,7,2,0],[0,15,0,2],[3,5,0,1],[15,3,7,5],[5,7,5,0],[3,5,4,1],[15,3,10,5],[0,87,0,2],[5,3,17,2],[5,7,11,0],[3,5,14,1],[3,5,12,1],[5,7,9,0],[3,19,11,4],[17,5,1,2],[7,19,7,7],[0,15,0,3],[0,13,0,2],[15,3,13,5],[15,3,1,5],[3,5,2,1],[3,5,8,3],[17,5,16,2],[5,3,2,2],[5,3,20,2],[3,5,15,3],[3,5,1,3],[5,3,8,2],[3,5,9,3],[5,15,3,6],[7,7,2,4],[5,3,14,2],[3,5,17,3],[3,27,1,6],[0,9,0,0],[3,225,9,7],[17,27,10,8],[0,61,0,4],[0,39,0,0],[3,165,9,1],[15,3,8,5],[15,3,11,5],[7,7,7,4],[3,827,6,5],[3,75,0,7],[7,17,18,4],[0,27,0,3],[19,5,2,2],[3,61,6,0],[7,377,15,2],[5,31,22,4],[17,357,3,7],[7,7,6,4],[0,23,0,2],[5,409,0,5],[3,75,10,7],[17,97,8,9],[3,71,2,7],[3,799,5,8],[0,169,0,0],[3,15,2,2],[0,81,0,0],[0,117,0,6],[3,13,3,2],[3,19,1,4],[0,43,0,0],[0,99,0,1],[3,3,0,2],[0,55,0,4],[3,151,2,7],[0,127,0,3],[0,179,0,0],[3,3,7,3],[0,35,0,0],[17,97,0,9],[91,27,18,11],[3,15,0,5]]
def anchor(t):
    assert t==0 or (t>1 and t%2==1)
    return (1,1) if t==0 else (2*t+1,t)
def reverse(x,w):
    a,b,h,k=w
    P,Q=anchor(a);R,S=anchor(b)
    v,tail=divmod(x*Q*S,1<<k)
    if v%R or not v%2: return
    u,mid=divmod(v//R,1<<h)
    if u%P or not u%2: return
    m=u//P
    for n,sz,word in [(u,h,mid),(v,k,tail)]:
        if sz and (not word%2 or (n==1 and (word>>(sz-1)))): return
    return m,mid,tail
def append(n,size,word):
    # n is the current numerator; denominators do not change in a lift.
    poles=[]; d=0
    for i in range(size-1,-1,-1):
        d+=1
        if (word>>i)&1:
            t=((1<<d)-1)*n
            for _ in range(d):
                assert t>1
                poles.append(t); t=2*t+1
            n=(1<<d)*n+1; d=0
    assert d==0
    return n,poles
def forward(x,w,m,mid,tail):
    a,b,h,k=w
    P,Q=anchor(a);R,S=anchor(b)
    n,l=append(m*P,h,mid); n,r=append(n*R,k,tail)
    tt=([a] if a else [])+l+([b] if b else [])+r
    assert n==x*Q*S and all(t>1 for t in tt)
    assert m*prod(Fraction(2*t+1,t) for t in tt)==x
def main():
    for x,ts in S.items():
        assert min(ts)>1 and prod(Fraction(2*t+1,t) for t in ts)==x
    counts=[0,0,0,0]
    for e in sorted(E):
        for j in range(1,240):
            x=(e<<j)+1
            if x in E: counts[0]+=1;continue
            if x in S: counts[1]+=1;continue
            for w in W:
                a,b,h,k=w
                if j>=120 and ((2**120-1)%((2*a+1)*(2*b+1)) or h+k+1>j):continue
                match=reverse(x,w)
                if match is None: continue
                m,mid,tail=match
                if not(0<m<x) or m in E or (j>=120 and m<=max(E)):continue
                forward(x,w,m,mid,tail)
                if j>=120:
                    Y=(e<<(j+120))+1; N,M,T=reverse(Y,w)
                    assert N>m and N<Y and (M,T)==(mid,tail)
                counts[2+(j>=120)]+=1;break
            else:raise AssertionError((e,j,x))
    assert counts==[14,4,1767,1800]
    print('templates:',len(W),'listed spines:',counts[0], 'explicit products:',counts[1], 'finite descents:',counts[2], 'periodic rays:',counts[3])
if __name__=='__main__':main()
