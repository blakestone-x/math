"""Independent multiprecision replay via simple poles and the digamma function.

Run python3 -B digest.py degree9.json degree11.json degree13.json
Needs mpmath. A numerical diagnostic, independent of the interval certificate.
"""
from pathlib import Path
import sys, json
from mpmath import mp as m

m.dps=75
I=m.eye(4)
V=m.findroot(lambda u:m.log1p(m.exp(-u))-u/(1+m.exp(u)),1)
Qstar=2*V*m.log1p(m.exp(-V))-3*m.polylog(2,-m.exp(-V))
P_rec=m.mpf('0.37038077406153094271307413562')
P_dir=m.mpf('0.374284244561180441')
norm=lambda x:max(map(abs,x))
fmt=lambda x:m.nstr(x,28)

def unpack(path):
    cfg=json.loads(path.read_text())
    G=m.mpf(cfg['scale'])
    def complex_rows(field):
        return m.matrix([[m.mpc(x,y) for x,y in zip(row[::2],row[1::2])] for row in cfg[field]])
    P=m.matrix([[int(i==j) for j in 'HABC'] for i in 'BCHA'])
    K=complex_rows('cayley')/G
    assert norm(K+K.H)==0
    B=(I-K)**-1*(I+K)*P
    U=complex_rows('vector')
    aa,bb=cfg['center'],cfg['width']
    zeros=[m.mpc(a,b)/G for a,b in zip(aa,bb)]
    assert len(zeros)==len(set(zeros))==U.rows==len(aa)==len(bb)
    residues=[]
    for j,z in enumerate(zeros):
        assert z.imag>0
        u=U[j,:].T
        residues.append(-2*m.j*z.imag*u*u.H/(u.H*u)[0])
    def S(x,skip=None):
        A=B
        for j,z in enumerate(zeros):
            M=residues[j] if j==skip else I+residues[j]/(x-z.conjugate())
            A=M*A
        return A
    T0=B.apply(lambda q:abs(q)**2)
    R=[]
    for j,z in enumerate(zeros):
        M=S(z.conjugate(),skip=j)
        F=S(z)
        R.append(m.matrix([[M[i,k]*m.conj(F[i,k]) for k in range(4)] for i in range(4)]))
    defects=[]
    for x in [-24,-5,0,.5,1,2,4,8,12,24]:
        A=S(x)
        T=A.apply(lambda q:abs(q)**2)
        Bdet=m.fprod((x-z)/(x-z.conjugate()) for z in zeros)
        Tchk=T0+sum((2*(U/(x-z.conjugate())).apply(m.re) for U,z in zip(R,zeros)),m.zeros(4))
        defects.extend((norm(T-Tchk),abs(m.det(A)-m.det(B)*Bdet),norm(A.H*A-I)))
    assert max(defects)<m.mpf('1e-64')
    state=m.matrix(cfg['state'])/10**15
    approx=m.matrix(cfg['inverse'])/10**8
    return T0,list(zip([z.conjugate() for z in zeros],R)),state,approx,max(defects)

def currents(T0,terms,y):
    v,a,b,c,d=y
    beta=[m.mpf('.5'),b,d,m.mpf(1)]
    r=[v,a,c,v]
    # Each scalar coordinate is represented by its value and five derivatives.
    def jet(values,deriv):
        return m.matrix([[val]+[deriv(i,t) for t in range(5)] for i,val in enumerate(values)])
    rin=jet(r,lambda i,t:int(t==[0,1,3,0][i]))
    bin=jet(beta,lambda i,t:int(t==[-1,2,4,-1][i]))
    M=m.zeros(4,6); W=m.zeros(4,6)
    for i,(x,y) in enumerate(zip(r,beta)):
        M[i,0]=-x/y
        W[i,0]=(x*x+m.pi**2/3)/(2*y*y)
        for j in range(1,6):
            M[i,j]=-(rin[i,j]+M[i,0]*bin[i,j])/y
            W[i,j]=(x/y*rin[i,j]-2*W[i,0]*bin[i,j])/y
    M0=(I-T0)*M
    W0=(I-T0)*W
    for z,R in terms:
        L=m.zeros(4,6)
        for i,(x,y) in enumerate(zip(r,beta)):
            t=m.mpf('.5')+m.j*(x+y*z)/(2*m.pi)
            L[i,0]=m.digamma(t)-m.log(y)
            g=m.polygamma(1,t)*m.j/(2*m.pi)
            for j in range(1,6):
                L[i,j]=g*(rin[i,j]+z*bin[i,j])-bin[i,j]/y
        # Row sums of every residue vanish by unitarity.
        M0-=2*(R*L).apply(m.re)
        W0-=2*(R*(M+z*L)).apply(m.re)
    assert max(norm(sum((A[i,:] for i in range(4)),m.zeros(1,6))) for A in [M0,W0])<m.mpf('1e-62')
    res=m.matrix(6,6)
    for i,row in enumerate([M0[1,:],W0[1,:],M0[2,:],W0[2,:],W0[0,:]+2*v*M0[0,:],v*M0[0,:]]):
        res[i,:]=row
    res[4,0]-=Qstar
    res[4,1]+=2*M0[0,0]
    res[5,1]+=M0[0,0]
    return res

def replay(path):
    T0,terms,y,approx,defect=unpack(path)
    print(path.name,'degree',len(terms),'algebra defects',m.nstr(defect,4))
    for i in range(4):
        Y=currents(T0,terms,y)
        residual=Y[:5,0]
        J=Y[:5,1:]
        if i==0:
            print('initial residual',m.nstr(norm(residual),7),'approx inverse defect',m.nstr(norm(m.eye(5)-approx*J),7))
            center=y
            assert norm(residual)<m.mpf('1e-10') and norm(m.eye(5)-approx*J)<m.mpf('1e-5')
        if i<3:
            y=y-m.lu_solve(J,residual)
    print('corrected state',' '.join(map(fmt,y)))
    print('residual',m.nstr(norm(residual),4),'movement',m.nstr(norm(y-center),6))
    power=Y[5,0]
    print('power',fmt(power),'above reciprocal',fmt(power-P_rec),'directional gap',fmt(P_dir-power))
    assert norm(residual)<m.mpf('1e-60') and power>P_rec and power<P_dir

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Use assertions')
    print('Q*',fmt(Qstar))
    for path in sys.argv[1:]:
        replay(Path(path))
