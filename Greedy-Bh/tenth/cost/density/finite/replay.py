"""Replay all finite certificates or the selected portions."""
import argparse
from collections import Counter
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess

from population import (HERE, START, COMPLETE, STOP, CASES, lookup, tables,
                        compile_cpp,direct_input,direct_orders,direct_line)
from model import (S, build, check, payload, base, order, cost, tenth)
from residual import report
from signed_cost import witness
from data import TRIPLES

def audit():
    early,region=tables()
    for line in (HERE/'direct.txt').read_text().splitlines():
        h,v,examples=direct_line(line)
        if h<=21:
            check(v+int(h in TRIPLES)==len(examples))
            if h in TRIPLES:check(TRIPLES[h] in examples)
            for x in examples:
                m=3 if TRIPLES.get(h)==x else 2
                row=witness(h,x,m)
                if h in TRIPLES:print('witness',h,x,m,*row)
    check(all(4*order(h)[7]<order(h)[8]<10**33 for h in range(12,STOP)))
    vals={h:lookup(h) for h in range(1,STOP)}
    for h,v in vals.items():
        if v is not None:
            check(0<=v<tenth(h) and (v>0)==(cost(h)>=2))
        else:
            check(h%30 not in S and 122<=h<COMPLETE and cost(h)==2)
        if h>=START and v is not None:check(v>=region[h])
    prefix=sum(vals[h] for h in range(1,122))
    print('prefix through 121',prefix)
    for r in sorted(S):
        rows=[h for h in vals if h%30==r and vals[h]]
        print('zero class',r,'nonzero orders',len(rows),'last',rows[-1],
              'last count',vals[rows[-1]],'sum',sum(vals[h] for h in rows))
    print('all zero classes',sum(vals[h] for h in vals if h%30 in S))
    print('finite exact',sum(v is not None for v in vals.values()),
          'uncalculated',sum(v is None for v in vals.values()))
    print('range',COMPLETE,STOP-1,'sum',sum(vals[h] for h in range(COMPLETE,STOP)))
    for h in (5,21,421,4123,4124,6000,23323,23324,53323,53324):
        print(h,lookup(h))

def cones():
    from chambers import Chamber, bits, cone
    from poly import count
    _,region=tables()
    for n in (8,9):
        c=Chamber(n,reverse=True)
        for h in (4000,4123,4124,6000,8024,14000,23323):
            b=base(h)[-2 if n==9 else -1]
            mask=c.all
            for q,_,u,v in c.tests:
                mask&=~(v if sum(x*y for x,y in zip(q,b))>0 else u)
            val=0
            for i in bits(mask):
                I,d,D=c.bases[i]
                val+=cone(d,D,tuple(b[k] for k in I),73)
            check(val==count(h)[9-n] and sum(count(h))==region[h])
            print('rational reverse',n,h,val)

def match(name,text):
    check((HERE/name).read_bytes()==text.encode('ascii'),'mismatch',name)
    print('verified',name,flush=True)

def captured(function,*args):
    stream=StringIO()
    with redirect_stdout(stream):
        result=function(*args)
    return result,stream.getvalue()

def main():
    parser=argparse.ArgumentParser()
    parser.add_argument('parts',nargs='*',help='audit direct example cover region cones')
    args=parser.parse_args()
    allparts=('audit','direct','example','cover','region','cones')
    parts=args.parts or allparts
    check(set(parts)<=set(allparts))
    with TemporaryDirectory() as tmp:
        if 'audit' in parts:match('audit.txt',captured(audit)[1])
        if 'direct' in parts:
            exe=compile_cpp('canonical',tmp)
            out=subprocess.check_output([exe],input=direct_input(direct_orders()))
            match('direct.txt',out.decode())
        if 'example' in parts or 'cover' in parts:
            exe=compile_cpp('cover',tmp)
            batches,txt=captured(build)
            txt+=''.join(f'group {name} {width} {len(rows)}\n'
                         for (name,width),rows in sorted(batches.items()))
            match('geometry.txt',txt)
            if 'example' in parts:
                early,region=tables()
                text=''
                for h in CASES:
                    n,txt=captured(report,h,exe,region[h])
                    check(n==early[h]);text+=txt
                match('example.txt',text)
            if 'cover' in parts:
                text=''
                for (name,width),rows in sorted(batches.items()):
                    text+='batch '+name+'\n'
                    text+=subprocess.check_output([exe,str(width)],input=payload(rows)).decode()
                    print('finished',name,flush=True)
                match('coverage.txt',text)
        if 'region' in parts:
            from poly import count
            text=''.join(f'{h} {v} {w}\n' for h in range(STOP-1,START-1,-1)
                         if h%30 not in S for v,w in (count(h),))
            match('region.txt',text)
        if 'cones' in parts:match('cones.txt',captured(cones)[1])

if __name__=='__main__':main()
