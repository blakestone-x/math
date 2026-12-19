"""Global dissipation proof for the directional filters. Run python3 -B stability.py."""
import json,sys,subprocess,tempfile
from fractions import Fraction as F
from pathlib import Path
from math import factorial
from certify import build,H,U

here=Path(__file__).resolve().parent
base=here.parent/'2026-12-19-stability'
sys.path.insert(0,str(base))
from radial import Z,G,X,up,grid

if not __debug__:raise RuntimeError('assertions required')

def coeff(q):
    # Recover common-denominator polynomials at k=H*x by finite differences.
    ev=build(q)
    n=2*len(q['width'])
    vals=[]
    def choose(k):
        v=ev(k)
        return [sum(v[3:6]),sum(v[6:9]),v[4],v[7],v[-1]]
    for k in range(n+1):vals.append(choose(k))
    ps=[[0]*(n+1) for _ in range(5)]
    b=[1]
    for j in range(n+1):
        scale=factorial(n)//factorial(j)
        for p,y in zip(ps,vals[0]):
            for k,c in enumerate(b):p[k]+=y*scale*c
        vals=[[a-z for a,z in zip(r,l)] for l,r in zip(vals,vals[1:])]
        b=[c-j*a for c,a in zip([0]+b,b+[0])]
    for p in ps:
        for j in range(n+1):p[j]*=H**j
    for v in [-3,2,7]:
        assert [sum(c*v**j for j,c in enumerate(p)) for p in ps]==[w*factorial(n) for w in choose(v*H)]
    return ps

def shift(p,t):
    # coefficients of p(t+z)
    a=p.copy()
    for j in range(len(p)-1,0,-1):
        for i in range(j-1,len(p)-1):
            a[i]+=t*a[i+1]
    return a

def table(q):
    ps=coeff(q)
    for sign in (1,-1):
        A,B,R,S,D=[shift([v*sign**i for i,v in enumerate(p)],64) for p in ps]
        for a,b,r,s,d in zip(A,B,R,S,D):
            assert d>0
            w=max(r,s)
            assert 100*w<=12*d and 100*(a-w)>=22*d and 100*(b-w)>=32*d
    raw=[[c*(2*X)**(len(p)-1-i) for i,c in enumerate(p)] for p in ps]
    for j in range(-64*X,64*X):
        A,B,R,S,D=[shift(p,2*j+1) for p in raw]
        mind=D[0]-sum(map(abs,D[1:]))
        assert mind>0
        def bounds(p):
            v=G*p[0]//D[0]
            e=-(-sum(abs(G*a-v*b) for a,b in zip(p,D))//mind)
            return v-e,v+e
        w=min(G,max(1,bounds(R)[1],bounds(S)[1]))
        yield j,max(0,bounds(A)[0]-w),max(0,bounds(B)[0]-w),w

def ideal():
    # Enclosures of the certified ideal cuts in units of 1/1000.
    cuts=[-5229,-5155,-2594,-2438,0,317,815,1316,5463,8128,11223,19781]
    words='BCHA HCBA BCHA BAHC BCHA BHCA CHBA CABH CBAH CABH ACBH ACHB BCHA'.split()
    routes=[]
    for p in words:
        assert sorted(p)==sorted("HABC")
        w=int(p[1]=='B' or p[2]=='A')
        routes.append(((int(p[1]!='A')-w)*G,(int(p[2]!='B')-w)*G,w*G))
    assert routes[0]==routes[-1]==(G,G,0)
    for j in range(-64*X,64*X):
        lo=sum((c+1)*X<1000*j for c in cuts)
        hi=sum(c*X<=1000*(j+1) for c in cuts)
        a,b,w=zip(*routes[lo:hi+1])
        yield j,min(a),min(b),max(1,max(w))

def payload():
    h=F('.26')
    low=sum((64*h)**j/factorial(j) for j in range(45))
    assert 2*F('.18')*(65**2/h+130/h**2+2/h**3)<F('.0005')*low
    yield ' '.join(map(str,grid()))
    for n in (9,11,13,0):
        q=json.loads((here/f'degree{n}.json').read_text()) if n else None
        if n:
            a,b,c,e=[F(t,U) for t in q['state'][1:]]
        else:
            a,b,c,e=map(F,('1.228237','.874635','1.683161','.528975'))
        ra,rb,rc,re=[F(18*j,100000) for j in (95,16,23,4)]
        assert 0<a-ra<a+ra<c-rc<c+rc<2
        assert F('.524')<e-re<e+re<F('.54') and F('.84')<b-rb<b+rb<F('.9')
        assert 1/(e-re)-1/(b+rb)<F('.8') and (b+rb)**2<3*(e-re)**2
        assert e-re-(c+rc)/64>F('.49')
        assert b-e+rb+re+(c-a+rc+ra)/64<F('.38')
        print("Degree",n or "ideal","probe box checked",flush=True)
        for j,Ea,Eb,W in (table(q) if n else ideal()):
            means=[]
            for l,h,k,r in [(a,ra,b,rb),(c,rc,e,re)]:
                x,y=F(j,X),F(j+1,X)
                m=min(t*s for t in (x,y) for s in (k-r,k+r))
                u=max(t*s for t in (x,y) for s in (k-r,k+r))
                means.extend([(Z*(l-h+m))//1,up(Z*(l+h+u))])
            yield ' '.join(map(str,[j,Ea,Eb,W,*means]))

if __name__=='__main__':
    data='\n'.join(payload())+'\n'
    with tempfile.TemporaryDirectory() as folder:
        src=Path(folder)/'proof.cpp'
        s=(base/'radial.cpp').read_text()
        src.write_text(s.replace('idx<7','idx<4').replace('16*X','64*X'))
        out=Path(folder)/'run'
        subprocess.run(['g++','-std=c++17','-O3','-Wall','-Wextra','-fsanitize=undefined','-fno-sanitize-recover=all',str(src),'-o',str(out)],check=True)
        subprocess.run([str(out)],input=data,text=True,check=True)
