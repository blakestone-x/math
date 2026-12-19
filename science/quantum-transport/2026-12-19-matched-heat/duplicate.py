"""Independent 50-digit integration and full five-control solve of matched.md.
No import from the primary checker. Energies are x=E-2V, but all terminal
balances use actual E. Uses mpmath direct quadrature with no polylogarithms.
"""
import json
from itertools import product
from functools import cache
from pathlib import Path
import sys
import mpmath as m
m.mp.dps=50
f=lambda y:1/(1+m.exp(y))
tables = json.loads(Path(sys.argv[1] if len(sys.argv)>1 else 'designs.json').read_text(), parse_float=m.mpf)
names='HABC'
V=m.findroot(lambda v: m.log1p(m.exp(-v))-v*f(v),(1,2))
P0,Q0=(m.quad(lambda E:w(E)*(f(E/2)-f(E-V)),[2*V,m.inf]) for w in (lambda E:V,lambda E:E))
print('Elastic V,P,Q',*(m.nstr(a,23) for a in (V,P0,Q0)),flush=True)

def audit(row):
    v,z=row['v'],row['z']
    ab={'H':(v,m.mpf(1)/2),'A':row['A'],'B':row['B'],'C':(v,m.mpf(1))}
    T={i:1/b for i,(a,b) in ab.items()}
    mu={i:2*v-a/b for i,(a,b) in ab.items()}
    @cache
    def vector(i,l,r):
        # (n, E, first two x-z shifted logistic moments and squared moment)
        a,b=ab[i]
        F=lambda x:f(a+b*x)
        integrals=[m.quad(lambda x:(2*v+x)**k *F(x),[l,r]) for k in range(2)]
        if i in 'AB':
            integrals.extend([m.quad(lambda x:(x-z)**k*F(x)*F(-x-2*a/b),[l,r]) for k in range(3)])
        else:
            integrals.extend([m.mpf(0)]*3)
        return integrals
    def terms(edge,l,r,k=0,t=1):
        i,j=edge
        M=m.matrix(4,2)
        J=m.matrix(4)
        L=m.mpf(0)
        for a,b in ((i,j),(j,i)):
            u=vector(a,l,r)
            w=vector(b,l,r)
            M[names.index(a),0]=t*(u[0]-w[0])
            M[names.index(a),1]=t*(u[1]-w[1])+k*(T[a]-T[b])
            if a in 'AB':
                # Derivative of currents at a and b with respect to a.
                for c in range(2):
                    for d in range(2):
                        sub=t*u[2+c+d]+(k*T[a]**2 if c==d==1 else 0)
                        for node,sign in ((a,1),(b,-1)):
                            if node in 'AB':
                                J[2*'AB'.index(node)+c,2*'AB'.index(a)+d] += sign*sub
        return M,J
    l,r,*s=row['BA']
    d,*end=row['HC']
    trim=terms('BA',r,s[0]) if s else terms('HC',d,end[0])
    stages=[trim]
    for pair in ['HB','AC']:
        y=row[pair+'_split']
        stages.extend([terms(pair,-32,y),terms(pair,y,z)])
    def measured(M):
        # Independent power from H only, prospective matching from H only.
        P=v*M[0,0]; Q=M[0,1]
        return m.matrix([M[i,j] for i in (1,2) for j in (0,1)]+[{
            'heat':Q/Q0,'power':P/P0,'both':Q/Q0+P/P0}[row['mode']]])
    controls=m.matrix(5)
    for col,(M,J) in enumerate(stages):
        controls[:,col]=measured(M)
    target=m.matrix([0]*4+[2 if row['mode']=='both' else 1])
    def run(ta=1,tb=1,kh=0,km=0,kc=0):
        base=[terms('HC',z,d,t=ta),terms('BA',l,r,k=km,t=tb),
              terms('HB',-32,z,k=kh,t=0),terms('AC',-32,z,k=kc,t=0)]
        M,J=(sum(q,m.matrix(4,k)) for q,k in zip(zip(*base),(2,4)))
        weights=m.lu_solve(controls,target-measured(M))
        for w,(A,B) in zip(weights,stages):
            M+=w*A
            J+=w*B
        residual=max(abs(x) for x in measured(M)-target)
        assert residual<m.mpf('1e-42')
        P=v*M[0,0]
        Q=M[0,1]
        Sigma=sum((mu[node]*M[h,0]-M[h,1])/T[node] for h,node in enumerate(names))
        assert Sigma>0 and abs(Sigma-Q/2+P)<m.mpf('1e-42')
        for col in range(2):
            assert abs(sum(M[i,col] for i in range(4)))<m.mpf('1e-42')
        assert min(weights)>0 and max(weights)<1
        K=J[:2,:2]+J[2:,:2]
        L=J[2:,2:]+J[:2,2:]
        reduced=m.det(J)/(m.det(K)*m.det(L))
        assert reduced>0
        return (P,Q,P/Q,P/P0-1,1-Q/Q0,*weights,reduced)
    if not s:
        values=[run(*comb) for comb in product([row['Tmin'],1],[row['Tmin'],1],*[ [0,row['Kmax']] ]*3)]
    else:
        values=[run()]
    print(row['name'],'potentials',*(m.nstr(mu[i],9) for i in 'AB'),flush=True)
    print('minimum',*(m.nstr(min(t),18) for t in zip(*values)),flush=True)
    if not s:
        print('maximum',*(m.nstr(max(t),18) for t in zip(*values)),flush=True)
    return values

if __name__=='__main__':
    values=[audit(row) for row in tables]
    if len(sys.argv)>2:
        Path(sys.argv[2]).write_text(json.dumps([[[m.nstr(x,45) for x in row] for row in cases] for cases in values]))
