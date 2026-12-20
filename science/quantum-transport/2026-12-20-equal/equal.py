"""Two stable states of a single passive reciprocal circuit at identical heat.
Use rational.py and roots.py in the adjacent bistability directory, standard Python with assertions.
"""
import sys
from pathlib import Path
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/"2026-12-19-bistability"))
import rational as r
from rational import Q,C,S,iv,roots,mul,mat,solve,mid,pi,log_near,tau,psi
if not __debug__:raise RuntimeError('Enable assertions')
idx=range(4)

def wires():
    taps=[('2500.307532','163532.520581'),('987.656074','173122.186811'),
          ('117.580581','3393.255226'),('909.053597','1514.845250')]
    ans=[]
    for j,(p,q) in enumerate(taps):
        i=j//2
        x=Q(i)+(2*(j%2)-1)*Q('.04')
        p,q=Q(p),Q(q)
        ans.append((x,(p+q)*(1-i),(p+q)*i,p,q))
    ans.extend([(4,'12.243','12.243',0,0),(8,'1.910','1.910',0,0),
                (22,0,0,266660000,266660000)])
    return ans

def fields(terms,state,mu):
    h=state[::2]+[-mu/2,C(-11)]
    s=state[1::2]+[C(Q(1,2)),C(1)]
    U=[[C() for _ in range(6)] for i in idx]
    W=[[C() for _ in range(6)] for i in idx]
    logs=[log_near(y) for y in s]
    for z,B in terms:
        L=[];L1=[]
        for i,(x,y) in enumerate(zip(h,s)):
            f,g=psi(Q(1,2)+tau*(x+z*y))
            v=-x/y
            line=[f-logs[i]]
            m=[v]
            for k in range(5):
                a,b=int(k==2*i),int(k==2*i+1)
                if k==4:a=-Q(a,2)
                line.append(g*tau*(a+b*z)-b/y)
                m.append(-(a+b*v)/y)
            L.append(line)
            L1.append([u+z*w for u,w in zip(m,line)])
        for out,part in [(U,L),(W,L1)]:
            for i,row in enumerate(mul(B,part)):
                for j,x in enumerate(row):
                    out[i][j]=out[i][j]-2*x.re()
    heat=[w-mu*u for u,w in zip(U[2],W[2])]
    heat[-1]-=U[2][0]
    return [U[0],W[0],U[1],W[1]],heat,U[2][0]
def system(terms,y):
    X,Q1,I1=fields(terms,y[:4],y[8])
    Y,Q2,I2=fields(terms,y[4:8],y[8])
    F=[[row[0]] for row in X+Y]+[[Q1[0]-Q2[0]]]
    zeros=[C()]*4
    J=[row[1:5]+zeros+[row[5]] for row in X]+[zeros+row[1:] for row in Y]
    J.append(Q1[1:5]+[-v for v in Q2[1:5]]+[Q1[5]-Q2[5]])
    return F,J,[(Q1[0],I1),(Q2[0],I2)]

def certify(s):
    terms=r.poles(wires(),s)
    y=list(map(lambda q:C(Q(q)),['-5.6','.52','-2.94','.54','-5.6','.98','-3.37','.97','1.1631642877858']))
    rad=Q('1e-16')
    for _ in range(12):
        f,J,_=system(terms,y)
        A=solve(J,mat(9,lambda i,j:int(i==j)))
        corr=mul(A,f)
        if max(v.norm() for v, in corr)<rad/3:break
        y=[mid(t-v) for t,(v,) in zip(y,corr)]
    else:raise AssertionError('no convergence')
    box=[t.pad(rad,False) for t in y]
    _,H,X=system(terms,box)
    W=mul(A,H)
    rate=max(sum((int(i==j)-x).norm() for j,x in enumerate(row)) for i,row in enumerate(W))
    print('displacement < 1e-20, contraction factor < 1e-7')
    assert max(v.norm() for v, in corr)<Q('1e-20') and rate<Q('1e-7')
    assert rate<Q(1,2)
    mu=box[-1]
    # Derivative of Q1/s minus Q2/s along the two balanced branches.
    tangent=solve([row[:8] for row in H[:8]],[[-row[-1]] for row in H[:8]])
    slope=iv(H[8][8]+sum(h*t[0] for h,t in zip(H[8][:8],tangent)))
    assert slope.sign()!=0
    print("heat difference derivative / s",slope.bounds(6))
    print('s',s,'muH',iv(mu).bounds(14))
    for j,(heat,current) in enumerate(X):
        z=box[4*j:4*j+4]
        G=mat(4,lambda i,j:0)
        for i in (0,2):
            a,b=z[i:i+2]
            m=-a/b
            assert b.l>S//2 and b.h<S
            assert m.l>mu.h and m.h<11*S
            G[i][i]=1/b
            G[i][i+1]=G[i+1][i]=m/b
            G[i+1][i+1]=(m*m+pi*pi/(3*b*b))/b
        print('root',' '.join(iv(t).bounds(12) for t in z))
        L=[[-iv(H[4*j+i][4*j+k]) for k in idx] for i in idx]
        for name,B in [('affine',mat(4,lambda i,j:int(i==j))),('flat DOS',G)]:
            print(name,roots.spectrum(L,[[iv(x) for x in row] for row in B],False))
        power=iv((11-mu)*current)
        print('I/s',iv(current).bounds(8),'Q/s',iv(heat).bounds(8),'P/s',power.bounds(8),flush=True)
        assert heat.l>0 and power.sign()==(-1 if j==0 else 1)
if __name__=='__main__':certify(Q('1e-12'))
