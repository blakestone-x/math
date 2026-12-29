"use strict";
function pop(x){let s=0;while(x){x&=x-1;s++;}return s;}
function fact(n){let r=1n;for(let i=2;i<=n;i++)r*=BigInt(i);return r;}
function key(z,b){return z+":"+b.join(",");}
function formula(n,k){let h=n-k,s=Math.floor(h/2),R=k+s;if(h===0)return fact(n)**2n;if(h%2===0)return fact(h)*BigInt(R+1)*fact(R)**2n/2n;return fact(h)*3n*BigInt(R)*fact(R)**2n;}
let tot={fixtures:0,unsignedFlats:0,signedFlats:0,unsignedCoverEdges:0,reachableUnsigned:0,reachableSigned:0,flags:0};
function run(n,k){const mark=(1<<k)-1,all=(1<<n)-1,unmark=all^mark,R=Math.floor((n+k)/2),h=n-k;
 let states=new Map([[key(0,Array.from({length:n},(_,i)=>1<<i)),{z:0,b:Array.from({length:n},(_,i)=>1<<i),ways:1n}]]);
 let c={unsignedFlats:0,signedFlats:0,unsignedCoverEdges:0,reachableUnsigned:0,reachableSigned:0};
 function active(z,b){return z?b.length:b.filter(x=>pop(x)>1||(x&mark)).length;}
 function accurate(z,b){let r=b.length;if(!r)return true;return active(z,b)===(r>R?n+k-r:r);}
 function membership(z,b){let r=b.length;if(r>R)return !z&&b.every(x=>pop(x)===1||(pop(x)===2&&!(x&mark)));if(active(z,b)!==r)return false;
  let O=(z?pop(z&unmark)%2:0)+b.reduce((s,x)=>s+pop(x&unmark)%2,0);return z?O<=(h%2?1:2):O===h%2;
 }
 for(let level=n;level>=0;level--){
  let nx=new Map;
  for(let {z,b,ways} of states.values()){
   c.unsignedFlats++;let signs=2**(n-pop(z)-b.length);c.signedFlats+=signs;
   if(ways>0n){c.reachableUnsigned++;c.reachableSigned+=signs;}
   if((ways>0n)!==membership(z,b))throw Error("membership "+n+","+k+" "+key(z,b));
   function edge(zz,bb,mult){c.unsignedCoverEdges++;bb.sort((a,b)=>a-b);let kk=key(zz,bb);let q=nx.get(kk);if(!q){q={z:zz,b:bb,ways:0n};nx.set(kk,q);}if(accurate(zz,bb))q.ways+=ways*mult;}
   for(let i=0;i<b.length;i++){
    if(z||pop(b[i])>1||(b[i]&mark))edge(z|b[i],b.filter((_,j)=>j!==i),1n);
    for(let j=i+1;j<b.length;j++)edge(z,b.filter((_,l)=>l!==i&&l!==j).concat(b[i]|b[j]),2n);
   }
  }
  if(level===0){let last=[...states.values()];if(last.length!==1||last[0].ways!==formula(n,k))throw Error("count");tot.flags+=last[0].ways<=BigInt(Number.MAX_SAFE_INTEGER)?Number(last[0].ways):0;}
  states=nx;
 }
 tot.fixtures++;for(let t in c)tot[t]+=c[t];return c;
}
for(let n=2;n<=8;n++)for(let k=0;k<=n;k++)run(n,k);
for(let k of [0,1,4,9])run(9,k);
console.log(JSON.stringify(tot));
