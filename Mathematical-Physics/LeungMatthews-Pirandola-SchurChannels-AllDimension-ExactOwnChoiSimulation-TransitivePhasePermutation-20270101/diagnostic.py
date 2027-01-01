import itertools, numpy as np
def group(C,tol=1e-9):
    d=len(C); out=[]
    for pi in itertools.permutations(range(d)):
        Cp=C[np.ix_(pi,pi)]
        if not np.allclose(abs(C),abs(Cp),rtol=0,atol=tol):continue
        h=np.zeros(d,complex)
        for i in range(d):
            if abs(h[i])>0:continue
            h[i]=1; stack=[i]
            while stack:
                j=stack.pop()
                for k in range(d):
                    if abs(C[j,k])<tol or abs(h[k])>0:continue
                    h[k]=np.conj(C[j,k]/Cp[j,k]/h[j]);stack.append(k)
        if np.allclose(C,h[:,None]*Cp*h.conj()[None,:],rtol=0,atol=tol):
            out.append((pi,h))
    return out
def test(C,G):
    d=len(C); J=np.zeros((d*d,d*d),complex); E=np.zeros_like(J)
    for pi,h in G:
        P=np.eye(d)[:,pi]
        for l in range(d):
            z=np.exp(2j*np.pi*l*np.arange(d)/d)
            A=P@np.diag(z)/np.sqrt(d*len(G)); B=np.diag(h*z.conj())@P.T
            v=A.reshape(d*d,order='F'); E+=np.outer(v,v.conj())
            for i,k in itertools.product(range(d),repeat=2):
                X=np.zeros((d,d),complex);X[i,k]=1
                Y=B@(C*(A@X@A.conj().T))@B.conj().T
                J+=np.kron(X,Y)/d
    T=np.zeros_like(J)
    for i,k in itertools.product(range(d),repeat=2):
        T[i*d+i,k*d+k]=C[i,k]/d
    return np.max(abs(E-np.eye(d*d)/d)),np.max(abs(J-T))
r=.1
D=np.eye(4,dtype=complex);D[0,1:]=r;D[1,2]=r*np.exp(.1j);D[1,3]=r*np.exp(.2j);D[2,3]=r*np.exp(.4j)
D=np.triu(D)+np.triu(D,1).conj().T
G=group(D);print("Dense phase-obstructed matrix:",len(G),"symmetries; smallest eigenvalue",format(np.linalg.eigvalsh(D)[0],".6g"))
assert len(G)==1
C=np.eye(4)
for i,k in itertools.product(range(4),repeat=2):
    if i!=k:C[i,k]=(.1,.15,.2)[(i^k)-1]
G=group(C);print("Klein-group channel:",len(G),"symmetries; POVM and Choi residuals",*[format(v,".6g") for v in test(C,G)])
assert len(G)==4 and max(test(C,G))<1e-9
F=np.array([[1,0],[1,1],[1,1j]],complex);F[1:]/=np.sqrt(2);C=F@F.conj().T
G=group(C);print("Rank-two 3-label channel: C rank",np.linalg.matrix_rank(C),"projector Gram rank",np.linalg.matrix_rank(abs(C)**2),"symmetries",len(G),"POVM and Choi residuals",*[format(v,".6g") for v in test(C,G)])
assert np.linalg.matrix_rank(C)==2 and np.linalg.matrix_rank(abs(C)**2)==3 and max(test(C,G))<1e-9
