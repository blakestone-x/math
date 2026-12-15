#!/usr/bin/env python3
"""Materialize and hash-check the precise sources used in the numerical proof."""
import argparse
import hashlib
from pathlib import Path
from urllib.request import urlopen

BASE_URL = ("https://raw.githubusercontent.com/blakestone-x/math/"
            "4744fd44cfe3f0d00b843439ed2b039df4e3a297/"
            "Erdos-132-convex-lattice/disconnected-actual-selected-eight-orders25-and26-3194/"
            "verify.cpp")
BASE_SHA = "ee8d0896155b1a705c36b7e149cd9b71a1d818b34d0f8d2b75f175a060d72db5"
P9_SHA = "536c5934f36ad38e993d2109b81575f1ba985b9751518e8d39138f3a6cf1c7a5"

def digest(data):
    return hashlib.sha256(data).hexdigest()

def materialize(base):
    if digest(base) != BASE_SHA:
        raise ValueError("The supplied base does not match the immutable 3194 source")
    s=base.decode("utf-8")
    def rep(a,b):
     nonlocal s
     assert s.count(a)==1,a
     s=s.replace(a,b)
    rep('  bool spans(int i,int a,int b)const{\n    if(i==7)return true;',r'''  L spanAngle[N], terminalAngle[N], gammaP9;
  static L angleP9(L z){return 2*z+z*z*z/(3*S*S);}
  void prepareP9(const Box &b,L gamma){
    gammaP9=gamma;
    const L K=min(S,max(L(0),S-up(S*M.hi*M.hi,D.lo*D.lo)));
    L slo[N],shi[N];
    for(int j=0;j<N;j++){
      slo[j]=min(S/2,max(L(0),dn(S*b[j].lo,2*D.hi)));
      shi[j]=min(S/2,up(S*b[j].hi,2*D.lo));
      spanAngle[j]=angleP9(slo[j]);
      terminalAngle[j]=-1;
    }
    for(int j=0;j<TI;j++)if(good>>j&1){
      const L A=shi[j];
      auto small=[=](L z){
        using J=__int128_t;
        const J aa=J(A)*A,bb=J(z)*z,P=aa*bb;
        return J(K)*K*S*S*S*S+16*J(K)*P*S>64*P*(J(S)*S-aa-bb);
      };
      if(A<0||small(S/2))continue;
      L lo=0,hi=S/2;
      if(K)while(hi-lo>1){
        L mid=(lo+hi)/2;
        if(small(mid))lo=mid;
        else hi=mid;
      }
      for(int k=0;k<=7;k++){
        const L z=max(slo[k],lo);
        if(z>shi[k])continue;
        const L ang=angleP9(z);
        if(terminalAngle[j]<0||ang<terminalAngle[j])terminalAngle[j]=ang;
      }
    }
  }
  bool spans(int i,int a,int b,int start,L sum,bool left)const{
    if(i==7){
      const L extra=terminalAngle[left?start:b];
      return extra>=0 && gammaP9+sum+extra<=up(22*S,7);
    }''')
    rep('if(spans(i+1,b,c))return true;', 'if(spans(i+1,b,c,i==1?c:start,sum+spanAngle[c],left))return true;')
    rep('bool sequence(int shape){','bool sequence(int shape,bool left){')
    rep('int a=path[i],h=path[j],d=j-i,m=cap[d];', '''int a=path[i],h=path[j],d=j-i,m=cap[d];
      if(d%2==0 && ((i%2)!=0)==left){
        const int maxRank=6+d/2;
        m&=(1<<(maxRank+1))-1;
      }''')
    rep('return spans(1,0,0);','return spans(1,0,0,0,0,left);')
    rep('if(depth==5)return sequence(j);','if(depth==5)return sequence(j,false)||(j==3&&sequence(j,true));')
    rep('cap[3]=C3;', 'cap[3]=C3&~3;')
    rep('cap[5]=C5;', 'cap[5]=C5&~1;')
    rep('M=b[UI];X=b[xi];D=b[DI];DS.clip(bs[DI]);assert(X.lo>=S);','''M=b[UI];X=b[xi];D=b[DI];DS.clip(bs[DI]);assert(X.lo>=S);
    D.hi=min(D.hi,up(111381473LL*M.hi,100000000));
    if(D.empty())return 3;
    DS.clip(D.sq());
    if(DS.empty())return 3;''')
    rep('if(!path())return 3;','prepareP9(b,gamma);\n    if(!path())return 3;')
    low=s.encode("utf-8")
    if digest(low) != P9_SHA:
        raise ValueError("The patched source is not the exact audited P9 source")
    return low

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--base-file", type=Path,
                        help="offline exact local copy of the immutable 3194 verify.cpp")
    parser.add_argument("--output", type=Path, default=Path("work"))
    args=parser.parse_args()
    if args.base_file is not None:
        base=args.base_file.read_bytes()
    else:
        with urlopen(BASE_URL, timeout=60) as reply:
            base=reply.read()
    low=materialize(base)
    args.output.mkdir(parents=True,exist_ok=True)
    for name,data in (("verify-base.cpp",base),("verify-p9.cpp",low)):
        out=args.output/name
        if out.exists():
            if out.read_bytes()!=data:
                raise ValueError(f"Refusing to replace different bytes in {out}")
        else:
            out.write_bytes(data)
        print(f"{digest(data)}  {name}")

if __name__=="__main__":
    main()
