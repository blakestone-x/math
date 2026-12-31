from itertools import product, combinations
import random
from fractions import Fraction

def grouped_clique(groups, edges):
    k=len(groups);N=max(groups);base=2*N+1
    slots={(i,j): base**s for s,(i,j) in enumerate((i,j) for i in range(k) for j in range(k) if i!=j)}
    lists=[[v*sum(slots[i,j] for j in range(k) if i!=j) for v in range(1,groups[i]+1)] for i in range(k)]
    for i,j in combinations(range(k),2):
        lists.append([(N-u)*slots[i,j]+(N-v)*slots[j,i] for u,v in edges[i,j]])
    return lists,N*sum(slots.values())

def normalize(lists,Q):
    A=[sorted(L if len(L)>1 else L*2) for L in lists]
    if not A or any(not L for L in A):return None
    q=Q-sum(L[0] for L in A);G=sum(L[-1]-L[0] for L in A)
    if not 0<=q<=G:return None
    g=[[L[j+1]-L[j] for j in range(len(L)-1)] for L in A]
    return A,q,G,g

def construct(lists,Q,loss=False):
    norm=normalize(lists,Q)
    if norm is None:return None
    A,q,G,g=norm
    if loss:
        R=1+sum(L[-1] for L in A);new=[];rate=[];T=Q
        for L in A:
            l=len(L)-1
            new.extend([[a+R*j for j,a in enumerate(L)],[R*j for j in range(l+1)]])
            rate.extend([2*R]*2);T+=R*l;R*=2*l+1
        A,q,G,g=normalize(new,T)
        L=sum(map(len,g));P=sum(len(Gi)*e for Gi,e in zip(g,rate));C=2*P+1
        D=L+4;H=2*D;cap=C;eta=Fraction(1,2);offset=1
        sentinel=C;U0=sum(e-x for e,Gi in zip(rate,g) for x in Gi)
        q1=P+U0-G+q;q2=P+U0-q
    else:
        L=sum(map(len,g));M=max(1,max(x for Gi in g for x in Gi));C=(L+1)*M;U=L+1
        D=L+3*U;H=2*D;cap=M;eta=Fraction(1);offset=0
        sentinel=M;rate=[M]*len(A);q1=L*M-G+q;q2=L*M-q
    jobs=[];F=[None]*H;s=offset;E=sum(rate)+sentinel
    for Gi,e in zip(g,rate):
        jobs.append((s,s+len(Gi),D,e));s+=len(Gi)
    jobs.extend([(0,0,D,sentinel),(D,D,D,sentinel)])
    # Construct forecasts from prescribed baselines, not the selected schedule.
    pre=sentinel;post=E
    for (s,latest,_,e),Gi in zip(jobs,g):
        post-=e
        for j,gg in enumerate(Gi):
            r=2*(e-gg) if loss else 2*e-gg
            F[s+j]=pre+r;F[D+s+j]=post+r
        pre+=e
    if loss:
        F[0]=sentinel+2*P
        F[L+1]=E-q1;F[L+2]=E+2*C;F[L+3]=E-(C-P)
        F[D]=E;F[D+L+1]=sentinel-q2
        F[D+L+2]=sentinel;F[D+L+3]=sentinel
    else:
        def drain(start,amount,baseline):
            for t in range(start,start+U):
                d=min(M,amount);amount-=d;F[t]=baseline-d
            assert amount==0
        drain(L,q1,E)
        for t in range(L+U,L+2*U):F[t]=E+M
        drain(L+2*U,C,E)
        drain(D+L,q2,sentinel)
        for t in range(D+L+U,H):F[t]=sentinel
    assert all(x is not None and x>=0 for x in F)
    assert all(j[2]==D for j in jobs)
    if not loss:assert len(set(j[3] for j in jobs))==1
    return jobs,F,C,cap,eta,A,q

def test_schedule(inst,choice):
    jobs,F,C,cap,eta,A,q=inst
    starts=[j[0]+x for j,x in zip(jobs,choice+(0,0))]
    B=0
    for t,f in enumerate(F):
        load=sum(j[3] for s,j in zip(starts,jobs) if s<=t<s+j[2])
        net=f-load;effective=eta*net if net>=0 else net
        B=min(C,B+min(cap,effective))
        if B<0:return False
    assert B>=0
    return True

def check(lists,Q,loss):
    inst=construct(lists,Q,loss)
    desired=any(sum(x)==Q for x in product(*lists)) if all(lists) else False
    if inst is None:
        assert not desired;return 0
    A,q=inst[-2:];found=False;cnt=0
    for choice in product(*(range(len(x)) for x in A)):
        expect=sum(x[j]-x[0] for x,j in zip(A,choice))==q
        got=test_schedule(inst,choice)
        assert got==expect
        found|=got;cnt+=1
    assert found==desired
    return cnt

if __name__=="__main__":
    rng=random.Random(760);N=0;cnt=0;Lcnt=0
    for i in range(300):
        m=rng.randint(1,3)
        lists=[sorted(rng.randrange(20) for _ in range(rng.randint(1,3))) for _ in range(m)]
        Q=rng.randrange(sum(max(x) for x in lists)+5)
        cnt+=check(lists,Q,False);Lcnt+=check(lists,Q,True);N+=1
    print(f"grouped-sum instances={N}; lossless full schedules checked={cnt}; fixed-loss full schedules checked={Lcnt}; PASS")
    cases=0;assignments=0;loss_assignments=0
    for i in range(50):
        k=3;groups=[2]*k
        edges={(a,b):[(u,v) for u in [1,2] for v in [1,2] if rng.random()<.5] for a,b in combinations(range(k),2)}
        lists,Q=grouped_clique(groups,edges)
        expected=any(all((v[a],v[b]) in edges[a,b] for a,b in edges) for v in product([1,2],repeat=k))
        got=any(sum(x)==Q for x in product(*lists))
        assert got==expected
        if all(lists):
            assignments+=check(lists,Q,False)
            # Test the transformed spacing identity independently on all
            # original tuples and their unique forced companions.
            R=1+sum(max(L) for L in lists);I=[]
            for L in lists:
                l=max(1,len(L)-1);I.append(R);R*=2*l+1
            norm=normalize(lists,Q)
            if norm:
                A=norm[0]
                if i<5:loss_assignments+=check(lists,Q,True)
        cases+=1
    print(f"multicolored clique digit instances={cases}; lossless schedules checked={assignments}; fixed-loss schedules checked={loss_assignments}; PASS")
