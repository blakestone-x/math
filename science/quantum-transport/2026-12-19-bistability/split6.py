"""Two six-pole finite splitter designs. Keep rational.py and roots.py alongside."""
import rational as r
from rational import Q, C, S, iv, roots, mul, mat, solve, mid, pi

if not __debug__:
    raise RuntimeError('Enable assertions')

# log(10)=3 log(2)+log(5/4) with both pieces in the same certified disk.
near=r.log_near
def extended(y):
    if y.l==y.h==10*S and y.p==y.q==0:return near(C(2))*3+near(C(Q(5,4)))
    return near(y)
r.log_near=extended

external=[('140183.866','25848.962'),('35749.070','138360.772'),
          ('3486.780','24.056'),('1983.164','440.735')]
muH=Q('11.11')
muC=Q('.737')
leads=[(-Q('5.05'),Q(5,11)),(-Q('7.37'),Q(10))]

def wires(d):
    result=[(4,'12.243','12.243',0,0),(8,'1.910','1.910',0,0)]
    beta=(1+d)/2
    for j,(p,q) in enumerate(external):
        i=j//2
        x=Q(i)+(2*(j%2)-1)*Q('.04')
        p,q=Q(p),Q(q)
        t=(p+q)*beta/d
        result.append((x,t*(1-i),t*i,beta*p,beta*q))
    return result
def run(d,s):
    print('d',d,'s',s)
    terms=r.poles(wires(d),s)
    powers=[]
    for index,start in enumerate([('-5.6','.52','-2.94','.54'),('-5.6','.70','-3.08','.68'),('-5.6','.98','-3.37','.97')]):
        y=[C(Q(v)) for v in start]
        rad=Q(1,10**17)
        for _ in range(10):
            f,J,_,_=r.fields(terms,y,leads)
            A=solve(J,mat(4,lambda i,j:int(i==j)))
            corr=mul(A,f)
            if max(v.norm() for v, in corr)<rad/3:break
            y=[mid(t-v) for t,(v,) in zip(y,corr)]
        else:raise AssertionError('no convergence')
        box=[t.pad(rad,False) for t in y]
        _,H,I,U=r.fields(terms,box,leads)
        W=mul(A,H)
        assert max(sum((int(i==j)-x).norm() for j,x in enumerate(row)) for i,row in enumerate(W))<Q(1,2)
        G=mat(4,lambda i,j:0)
        for i in (0,2):
            a,b=box[i:i+2]
            mu=-a/b
            assert b.l>S*leads[0][1] and b.h<S*leads[1][1]
            assert mu.l>S*muC and mu.h<S*muH
            G[i][i]=1/b
            G[i][i+1]=G[i+1][i]=mu/b
            G[i+1][i+1]=(mu*mu+pi*pi/(3*b*b))/b
        heat=iv(U-muH*I)
        current=iv(I)
        power=current*(muC-muH)
        powers.append(power)
        print(' root',' '.join(iv(t).bounds(9) for t in box))
        for name,B in [('affine',mat(4,lambda i,j:int(i==j))),('flat DOS',G)]:
            print(' '+name,roots.spectrum([[-iv(x) for x in row] for row in H],
                                          [[iv(x) for x in row] for row in B],index==1))
        print(' I/s',current.bounds(6),'Q/s',heat.bounds(6),'P/s',power.bounds(6),flush=True)
        assert heat.l>0
    return powers

if __name__=='__main__':
    s=Q('1e-12')
    a,b,c=run(Q(1),s)
    assert a.h<0 and c.l>0
    x,y,z=run(Q('.9167'),s)
    assert x.l>0 and z.l>2700*x.h
