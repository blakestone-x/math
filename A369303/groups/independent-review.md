# Independent review of grouped requests in A369303

**13 December 2026 · PASS for the two stated theorems, conditional on the earlier clean markers.** I found no blocking defect. This is a mathematical and computational review, with no conclusion about the eventual leading-8 bit. The eight continuations evaluate separate trial prefixes. They do not give that many consecutive terms of the original sequence.

## Replay and source dependency

From [the grouped-request package](../A369303/groups/README.md), using Python with assertions enabled, I ran the following on a separate copy.

~~~sh
python3 -B verify.py | diff -u verification.txt -
python3 -B check.py | diff -u checks.txt -
python3 -B splits.py | diff -u splits.txt -
~~~

All three outputs matched byte for byte. I checked the initial positions against the [eight earlier markers and trial rule](../A369303/symbolic/proof.tex). Its clean record is exactly $X-1$, immediately preceded by $X-2$. At the first trial the artificial history uses everything up to that record. Thereafter the earlier trial's singleton boundary leaves only holes lacking the **new** leading digit, and each marker starts a fresh region. The transfer to sufficiently late histories and the eventual bit equivalence are earlier results, which I have not independently reproved.

## Points attacked

* **Identity and contacts.** Partition the fresh integers into the $rd$ hits and their complement. At every step each list has a consumed prefix, since the exceptional request takes the first hit and the other nine take the least remaining value. If $m_t>h_t$, an earlier unused miss exists and every ordinary choice takes one. If $m_t=h_t$, the entire first $t$ positions are used. This proves the contact test and preserves every position. The ordinary cutoff may be less than the exceptional cutoff. A cutoff used as a coverage certificate need not agree with each constituent's last actual answer.
* **Running maximum.** The first difference of $F_t$ is $1-a+b$ in the manuscript's adjacent-bit notation, always nonnegative. The lag identity includes the two initial indicators. Just before an ordinary choice of a match one has $c=D+f$. This gives the upper bound $M+2$, including contacts near a tied record. In a fully matched ten starting no more than four below the maximum, the first eight positions add at least seven to the score. Without a contact this contradicts $c\le D_{\rm start}+6$. From that contact on all remaining positions in the ten are taken in order, so the last two values are forced. The reset formula includes a pending bit for either $r=8$ or $r=9$.
* **Parity merging.** On the hit tape a one requires an entirely matched ten. Every contributing ten on the miss tape contains exactly one marked position and omits at most the final digit $d$, always on the same side of $r$. Consequently the spacings used in the proof remain valid after truncation. An adjacent pair may reverse order. In the crossing case $(a,b)=(0,1)$ the lower increment must be two and the upper zero, leaving the new lower pair at indices $(m+1,n+1)$ with the next miss bit zero. For $(1,0)$, a run of zero increments traverses two miss bits per turn, so it cannot continue past five such turns. An increment of one or two then merges the counts or gives one last crossing. The 12-turn bound is conservative. The implementation's three counts at $t-2,t-1,t$ recover the last two actual ranks. Replaying the supplied fragment enumeration gave 12,245 paths with maximum seven turns.
* **Prefix, suffix and interval scores.** I independently computed the total and all three maxima using unit contributions, including the zero contribution when the final digit is $r$ after a hit. A wholly hit block cannot be treated as a single constant slope on proper subintervals. The new reset and prune tests need **only** the prefix maximum including the empty prefix and the exact total. Advancing an incoming deficit gives $\max(x,P)-z$. For an offset child with gate $H$, testing $z+H\ge P$ is necessary. Omitting it would allow spurious resets following an earlier maximum. No suffix or interior maximum is silently replaced by the total.
* **Damaged states.** A fixed-seed test (20261213) generated three true-rule regions for every ordered $(d,r)$, $d\ne r$ in $1,\ldots,9$. The common prefix was $d0$ followed by the words $ad0$ for the eight allowed nonzero $a\ne r$, then five free digits. For random starts and two prior values I simulated the literal decimal rule using separate cursors for all ten selectors and a set of seen values. All 2,808 endpoints, 216 complete occupied sets and 216 exit times agreed. There were 2,538 contacts and 214 early exits. On each run I exchanged the final used hit for the next unused hit. The two counts survived every mutation, but the next exceptional answer changed. The theorem excludes this damage by the consumed-prefix invariant. Neither this mutation nor an earlier hole containing $d$ is an admissible clean start. At the two-pair restart, the union of two exceptional queues would likewise lose information.
* **Operation count.** A nonpruned aligned block contains at least one nonpruned ten. Choose one containing a point reaching the block's prefix peak, including an endpoint if needed. Every deficit along that path passes the prefix test. Thus the bound on marked tens controls visited paths and siblings. The two edge pieces and the last complete block give at most 1,990 tens, 18 singletons and 2,009 intervening gaps. The literal count is at most $19900+18+25\cdot2009=70143$. A binary search for a feasible match count uses $O(k)$ probes with $O(k)$-digit tree descents. The number of gaps is bounded independently of $k$. Precomputed powers and summaries suffice for the $O(k^2)$ endpoint and $O(k^3)$ first-exit bounds in the stated arithmetic model. The code's default decimal conversion and recursion limits still matter on enormous inputs.

## Independent finite and long checks

I recomputed the 2,592 aligned block classes using **the eleven largest inspection thresholds**. For each ten, its threshold is its own maximum prefix plus one, translated by the accumulated score before it and suppressed if below that earlier peak. In a concatenation all thresholds of a child undergo the same translation and lower cutoff. Consequently retaining the eleven largest viable thresholds suffices to detect any counterexample to the bound ten. Counting those greater than the reset gate gave exactly the reported histogram, including eight cases attaining ten. At length $10^{12}$ the minimum total was 5,583,302,099, maximum peak minus total 3,800,559,343 and maximum peak minus gate 10. Hence a contributing complete block followed by another complete block forces a reset, justifying the edge argument at arbitrary length.

For the eight large trials I used the reported reset times only as proposed starting points. A fresh calculation of the full prefix score proves the deficit before each preceding matched ten is zero. After that reset I used **200 direct choices**. The first seven trials had no further contact in these steps, the eighth had two. A single independent prefix maximum then rules out every subsequent contact up through the claimed drain time, with margin 18 for trials 1–7 and 10 for trial 8. At each advertised split and drain I enclosed every feasible count 32 steps earlier by monotonicity, tried both pending bits in all combinations, and ran each possible state forward by individual decisions. All alternatives agreed at each endpoint. This reconstruction uses neither the 12-turn lemma nor the author's reset-search or selection code.

| Trial | Alternatives at split minus 32 | Alternatives at drain minus 32 | Outputs through drain |
|---:|---:|---:|---:|
| 1 | 5 | 4 | 10,000,388,599,514 |
| 2 | 6 | 6 | 18,000,620,095,980 |
| 3 | 6 | 6 | 17,000,595,784,767 |
| 4 | 6 | 4 | 16,000,571,628,724 |
| 5 | 6 | 5 | 15,000,559,684,162 |
| 6 | 6 | 4 | 14,000,556,941,207 |
| 7 | 6 | 4 | 13,000,556,699,505 |
| 8 | 6 | 4 | 12,000,556,697,791 |
| **Total** | | | **115,004,406,131,650** |

At the split, the used hit count equals the entire old interval's hit count, and the next selector is 8. Thus no earlier exit occurred. Before the last old miss, every ordinary selector, even the newly exceptional one, still takes an earlier miss. All subsequent exceptional answers up through the drain are in the verified next interval by monotonicity of hit ranks. The last two outputs are $E-2,E-1$ and the latter is a miss. Hence the drain occurs for the first time there. Exactly the $8d$ matches through the specified inclusive cutoff are used beyond the boundary. Earlier inaccessible holes must remain part of the restart state.

## Standalone reproduction of the independent checks

Run this Python 3 block from the package directory with assertions enabled. It reads the proposed transcript and checks the large endpoints and the uniform visit bound independently.

~~~python
from functools import cache
import re
ZERO=(0,0,0,0,0,0)
def merge(a,b):
    A,B,x,p,s,m=a;C,D,y,q,t,n=b
    return A+C,B+D,x+y,max(p,x+q),max(t,y+s),max(m,n,s+q)

def single(yes,one):
    v=int(yes)-int(one)
    return (int(yes),int(yes and one),v)+(max(v,0),)*3

def engine(d,r):
    word=str(r)+str(d)
    @cache
    def full(w,n):
        # w is exactly '', 'r', 'rd' (persistent match).
        if n==0:
            return single(w==word,w.endswith(str(r)))
        u=ZERO
        for i in range(10):
            v=w+str(i)
            state=word if word in v else (str(r) if i==r else '')
            term=single(state==word,i==r) if n==1 else full(state,n-1)
            u=merge(u,term)
        return u
    def summary(a,b):
        out=ZERO
        while a<b:
            if a%10 or a+10>b:
                term=single(word in str(a),a%10==r);a+=1
            else:
                n=1
                while a%10**(n+1)==0 and a+10**(n+1)<=b:n+=1
                p=str(a//10**n)
                s=word if word in p else (str(r) if p.endswith(str(r)) else '')
                term=full(s,n)
                a+=10**n
            out=merge(out,term)
        return out
    return summary,full

def challenge(q,f,w,j,k,c,reset,hit,expecteds):
    d=q-1 or 9;r=8
    x=q*10**31-10**28+(f+1)*10**12;e=x+w;Y=e+10**14
    word=str(r)+str(d)
    assert {i for i in range(1,10) if f'{i}{d}' not in str(x//10**14)}=={8}
    assert {i for i in range(1,10) if f'{i}{d}' not in str(e//10**14)}=={8,7 if q<=6 else 5}
    assert e==(x//10**14+1)*10**14
    summary,full=engine(d,r)
    def count_tape(bit,i):
        s=summary(x,i)
        if bit:return s[:2]
        return i-x-s[0],(i+9-r)//10-(x+9-r)//10-s[1]
    @cache
    def select(bit,n):
        if n==0:return x-1,0
        lo,hi=x,Y
        # Use exact digit blocks to select at the first full block.
        while lo<hi:
            if hi-lo<=100:
                for p in range(lo,hi):
                    if int(word in str(p))==bit:
                        n-=1
                        if not n:return p,count_tape(bit,p+1)[1]
                raise Exception('selection')
            a=(lo+hi)//2
            size=summary(lo,a)[0]
            if not bit:size=a-lo-size
            if size>=n:hi=a
            else:n-=size;lo=a
        raise Exception('rank')
    L=summary(x,x+reset-10)
    assert word in str((x+reset-10)//10)
    assert max(L[3],1)-L[2]<=4
    P=summary(x,x+reset)
    assert P[2]==P[3] and P[2]>1
    # The previous ten forces a reset. Perform 200 direct greedy choices,
    # never using a rank/select operation or an assumed cutoff.
    base=x+reset; a,b=base-2,base-1; z=P[2]+1;seen=set(); m=P[0];contacts=0
    for _ in range(200):
        req=a%10==r
        y=base
        while y in seen or (req and word not in str(y)): y+=1
        seen.add(y);a,b=b,y
        if word in str(y):
            m+=1
            if not req: z+=1;contacts+=1
    at=base+200
    # Direct sufficient condition using c, a single prefix maximum, no gates.
    max_tail=summary(at,e+k)[3]
    score=summary(x,at)[2]
    assert score+max_tail+1<z
    assert summary(x,e)[0]==hit and summary(e,e+c+1)[0]==k
    assert word in str(e+c) and all(word not in str(e+i) for i in range(80+d))
    assert word in str(e+80+d)
    def endpoint(t,wanted):
        # At time t-32 the difference of the two feasible bounds is tiny.
        # Use monotonicity to prove there are no omitted candidates.
        y=t-32
        def F(m):
            return m-select(1,m)[1]-select(0,y-m)[1]
        a,b=wanted-38,wanted+6
        assert F(a)<z-2 and F(b)>z
        options=set()
        for i in range(a+1,b):
            p=z-F(i)
            for u,v in ((0,0),(1,0),(0,1),(1,1)):
                if u+v==p:
                    options.add((i,u,v))
        assert options
        initial=len(options)
        for n in range(y,t):
            nxt=set()
            for i,u,v in options:
                yval=select(u,(i if u else (n-i))+1)[0]
                nxt.add((i+u,v,yval))
            options=nxt if n>=t-2 else {(i,u,int(v%10==r)) for i,u,v in nxt}
            # Last two steps store actual values. Penultimate bit already pending.
        assert len(options)==1,options
        i,aa,bb=options.pop()
        assert i==wanted
        return aa,bb,initial
    s,t,n1=endpoint(w-j,hit)
    assert s%10==r and t%10!=r
    assert (s-x,t-x)==expecteds
    assert select(1,hit+1)[0]==e+80+d
    assert select(0,w-hit)[0]==e-1
    assert select(1,hit+k)[0]==e+c
    a,b,n2=endpoint(w+k,hit+k)
    assert (a,b)==(e-2,e-1) and word not in str(b)
    print(q,'deficit',max(L[3],1)-L[2],'post-reset contacts',contacts,'contact-free slack',z-score-max_tail-1,'initial states',n1,n2,'outputs',w+k)
    return w+k

def splits():
    markers=[1969492939597989,1611412131517181,2622421232527282,3633431323537383,4644541424347484,5655451525357585,6766461626365686,7677471727375787]
    rows=open('splits.txt').read().splitlines()
    total=0
    for i in range(8):
        def nums(j):return list(map(int,re.findall(r'-?\d+',rows[7*i+j])))
        q,d,w,steps,j=nums(0)
        hit=nums(1)[0]
        t,k,c=nums(4)
        reset=nums(3)[0]
        assert q==i+1 and d==(q-1 or 9) and w-j==steps and t==w+k
        total+=challenge(q,markers[i],w,j,k,c,reset,hit,tuple(nums(2)[:2]))
    assert total==115004406131650
    print(total)
splits()
from collections import Counter
hist=Counter()
z0=[];diffs=[];loss=[]
for d in range(1,10):
 for r in range(1,10):
  if r==d:continue
  word=str(r)+str(d)
  summary,full=engine(d,r)
  @cache
  def thresholds(prefix,n):
    if n==1:
     p=full(prefix,1)[3]
     return (4 if prefix==word else -1,[p+1])
    z=p=0;g=-1;kept=[]
    for x in range(10):
     v=prefix+str(x)
     nxt=word if word in v else str(r) if x==r else ''
     gate,V=thresholds(nxt,n-1)
     if gate>=0 and z+gate>=p:g=max(g,z+gate)
     kept.extend(z+t for t in V if z+t>=p)
     block=full(nxt,n-1)
     p=max(p,z+block[3]);z+=block[2]
    assert (z,p)==full(prefix,n)[2:4]
    return g,sorted(kept,reverse=True)[:11]
  for state in ('',str(r),word):
   for k in range(1,13):
    g,V=thresholds(state,k)
    visits=sum(t>g for t in V)
    assert visits<11
    hist[visits]+=1
    if k==12:
     z,p=full(state,k)[2:4]
     z0.append(z);diffs.append(p-z);loss.append(p-g)
print('blocks',sum(hist.values()),'hist',sorted(hist.items()),'gates',min(z0),max(diffs),max(loss))
~~~
