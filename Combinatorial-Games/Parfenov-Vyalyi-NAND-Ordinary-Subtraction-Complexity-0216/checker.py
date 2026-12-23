#!/usr/bin/env python3
"""Supplementary exact regressions for the analytic complexity construction.
The toy CA tests a parity-decider track with actual radius-one updates.
The modular NOR test is an ordinary-wall recurrence, not a seeded simulation.
Neither finite test is used as an asymptotic complexity proof.
"""
from dataclasses import dataclass, replace
from functools import reduce
from math import gcd

# Tiny deterministic machine: accept iff an odd number of input bits are one.
# Empty state is -1; running parity states 0,1; absorbing reject/accept 2,3.
EMPTY=(-1,-1)
BLANK=2
BOUND=3
def transition(sym,q):
    if q in (2,3): return sym,q,0
    if sym==BLANK: return sym,2+q,0
    assert sym in (0,1) and q in (0,1)
    return sym,q^sym,1

def tm_local(left,center,right):
    sym,q=center
    if sym==BOUND: return center
    if q!=-1:
        written,newq,move=transition(sym,q)
        return written,newq if move==0 else -1
    for source,arrived in ((left,1),(right,-1)):
        a,h=source
        if h!=-1:
            _,newq,move=transition(a,h)
            if move==arrived: return sym,newq
    return center

@dataclass(frozen=True)
class Head:
    phase:int
    first:int
    reset:int
    carry:int
    accept:int

@dataclass(frozen=True)
class Cell:
    end:int # -1 left, +1 right, 0 interior
    first_site:bool
    low_zone:bool
    high_zone:bool
    lo:int
    hi:int
    A:tuple
    B:tuple
    head:object
    out:int

def setup(m,L,W):
    tape=[]
    for j in range(W):
        end=-1 if j==0 else 1 if j==W-1 else 0
        sym=BOUND if end else BLANK
        tape.append(Cell(end,j==1,1<=j<=L,1<=j<=m,0,0,(sym,-1),(sym,-1),Head(1,1,0,1,0) if j==0 else None,0))
    return tape

def head_action(c):
    """Destination delta and outgoing head state use SOURCE state only."""
    h=c.head
    if h is None:return None
    direction=1 if h.phase%2 else -1
    if c.end==direction:
        if h.phase==1: return 0,replace(h,phase=2,reset=1 if h.first else h.carry)
        if h.phase==2: return 0,replace(h,phase=3,carry=int(h.reset and not h.first))
        if h.phase==3: return 0,replace(h,phase=4,accept=0)
        return 0,Head(1,0,0,1,0)
    if c.end==0:
        if h.phase==1 and not h.first and c.low_zone:
            h=replace(h,carry=c.lo*h.carry)
        elif h.phase==3 and c.high_zone:
            h=replace(h,carry=c.hi*h.carry)
        elif h.phase==4:
            h=replace(h,accept=int(h.accept or c.B[1]==3))
    return direction,h

def local_cell(left,cur,right):
    h=cur.head
    lo,hi,A,B,output=cur.lo,cur.hi,cur.A,cur.B,cur.out
    if h is not None:
        if cur.end==0:
            if h.phase==1 and not h.first and cur.low_zone:lo^=h.carry
            elif h.phase==3:
                if cur.high_zone:hi^=h.carry
                if h.reset:
                    B=(hi if cur.high_zone else BLANK,0 if cur.first_site else -1)
                else:
                    B=tm_local(left.A,cur.A,right.A)
            elif h.phase==4:A=cur.B
        elif cur.end==-1 and h.phase==4:
            output=h.accept
    incoming=[]
    # The head action on a neighbor never reads its neighbors.
    for source,needed in ((left,1),(cur,0),(right,-1)):
        if source is None:continue
        res=head_action(source)
        if res is not None and res[0]==needed:incoming.append(res[1])
    assert len(incoming)<=1
    return replace(cur,lo=lo,hi=hi,A=A,B=B,head=incoming[0] if incoming else None,out=output)

def ca_step(tape):
    return [local_cell(tape[j-1] if j else None,c,tape[j+1] if j+1<len(tape) else None) for j,c in enumerate(tape)]

def check_sweeps():
    ticks=checks=queries=0
    for m in range(1,5):
        L=(m+2).bit_length() # 2^L-1 >= m+1 machine steps
        W=max(m,L)+3
        K=4*W
        tape=setup(m,L,W)
        loops=2**(L+m)+2
        for r in range(1,loops+1):
            for _ in range(K):
                tape=ca_step(tape)
                assert sum(c.head is not None for c in tape)==1
                ticks+=1;checks+=W
            assert tape[0].head is not None and tape[0].head.phase==1 and tape[0].head.first==0
            low=sum(tape[j+1].lo<<j for j in range(L))
            high=sum(tape[j+1].hi<<j for j in range(m))
            assert low+(high<<L)==(r-1)%(1<<(L+m))
            if r<=(1<<(L+m)) and low==(1<<L)-1:
                assert tape[0].out==high.bit_count()%2
                queries+=1
            assert sum(c.A[1]!=-1 for c in tape)==1
        print("sweeps m",m,"L",L,"W",W,"macrosteps",loops)
    print("CA ticks",ticks,"local updates",checks,"queried inputs",queries)

# Compact computational mask only for regression, the proof uses an explicit
# powers-of-four mask of arbitrary fixed size.
R=527
C=(0,1,4)
labels=("I","J","X","M","U","V","T","W","Q","Z","state")
D=dict(zip(labels,(10,18,34,53,76,104,130,166,240,338,378)))
A=set(C)|set(D.values())
diff=[(a-b)%R for a in A for b in A if a!=b]
assert len(diff)==len(set(diff))==182
protected={0}|set(diff)
F=set()
for r in set(range(R))-A:
    f=next(r-c for c in C if c<r and r-c not in protected)
    F.add(f)
assert all((f+c)%R not in A for f in F for c in C)

def rules(width,marker,lag):
    wires={
      "I":[(0,1)],             # first-cell impulse
      "J":[(0,width)],         # first-row indicator
      "X":[("I",marker)],      # negated marker pulse
      "M":[("X",0)],          # explicit marker copy
      "U":[("state",lag)],    # negated predecessor state
      "V":[("J",0)],
      "T":[("V",0),("X",0)],  # J AND M
      "W":[("U",0)],          # predecessor state
      "Q":[("J",0),("W",0)],  # non-first row AND NOT predecessor
      "Z":[("T",0),("Q",0)],
      "state":[("Z",0)]
    }
    pairs=[];taps=[]
    for name,edges in wires.items():
        d=D[name]
        for src,h in edges:
            u=src if isinstance(src,int) else D[src]
            assert d!=u and h>=0 and (h>0 or u<d)
            taps.append(h*R+d-u);pairs.append((d,u))
    assert len(pairs)==len(set(pairs))==len(set(taps))
    assert not (F&set(taps))
    S=F|set(taps)
    # Exact isolation check including the varying long taps.
    for d in A:
        got={(d-s)%R for s in S if (d-s)%R in A}
        exp={u for v,u in pairs if v==d}
        assert got==exp
    return sorted(S)

def play(S,N,misere=False):
    # Misere can be evaluated directly as terminal N (P=0) and ordinary
    # NOR at all other indices; author checks it against normal shift.
    buf=bytearray(N+max(S))
    ps=bytearray(N)
    start=min(S) if misere else 0
    for n in range(start,N):
        if not buf[n]:
            ps[n]=1
            for s in S:buf[n+s]=1
    return ps

def check_embedding():
    tot=0;cases=0;card=None
    for width in range(3,10):
        for marker in (1,width-1):
            for lag in (width-1,width,width+1):
                S=rules(width,marker,lag)
                if card is None:card=len(S)
                assert len(S)==card
                cells=3*width+4
                P=play(S,R*cells)
                M=play(S,R*cells+min(S),True)
                assert M[:min(S)]==bytearray(min(S)) and M[min(S):]==P
                states=[]
                for i in range(cells):
                    j=int(i<width);pulse=int(i==marker)
                    prev=states[i-lag] if i>=lag else 0
                    state=pulse if j else 1-prev
                    expected=bytearray(R)
                    for c in C:expected[c]=1
                    for lab,bit in zip(labels,(int(i==0),j,1-pulse,pulse,1-prev,1-j,j*pulse,prev,(1-j)*(1-prev),1-state,state)):
                        expected[D[lab]]=bit
                    assert P[i*R:(i+1)*R]==expected,(width,marker,lag,i)
                    states.append(state)
                tot+=R*cells;cases+=1
    print("ordinary embedding cases",cases,"constant moves",card,"normal and shifted misere outcomes each",tot)

check_sweeps()
check_embedding()
print("SWEEP TIMING, MODULAR NOR AND MISERE REGRESSION PASS")

