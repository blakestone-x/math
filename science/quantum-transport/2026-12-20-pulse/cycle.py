"""Numerical voltage pulses for the phase-shifted two-pole network.
Requires NumPy and SciPy. This is not interval integration.
"""
import numpy as np
from scipy.special import digamma
from scipy.integrate import solve_ivp
from scipy.optimize import brentq

p=7/8000
g=7.
w=.6
centers=np.array([0.,g])
z=centers-1j*w
beta=np.exp(2j*np.arctan([-.01,.01]))
V=np.array([[1,0],[1,0],[0,1],[0,1]])/np.sqrt(2)
U=np.eye(4,dtype=complex)
U[1:3,1:3]=np.sqrt(1-p)*np.eye(2)+1j*np.sqrt(p)*np.array([[0,1],[1,0]])
M=U@V
S0=U@U.T+(M*(beta-1))@M.T
D=np.eye(4)-abs(S0)**2
res=np.einsum('ij,kj,j->jik',M,M,-2j*w*beta)
R=res*(S0.conj()+np.einsum('jk,kab->jab',1/(z[:,None]-z.conj()),res.conj()))
# Remove rounding error in the diagonal using exact row-sum identities.
for A in [D,R[0],R[1]]:
    np.fill_diagonal(A,0)
    np.fill_diagonal(A,-A.sum(-1))

def moments(v,x):
    a,s,b,t=x
    m=np.array([-4,a-4,b-4,v-4])
    T=np.array([2,s,t,1])
    W=(m*m+np.pi**2/3*T*T)/2
    L=digamma(.5+.5j*(z[:,None]-m)/(np.pi*T))+np.log(T)
    J=D@m-2*(R*L[:,None,:]).sum((0,2)).real
    Q=D@W-2*(R*(m+z[:,None]*L)[:,None,:]).sum((0,2)).real
    return J,Q

def flow(v,x):
    J,Q=moments(v,x)
    a,s,b,t=x
    return np.array([-J[1],3*((a-4)*J[1]-Q[1])/(np.pi**2*s),
                     -J[2],3*((b-4)*J[2]-Q[2])/(np.pi**2*t)])

def coordinates(x):
    a,s,b,t=x
    return np.array([(4-a)/s,1/s,(11-b)/t,1/t])

def physical(y):
    a,s,b,t=y
    return np.array([4-a/s,1/s,11-b/t,1/t])

def evolve(x,v,time,method,rtol,dense=False):
    sol=solve_ivp(lambda _,u:flow(v,u),(0,time),x,method=method,
                  rtol=rtol,atol=rtol*.01,dense_output=dense)
    assert sol.success and np.min(sol.y[1::2])>0
    return sol.sol if dense else sol.y[:,-1]

lo=physical(np.array([162378289859831,26382888293178,-142573356064541,30450905626363])/1e14)
hi=physical(np.array([95296143883216,2678430842694,-80810045714443,2603798461660])/1e14)
mid=physical(np.array([110177546508691,4081501045577,-94622923584456,3964128359985])/1e14)

def sequence(method,rtol):
    print(method,'rtol',rtol)
    x=np.array([0.,2.,0.,1.])
    def step(v,t,target=None):
        nonlocal x
        x=evolve(x,v,t,method,rtol)
        J=moments(v,x)[0][0]
        if target is not None:
            err=np.max(np.abs(coordinates(x)-coordinates(target)))
            assert err<1.e-9
        print('%2d %8d'% (v,t),*['%12.7f'%a for a in x],'%12.8f'%J)
    step(13,30000,lo)
    step(15,8000)
    step(13,100000,lo)
    for i in range(2):
        step(15,16000)
        step(13,1500000,hi)
        if i==0:
            step(9,500)
            step(13,1500000,hi)
        step(9,3000)
        step(13,100000,lo)
    for start,v,span in [(lo,15,(10000,15000)),(hi,9,(500,3000))]:
        wave=evolve(start,v,span[1],method,rtol,True)
        for settle in [12000,24000]:
            def residual(t):
                y=evolve(wave(t),13,settle,method,rtol)
                return y[1]-mid[1]
            edge=brentq(residual,*span,xtol=1e-6)
            print('pulse',v,'return dwell',settle,'finite-time crossover %.5f'%edge)
    return x

if __name__=='__main__':
    sequence('BDF',2e-9)
    sequence('Radau',2e-10)
