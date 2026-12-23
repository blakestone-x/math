from fractions import Fraction
from math import floor, log, ceil
import json
from mpmath import iv
iv.dps=35
def val(x):
    if isinstance(x,Fraction):return iv.mpf(x.numerator)/x.denominator
    return iv.mpf(x)
def interval(a,b):
    return iv.mpf([val(a).a,val(b).b])
def lo(x):return x.a
def hi(x):return x.b
def sums(k,R,J=60):
    jmax=min(k-1,J)
    z=iv.mpf(1)
    for j in range(1,jmax+1):
        z+=iv.exp(R*iv.ln(iv.mpf(k-j)/k))
    if jmax==k-1:return z,z
    tail=iv.exp(-R*(jmax+1)/k)/(1-iv.exp(-R/k))
    return z,z+tail
def g(k,R):
    L,U=sums(k,R)
    return iv.exp(R*iv.ln(1-iv.mpf(1)/(2*k)))/U
def f1(k,R):
    L,U=sums(k,R)
    return k/(R+1)*iv.exp(-R*iv.ln(1+1/R)+(R+1)*iv.ln(1+iv.mpf(1)/(2*k)))/L
def f(k,y,R):
    L,U=sums(k,R)
    return (k-y)*iv.exp(R*iv.ln(iv.mpf(2*y+1)/(2*k)))/L

def qualify(a,b):
    R=interval(a,b)
    mid=float((a+b)/2)
    if b<=Fraction(11,5):
        z=max([lo(g(j,R)) for j in [2,3,4]])
        u=hi(f1(12,R))
        if not u<z:return None
        for k in range(2,12):
            for y in range(k-1):
                u=max(u,hi(f(k,y,R)))
                if not u<z:return None
        return {"kind":"low","K":12,"G_lower":str(z),"F_upper":str(u)}
    # k0 nondecreasing, choose a rigorous lower bound on k0(a)+1
    x=val(a)
    kk=iv.mpf('0.5')+1/(1-iv.exp(-iv.ln(2)/x))
    k=int(floor(float(lo(kk))))+1
    # floor through float must not overestimate lower bound:
    while val(k-1)>lo(kk):k-=1
    j=max(1,ceil(mid/log(3)))
    u,z=hi(f1(k,R)),lo(g(j,R))
    if u<z:return {"kind":"tail","K":k,"j":j,"G_lower":str(z),"F_upper":str(u)}
    return None
def verify(a,b):
    todo=[(a,b,0)]; accepted=0; maxd=0
    while todo:
        a,b,d=todo.pop()
        result=qualify(a,b)
        if result is not None:
            accepted+=1; maxd=max(d,maxd)
            record={"a":str(a),"b":str(b),"depth":d,**result}
            transcript.write(json.dumps(record,sort_keys=True)+"\n")
        else:
            if d>=30: raise RuntimeError(('failed',a,b))
            m=(a+b)/2;todo.append((m,b,d+1));todo.append((a,m,d+1))
    return accepted,maxd
if __name__=='__main__':
    transcript=open('accepted_intervals.jsonl','w')
    for k in range(3,20,2):
        assert (k+2)**21*(k-1)**20 <= k**21*(k+1)**20,k
    print('odd near-one integer checks PASS 3..19',flush=True)
    assert iv.ln(3)-iv.ln(2)*2**(iv.mpf(21)/20)/(1+2**(iv.mpf(21)/20))>iv.mpf('0.63')
    assert iv.ln(iv.mpf(23)/20)+iv.mpf(10)/21<iv.mpf('0.617')
    assert iv.ln(iv.mpf(5)/4)+iv.mpf(2)/5<iv.mpf('0.624')
    assert iv.exp(-iv.mpf('0.7'))>iv.mpf('0.496')
    assert iv.exp(-iv.mpf(1000)/1001)<iv.mpf('0.369')
    assert iv.exp(iv.mpf('0.347347'))<iv.mpf('1.416')
    assert iv.exp(-iv.mpf('1.0967'))<iv.mpf('0.334')
    assert iv.exp(-iv.mpf('0.550'))>iv.mpf('0.576')
    assert iv.ln(2)>iv.mpf('0.693') and iv.ln(2)<iv.mpf('0.694')
    assert iv.ln(3)>iv.mpf('1.098') and iv.ln(3)<iv.mpf('1.099')
    print('analytic scalar interval checks PASS',flush=True)
    print('low',verify(Fraction(21,20),Fraction(11,5)),flush=True)
    for a,b in [(Fraction(11,5),4),(4,8),(8,16),(16,32),(32,64),(64,128),(128,256),(256,512),(512,1000)]:
        print('interval',a,b,verify(Fraction(a),Fraction(b)),flush=True)
    # exact fixed-point upper bound integer k<=999
    B=1<<180
    def mulceil(a,b):return (a*b+B-1)//B
    def powceil(a,p):
        z=B
        while p:
            if p&1:z=mulceil(z,a)
            p//=2
            if p:a=mulceil(a,a)
        return z
    for k in range(2,1000):
        A=powceil(((2*k+1)*B+2*k-2)//(2*k-1),k)-B
        U=0
        for j in range(1,min(k,80)+1):
            U+=powceil(((k+1-j)*B+k)//(k+1),k)
        if k>80:U+=B>>80
        assert mulceil(A,U)<B,k
    print('integer H_k(k) PASS 2..999',flush=True)
    transcript.close()
