"""Six reciprocal pole atom limits with variable splitting ratio.
Use sibling roots.py integer arithmetic under Python 3.11 or later.
"""
from roots import Q,I,noise,inverse,mv,norm,matnorm,spectrum,pi,idx,S,exp

if not __debug__:
    raise RuntimeError('Enable assertions')

external=[('140183.866','25848.962'),('35749.070','138360.772'),
          ('3486.780','24.056'),('1983.164','440.735')]
muH=Q('11.11')
muC=Q('.737')
hot=(-Q('5.05'),Q(5,11))
cold=(-Q('7.37'),Q(10))
def atoms(d):
    edges=[(0,1,Q(4),Q('12.243')),(0,1,Q(8),Q('1.910'))]
    for j,(p,q) in enumerate(external):
        i=j//2
        x=Q(i)+(2*(j%2)-1)*Q('.04')
        p,q=Q(p),Q(q)
        edges.extend([(i,2,x,p),(i,3,x,q),(2,3,x,d*p*q/(p+q))])
    assert sum(t for i,j,x,t in edges)<10**6
    return edges

def balances(z,d):
    y=[I() for _ in range(8)]
    A=[[I() for _ in idx] for _ in idx]
    logit=[z[:2],z[2:],hot,cold]
    for i,j,x,w in atoms(d):
        for h,k in [(i,j),(j,i)]:
            a,b=logit[h]
            f=1/(1+exp(I(x)*b+a))
            for m in range(2):
                y[2*h+m]+=f*(w*x**m)
                y[2*k+m]-=f*(w*x**m)
                if h<2:
                    for n in range(2):
                        entry=f*(1-f)*(w*x**(m+n))
                        A[2*h+m][2*h+n]+=entry
                        if k<2:A[2*k+m][2*h+n]-=entry
    return y,A

def run():
    rad=Q('1e-34')
    stable=[]
    for index,start in enumerate([('-5.6','.52','-2.94','.54'),('-5.6','.70','-3.08','.68'),('-5.6','.98','-3.37','.97')]):
        z=list(map(I,start))
        for _ in range(9):
            y,A=balances(z,Q(1))
            inv=[[v.mid() for v in row] for row in inverse(A)]
            correction=mv(inv,y[:4])
            if norm(correction)<rad/4:break
            z=[(a+b).mid() for a,b in zip(z,correction)]
        assert norm(correction)<rad/4
        H=[[t+noise(10**14*rad) for t in row] for row in A]
        defect=[[int(i==j)-sum(inv[i][k]*H[k][j] for k in idx) for j in idx] for i in idx]
        assert matnorm(defect)<Q(1,2)
        q=[t+noise(rad) for t in z]
        print('root',' '.join(t.bounds(10) for t in q))
        G=[[I() for _ in idx] for _ in idx]
        for i in [0,2]:
            a,b=q[i:i+2]
            mu=-a/b
            assert b.l>S*hot[1] and b.h<S*cold[1]
            assert mu.l>S*muC and mu.h<S*muH
            G[i][i]=1/b
            G[i+1][i]=G[i][i+1]=mu/b
            G[i+1][i+1]=(mu*mu+pi*pi/(3*b*b))/b
        eye=[[I(int(i==j)) for j in idx] for i in idx]
        print('affine',spectrum(H,eye,index==1))
        print('flat DOS',spectrum(H,G,index==1))
        values=[]
        for d in [Q('.9'),Q(1)]:
            y,_=balances(q,d)
            current=y[4]
            heat=y[5]-current*muH
            power=current*(muC-muH)
            print('d',d,'I/tau',current.bounds(6),'Q/tau',heat.bounds(6),'P/tau',power.bounds(6))
            assert heat.l>0
            values.append(power)
        if index!=1:stable.append(values)
    assert stable[0][0].l>0 and stable[0][1].h<0
    assert min(t.l for t in stable[1])>0
    assert stable[1][0].l>9*stable[0][0].h
if __name__=='__main__':run()
