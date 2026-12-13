"""Negative controls for the exact count and coverage inputs."""
import subprocess
from calculator import parse, corrections, population, formal, check

def reject(fn):
    try:
        fn()
    except (ArithmeticError, ValueError):
        return
    raise ArithmeticError('damaged certificate accepted')

def tests(blob,source,exe):
    rows=blob.splitlines(keepends=True)
    check(rows[-1]==b'53323 0 1077\n')
    for bad in [rows[:-1],rows+[rows[-1]],rows[:-1]+[b'53323 0 1076\n'],
                rows[:-1]+[b'53323 1 1076\n'],rows[:1]+rows[2:]]:
        reject(lambda:parse(b''.join(bad)))
    reject(lambda:population(23323))
    print('5 altered or missing correction rows rejected, lower range enforced')
    lines=source.splitlines(keepends=True)
    check(len(lines)==2531)
    def alter(i,j,v):
        fields=lines[i].split()
        fields[j]=str(v).encode()
        return lines[:i]+[b' '.join(fields)+b'\n']+lines[i+1:]
    for bad in [lines[:-1],lines+[b'0\n'],alter(9,7,2),alter(0,0,288001),
                alter(31,2,10**8),alter(32,0,0)]:
        p=subprocess.run([str(exe)],input=b''.join(bad),capture_output=True)
        check(p.returncode==1 and p.stderr==b'cover failed\n')
    print('6 invalid coverage inputs rejected')
    edits=corrections()
    for h in (34796,36638,37373,52917,53023,53323,53324,56323):
        a,b=edits.get(h,(0,0))
        check(population(h)-formal(h)==a+b)
        print('order',h,'actual minus formal',a+b)
    check(all(sum(edits[h])==-1 for h in (34796,36638,37373)))
    check(max(h for h,z in edits.items() if sum(z))==53323)
