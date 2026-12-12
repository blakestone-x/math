"""Finite 2,945-bit message codec. See README.md for parameter scope."""
import re
import core as C
import carrier as RS

S=C.S
DTAIL=RS.K+1
MSG=S+DTAIL
N=C.NWORD
BLOCKS=tuple((m.start(),m.group()[:6]) for m in re.finditer(r"[01]{6}\?{4}",C.PATTERN))
USED=BLOCKS[:3*RS.SYMS]
C.check(len(USED)==744,"carrier too small")

def index(tail):
    C.check(1<=len(tail)<=DTAIL and tail.count("0")+tail.count("1")==len(tail),"tail")
    if len(tail)==1:
        return C.BOOK[int(tail)],"0"*RS.K
    return C.BOOK[int(tail[:2],2)+2],("1"+tail[2:]).zfill(RS.K)

def unindex(x,data):
    i=C.BOOK.index(x)
    C.check(len(data)==RS.K,"data length")
    if i<2:
        C.check("1" not in data,"one-bit tail")
        return str(i)
    p=data.find("1")
    C.check(p>=0,"missing length delimiter")
    return C.bits(i-2,2)+data[p+1:]

def frame(message):
    buf=C.bits(message,MSG)
    while len(buf)>S:
        seed,tail=int(buf[:S],2),buf[S:]
        x,data=index(tail)
        out=C.test(x,seed)
        if out.accepted():
            return x,data,"0"+buf[:S]+C.bits(out.label,C.R)+str(out.color)
        buf=C.compress(x,seed)+tail
    return C.TERMINAL,"0"*RS.K,"1"+buf+"0"*(C.R+1)

def undo(x,data,tag):
    C.check(len(tag)==C.RAW and set(tag)<={"0","1"},"tag fields")
    C.check((tag[0]=="1")==(x==C.TERMINAL),"flag")
    buf=tag[1:S+1]+("" if x==C.TERMINAL else unindex(x,data))
    while len(buf)<MSG:
        code,tail=buf[:S-1],buf[S-1:]
        buf=C.bits(C.expand(index(tail)[0],code),S)+tail
    msg=int(buf,2)
    C.check(frame(msg)==(x,data,tag),"invalid frame")
    return msg

def payload(x,data):
    if x==C.TERMINAL:
        return C.WORDS[x]
    word=list(C.WORDS[x])
    blocks="".join(f"{z:012b}" for z in RS.encode(data))
    for i,(p,_) in enumerate(USED):
        word[p+6:p+10]=blocks[4*i:4*i+4]
    return "".join(word)

def encode(message):
    x,data,tag=frame(message)
    return payload(x,data)+"".join(c*C.REP for c in tag)

def read_block(y,p,fixed):
    # At most one occurrence can fit in this 14-letter window. Missing
    # means an arbitrary symbol error, conservatively replaced by zero.
    left=max(0,p-2)
    j=y.find(fixed,left,p+8)
    return int(y[j+6:j+10],2) if j>=0 else 0

def read_carrier(y):
    values=[read_block(y,p,fixed) for p,fixed in USED]
    return [(a<<8)|(b<<4)|c for a,b,c in zip(values[::3],values[1::3],values[2::3])]

def decode(received,verify_radius=True):
    C.check(abs(len(received)-N)<=2 and set(received)<={"0","1"},"received word")
    padded=(received+"00")[:N]
    tag="".join(C.majority(padded[j:j+5]) for j in range(C.N,N,5))
    possible=C.candidates(tag)
    data="0"*RS.K
    if tag[0]=="0":
        possible=C.matches(possible,*C.observe(received))
        data=RS.decode(read_carrier(received))
    C.check(len(possible)==1,"wrong candidate count")
    msg=undo(possible[0],data,tag)
    if verify_radius:
        C.check(C.within(encode(msg),received,2),"outside radius")
    return msg
