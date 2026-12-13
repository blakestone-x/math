"""Adversarial tests of the signed recursion and damaged certificates."""
from pathlib import Path
from random import Random
from fractions import Fraction
import subprocess
import sys

from data import check, groups, order, payload, tenth, offsets
from ledger import check_batch, direct, report
from signed_cost import signed, witness


def reject(fn,*args):
    try:
        fn(*args)
    except (ValueError,IndexError):
        return
    raise RuntimeError('accepted damaged input')


def small():
    pairs = 0
    # Every candidate in the first four nonempty gaps, all m. Direct sums
    # of up to h old terms are computed independently by adjoining zero.
    for h in range(2,6):
        w = order(h)
        sums = [{0}]
        for _ in range(h):
            sums.append({v+a for v in sums[-1] for a in (0,*w)})
        for m in range(1,h+1):
            forbidden = {(a-b)//m for a in sums[h] for b in sums[h-m]
                         if (a-b)%m==0 and a>b}
            for x in range(w[-1]+1,tenth(h)+1):
                check((x in forbidden)==(signed(w,h,x,m) is not None),h,x,m)
                pairs += 1
        print('checked small gap through target',h,'size',tenth(h)-w[-1]-1)
    print('exact multiplicity comparisons',pairs)


def cuts():
    # Check each coordinate shaved by a real or integer one-copy cut.
    # Reflected boxes exchange the two active sides.
    rnd = Random(913237)
    tally = [0,0,0]
    for _ in range(1500):
        a = [rnd.randrange(8) for i in range(4)]
        b = [v+rnd.randrange(1,9) for v in a]
        v = [[Fraction(rnd.randrange(-25,25),3) for i in a] for h in range(3)]
        budget = [rnd.randrange(1,18) for h in v]
        for s in (1,-1):
            A,B = (a,b) if s==1 else ([-x for x in b],[-x for x in a])
            U = [[s*z for z in row] for row in v]
            hi = [max(col).__ceil__() for col in zip(*U)]
            lo = [min(col).__floor__() for col in zip(*U)]
            I = [i for i in range(4) if B[i]+lo[i]>=0]
            P = sum(max(0,x+y) for x,y in zip(B,hi))
            single = min(budget)
            joint = (sum(hi[i] for i in I)+min(
                      (k-sum(row[i] for i in I)).__floor__() for k,row in zip(budget,U)))
            for mode,t in enumerate([P-single,P-joint]):
                for i in range(4):
                    if t>0 and B[i]+(lo if mode else hi)[i]<=t:
                        continue
                    if t>B[i]-A[i]:
                        continue
                    corner = list(B)
                    corner[i] -= max(t,0)
                    for k,row in zip(budget,U):
                        check(sum(max(0,x+y) for x,y in zip(corner,row))<=k)
                    tally[mode] += 1
            row = [int(e) for e in U[0]]
            t = sum(max(0,x+y) for x,y in zip(B,row))-budget[0]
            if t<=0:
                continue
            for i in range(4):
                if B[i]+row[i]<t or t>B[i]-A[i]:
                    continue
                corner = list(B)
                corner[i] -= t
                check(sum(max(0,x+y) for x,y in zip(corner,row))<=budget[0])
                tally[2] += 1
    check(min(tally)>0)
    print('cut tests, ordinary / joint / integer',*tally)


def corrupt(exe):
    batch = groups()[0]
    data = payload(batch)
    proc = subprocess.run([exe],input=data,capture_output=True,check=True)
    line,d = report(batch,data,proc.stdout,proc.stderr)
    check(not d and batch[-1]==[4,10,12,16])
    check_batch(batch,proc.stdout,proc.stderr,line,d)
    # Remove a row, duplicate a row, forge an endpoint and forge the digest.
    rows = proc.stdout.splitlines(keepends=True)
    for out in (b''.join(rows[1:]),proc.stdout+rows[-1],proc.stdout.replace(b'4967',b'4968',1)):
        reject(check_batch,batch,out,proc.stderr,line,d)
    reject(check_batch,batch,proc.stdout,proc.stderr,line+'0',d)
    reject(check_batch,batch,proc.stdout,proc.stderr,line,{4:2604})
    print('rejected five damaged batch reports')
    def changed(i,v):
        a = data.splitlines()
        row = a[9].split()
        row[i] = str(v).encode()
        a[9] = b' '.join(row)
        return b'\n'.join(a)+b'\n'
    for raw in (data+b'0',changed(0,1),changed(1,2),changed(10,2603),
                changed(11,4),changed(11,9),b'\n'.join(data.splitlines()[:-1])):
        p = subprocess.run([exe],input=raw,capture_output=True)
        check(p.returncode==2,'damaged checker input')
    print('rejected seven malformed inputs including a nonzero relation')
    reject(witness,5,21506,2)
    reject(witness,5,22663,3)
    reject(witness,21,tenth(21),2)
    reject(witness,21,order(21)[-1],2)
    reject(offsets,'h t\n1000 26\n')
    reject(offsets,'h t\n1001 0\n')
    reject(offsets,'h t\n1000 1\n1000 1\n')
    reject(direct,'h x\n5 21506\n')
    reject(direct,'h x\n5 21506\n21 3041326314\n3301 1\n')
    print('rejected nine damaged witnesses or tables')


if __name__=='__main__':
    small()
    cuts()
    corrupt(Path(sys.argv[1]).resolve())
