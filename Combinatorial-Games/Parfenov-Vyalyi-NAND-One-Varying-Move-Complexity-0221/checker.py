#!/usr/bin/env python3
"""Exact supplementary test of the fixed clockwise tape schedules.
A toy parity decider scans the high-counter input (terminator included).
The main theorem is symbolic and relies on a cited prior formal simulation.
"""
from dataclasses import dataclass, replace

DELIM=(2,-1)
BLANK=(3,-1)
def rule(a,b,c):
    sym,head=b
    if sym==2:return DELIM
    if head in (2,3):return b
    if head in (0,1):
        parity=head^sym
        if c==DELIM:return sym,3 if parity==0 else 2
        return sym,-1
    if a[1] in (0,1):
        # A running head moves right whenever its destination is a work site.
        return sym,a[1]^a[0]
    return b
def stepword(word):
    return [rule(word[j-1],word[j],word[(j+1)%len(word)]) for j in range(len(word))]
def accept(word):
    return int(any(q==3 for s,q in word))
def initword(n,v):
    return [DELIM]+[((v>>(j-1))&1,0 if j==1 else -1) for j in range(1,n)]
def canonical(word):
    assert word.count(DELIM)==1
    j=word.index(DELIM)
    return word[j:]+word[:j]

@dataclass
class Tape:
    marker:bool=False
    lo:int=0
    hi:int=0
    A:tuple=BLANK
    B:tuple=BLANK

class Clockwise:
    def __init__(self,n,c=1,mode=4):
        self.n=n;self.base=1<<c;self.mode=mode
        self.tape=[Tape() for _ in range(n)]
        self.control="zero";self.first=1;self.reset=0;self.carry=0
        self.first_site=0;self.pair=(BLANK,BLANK);self.acc=0;self.output=0
        self.initpar=0
    def step(self,t):
        j=t%self.n;cell=self.tape[j]
        if self.control=="zero":
            assert t==0 and not cell.marker
            cell.marker=True;cell.A=DELIM;self.control="init";self.first_site=1
            return
        if self.control=="init" and not cell.marker:
            if self.mode==3:
                cell.A=(self.initpar,0 if self.first_site else -1)
                self.initpar^=1
            self.first_site=0
            return
        if cell.marker:
            # Finish previous lap and begin new lap at this SAME marker step.
            if self.control=="init":
                self.control="low" if self.mode==4 else "buffer"
                self.carry=1
            elif self.control=="commit":
                self.output=self.acc
                self.first=0;self.control="low" if self.mode==4 else "buffer"
                self.carry=1
            elif self.control=="low":
                self.reset=int(self.first or self.carry)
                self.control="high";self.carry=int(self.reset and not self.first)
                self.first_site=1
                if self.reset:cell.A=DELIM
            elif self.control in ("high","buffer"):
                self.control="compute"
            elif self.control=="compute":
                self.control="commit";self.acc=0
            else:raise AssertionError(self.control)
        if self.control=="low":
            if not cell.marker and not self.first:
                z=cell.lo+self.carry;cell.lo=z%self.base;self.carry=int(z==self.base)
        elif self.control in ("high","buffer"):
            if not cell.marker and self.control=="high":
                z=cell.hi+self.carry;cell.hi=z%2;self.carry=int(z==2)
                if self.reset:cell.A=(cell.hi,0 if self.first_site else -1)
                self.first_site=0
            self.pair=(self.pair[1],cell.A)
        elif self.control=="compute":
            a,b=self.pair
            cell.B=b if self.mode==4 and self.reset else rule(a,b,cell.A)
            self.pair=(b,cell.A)
        elif self.control=="commit":
            cell.A=cell.B;self.acc=int(self.acc or cell.B[1]==3)
        else:raise AssertionError(self.control)

def test_four():
    ticks=checks=queries=0
    for n in range(3,7):
        for c in (1,2) if n<=4 else (1,):
            J=c*(n-1);H=1<<(n-1);L=1<<J
            C=Clockwise(n,c,4);reference=None
            loops=L*H+2 # includes full combined-counter wrap and next interval
            for t in range(n+4*n*loops+1):
                C.step(t);ticks+=1
                if t>n and (t-n)%(4*n)==0:
                    r=(t-n)//(4*n)
                    low=sum(C.tape[j].lo<<(c*(j-1)) for j in range(1,n))
                    high=sum(C.tape[j].hi<<(j-1) for j in range(1,n))
                    assert high*L+low==(r-1)%(H*L)
                    if low==0:reference=initword(n,high)
                    else:reference=stepword(reference)
                    assert canonical([z.A for z in C.tape])==reference
                    assert C.output==accept(reference)
                    if low==L-1 and high:
                        # Last one is terminator: parity of padded word even
                        # iff prefix before terminator had odd parity.
                        assert C.output==int(high.bit_count()%2==0)
                        queries+=1
                    checks+=1
            print("four laps n",n,"digit width",c,"macrosteps",loops)
    print("four-lap transitions",ticks,"macrostep checks",checks,"padded word queries",queries)

def test_three():
    ticks=checks=0
    for n in range(3,17):
        C=Clockwise(n,mode=3)
        reference=[DELIM]+[((j-1)%2,0 if j==1 else -1) for j in range(1,n)]
        T=2*n+3
        for t in range(n+3*n*T+1):
            C.step(t);ticks+=1
            if t>n and (t-n)%(3*n)==0:
                reference=stepword(reference)
                assert canonical([z.A for z in C.tape])==reference
                assert C.output==accept(reference)
                checks+=1
    print("three-lap transitions",ticks,"simulated step checks",checks)

test_four();test_three()
print("CIRCULAR ONE-MOVE SCHEDULE EXACT REGRESSION PASS")

