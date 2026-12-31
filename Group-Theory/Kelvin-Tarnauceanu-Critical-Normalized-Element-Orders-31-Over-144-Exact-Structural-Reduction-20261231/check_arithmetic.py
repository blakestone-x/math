from math import isqrt
from sys import argv
B=int(argv[1]) if len(argv)>1 else 1000
M=max(B,31)
prime=[True]*(M+1)
prime[0]=prime[1]=False
for i in range(2,isqrt(M)+1):
    if prime[i]:
        prime[i*i:M+1:i]=[False]*(((M-i*i)//i)+1)
ps=[p for p in range(3,B+1,2) if prime[p]]
qs=sorted(set(ps+[31]))
A=(M-3)//4
ok={}
checks=0
for p in ps:
    L=[]
    for a in range(1,A+1):
        n=(pow(p,2*a+1)+1)//(p+1)
        fac={}
        for q in qs:
            e=0
            while n%q==0:
                n//=q
                e+=1
            if e:fac[q]=e
        checks+=1
        if n==1:L.append((a,fac))
    if L:ok[p]=L
print('maxprime',B,'tables checked',checks,'locally smooth',sum(map(len,ok.values())),'primes',len(ok))
rounds=0
while True:
    new={p:[(a,f) for a,f in L if all(q==31 or q in ok for q in f)] for p,L in ok.items()}
    new={p:L for p,L in new.items() if L}
    rounds+=1
    print('round',rounds,'options',sum(map(len,new.values())),'primes',len(new))
    if new==ok:break
    ok=new
assert 3 not in ok or 7 not in ok
print('PASS')

