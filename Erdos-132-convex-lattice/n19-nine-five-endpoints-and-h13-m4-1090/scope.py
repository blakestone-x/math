"""Check the exact partition against the published scopes; U numbers are Python census indices."""
import json, re, subprocess, sys
from pathlib import Path
from collections import Counter
P=Path(__file__).parent.resolve()
def check(h):
    sys.path.insert(0,str(P/f'h{h}'))
    from generate import solve
    from contact import cap
    from base_contact import cap as base
    rows=solve(3)
    pre={14:{5,6,7,8,23,31,48,53,68,71,86,101,131,132,144,147},15:{4,5,6,22,27,44,47,64,105}}[h]
    split=Counter()
    for i,U in enumerate(rows):
        V=set(sum(U,()))
        if len(V)!=5:continue
        assert sorted(sum(v in e for e in U) for v in V)==[1,1,1,1,2]
        a=sum((v+1)%h in V for v in V)
        k='earlier' if (a<=1 if h==14 else a==0) else '1088' if a>=2 and cap(U)[0]<base(U)[0] else 'new'
        assert (k=='1088')==(i in pre)
        split[k]+=1
        print(h,i,k,U,flush=True)
    assert split=={14:{'earlier':59,'1088':16,'new':12},15:{'earlier':13,'1088':9,'new':33}}[h]
    receipt=(P/f'h{h}'/'forward.txt').read_text()
    actual={int(i) for i in re.findall(r'^PASS u(\d+):',receipt,re.M)}
    assert actual=={i for i,U in enumerate(rows) if len(V:=set(sum(U,())))==5
                    and ((sum((v+1)%h in V for v in V)>=2 and cap(U)[0]==base(U)[0])
                         or (h==15 and sum((v+1)%h in V for v in V)==1))}
    print('PASS',h,dict(split))
check(int(sys.argv[1]))
