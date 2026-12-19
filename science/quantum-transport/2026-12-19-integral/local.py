"""Local Jacobian tests, adjusted moments and equilibrium output enclosures."""
from verify import *

def moments(z,t):
    a=b=0
    for x in range(L+M//(2*D),R,M//D):
        y=ff(x-z,t)
        assert y+ff(z-x,t)<=Q+2
        a+=y;b+=y*x
    assert t>=M and F(10*3,24*D*D)+F(200,Q)<F('0.000002')
    return F(a,D*Q),F(b,D*Q*M)

def center(alpha=0,reflect=0,shift=None):
    E=[(a,b) for a,_,b,_ in states(box())]
    if shift:
        E[1:3]=[(a+x,b+y) for (a,b),(x,y) in zip(E[1:3],shift)]
    W=[moments(z,t) for z,t in E]
    a=[F(z,M) for z,t in E]
    b=[F(t,M) for z,t in E]
    h=[z*z/2+c*t*t for z,t in zip(a,b)]
    U=[]
    for i,j,k,T in [(0,2,3,K*(2-b[2])),(1,3,2,K*(2*b[1]-1-b[2])),(2,0,1,K*(2*b[2]-2-b[1]))]:
        num=a[i]-(1-alpha)*a[j]-alpha*a[3]+(1-alpha)*(W[j][0]-W[k][0])
        heat=h[i]-(1-alpha)*h[j]-alpha*h[3]+(1-alpha)*(W[j][1]-W[k][1])+T
        U.extend([(1-reflect)*num,(1-reflect)*heat+reflect*T])
    assert (C-c)*8+F('.000004')<F('.000005')
    return [sum(F(p,M)*q for p,q in zip(row,U)) for row in Y]

def slopes(state):
    l,u,p,t=state
    assert 0<p<=t and u<L
    out=[0]*8
    for x in range(L,R,M//D):
        y=x+M//D
        a,b=occup(x,y,state)
        assert 0<=a<=b<=Q//2
        a=a*(Q-a)*M//(Q*t)
        b=ceil(b*(Q-b)*M,Q*p)
        h=a*(x-u)//t
        k=ceil(b*(y-l),p)
        for j,num in enumerate((a,b,x*a,y*b,h,k,x*h,y*k)):out[j]+=num
    return [F(q,Q*D*(M if j%4>=2 else 1)) for j,q in enumerate(out)]

def ideal_jacobian(r,alpha=0,reflect=0,shift=None):
    def absrange(low,high):
        assert low<=high
        return max(abs(low),abs(high))
    s=box(r)
    if shift:
        s=[(a+x,b+x,c+y,d+y) for (a,b,c,d),(x,y) in zip(s,shift)]
    d=[slopes(a) for a in s]
    rad=[]
    for j,row in enumerate(Y):
        p,h,a,b,u,w=[F(x,M) for x in row]
        result=0
        for i,(z0,z1,t0,t1) in enumerate(s):
            # price of the variable's complete moments, its compact moments and heat links.
            A,B,U,V0,T=[(a,b,-u,-w,K*(2*b-w)),(u-p,w-h,p-a,h-b,K*(2*w-b-h))][i]
            if i==1:
                A+=alpha*p;B+=alpha*h
            U*=(1-alpha)*(1-reflect);V0*=(1-alpha)*(1-reflect)
            A*=1-reflect;B*=1-reflect
            for k in (0,1):
                m,n,j0,j1=d[i][4*k:4*k+4]
                q0,q1=(F(z0,M),F(z1,M)) if k==0 else (2*c*F(t0,M),2*C*F(t1,M))
                t=(A if k==0 else T)-int(j==2*i+k)
                low=t+min(B*q0,B*q1)+min(U*m,U*n)+min(V0*j0,V0*j1)
                high=t+max(B*q0,B*q1)+max(U*m,U*n)+max(V0*j0,V0*j1)
                result+=absrange(low,high)
        rad.append(result)
    return rad

def upper_slope(s,a,b):
    l,u,p,t=s
    assert max(-l,u)<=4*M and M<=p<=t<=21*M//10
    d=max(0,l-b,a-u)
    e=max(b-l,u-a)
    f=min(Q//2,ff(d,t))
    return ceil(f*(Q-f)*M*(p+e),Q*p*p)

tail=F(1,10**6)
# At |x|>=64, g' bounded by (5+|x|)exp(-(|x|-4)/2.1) for both probe states.
assert all(abs(row[j])<=(4 if j%2==0 else 1)*M for row in Y for j in range(6))
assert 36*(69*68+3*(69+68)+18)*F(expo(600,21)[1],S)<tail

def perturb_jacobian(r):
    s=box(r)
    sup=[[0]*3 for _ in Y]
    for a,b,k,w in CELLS:
        ga,gb=[upper_slope(st,a,b) for st in s]
        z=max(ga,gb)
        h,j=(1,0) if k else (0,1)
        for row,vals in zip(Y,sup):
            g=pmax(row,h,a,b)*(ga+gb)+pmax(row,2,a,b)*(ga+gb if k else z)
            f=pmax(row,j,a,b)*z
            for i,(B,W) in enumerate(w):
                assert min(B,W)>0
                vals[i]=max(vals[i],ceil(g*Q,M*M*B),ceil(f*Q,M*M*W))
    return [min(score_bound(t,i) for i,t in enumerate(row))+tail for row in sup]

def run(r,factor=1):
    nominal=ideal_jacobian(r)
    uncertainty=perturb_jacobian(r)
    total=[x+factor*(y-tail)+tail for x,y in zip(nominal,uncertainty)]
    print('r',r/M,'row norms',[float(x) for x in total])
    return total

def compare():
    # Standard step-engine benchmark. Enclose its maximum and heat with rational series.
    from pathlib import Path
    import os,sys
    root=Path(os.getenv("TRANSPORT_ROOT",Path(__file__).resolve().parents[1]))
    sys.path.insert(0,str(root/"2026-12-19-matched-heat"))
    from heat_intervals import benchmark
    P,Qstar=benchmark()
    assert F(".31634670")<P.lo<P.hi<F(".31634672") and Qstar.lo>F("1.52092505")
    return P.hi,Qstar.lo

def proof():
    D0=run(12000)
    assert max(D0[:4])<F('.952')
    U=center()
    P,Qstar=compare()
    print('Nominal adjusted rows',[float(x) for x in U])
    for m,r in [(2300,1400),(1500,900),(1000,600),(500,300)]:
        f=F(m,2300)
        W=[run(r0,f) for r0 in (r//2,r)]
        assert max(W[-1][:4])<F('.18')
        D1=[(a+b)/2 for a,b in zip(*W)]
        O=enclosure(r,D1,U,f)
        gain=100*((F('.999')*O[4][0]-F('.0001'))/P-1)
        print('ppm',m,'gain above',float(gain),'percent')
        assert gain>F({2300:111,1500:392,1000:553,500:704}[m],100)
        assert O[5][0]>0 and O[5][1]+F('.0004')<Qstar
        assert O[4][0]*100000>{2300:32028,1500:32918,1000:33428,500:33905}[m]
        assert O[5][1]*100000<{2300:151104,1500:149288,1000:148255,500:147292}[m]
        if m==2300:
            assert F('.32028')<O[4][0]<O[4][1]<F('.36679')
            assert F('1.41681')<O[5][0]<O[5][1]<F('1.51104')

def enclosure(r,D1,U,f):
    O=[]
    for i,(a,b,t,row) in enumerate(zip(U,D1,GOAL,Y)):
        error=sum(map(abs,row))*F('.000005')/M+F(t,M)*EPS[2]*f*F(MASS[2],Q*N)+tail+b*F(r,M)
        lo=a-error;hi=a+error
        O.append((lo,hi))
        print(i,float(lo),float(hi))
        if i<4:assert max(abs(lo),abs(hi))<F(r,M)
    return O
if __name__=='__main__': proof()
