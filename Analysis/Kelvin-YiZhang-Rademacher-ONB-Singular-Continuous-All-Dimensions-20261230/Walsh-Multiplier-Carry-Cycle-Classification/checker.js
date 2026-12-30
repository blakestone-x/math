"use strict";
function need(x){if(!x)throw Error("mismatch")}
let counts={multipliers:0,states:0,reachable:0,orthogonalFamilies:0,finiteInversions:0,explicitFamilies:0};
function good(B,t){
 if(!(t&1))return false;
 const C=Math.floor((t-1)/(B-1)),state=new Uint8Array(C+1);state[0]=2;let ok=true;
 for(let z=1;z<=C;z++){let c=z,path=[];while(!state[c]){state[c]=1;path.push(c);c=Math.floor((c+t*(c&1))/B);need(c<=C)}let v=state[c]===2?2:3;if(v===3)ok=false;for(let x of path)state[x]=v;}
 counts.states+=C+1;return ok;
}
function reachGood(B,t){
 if(!(t&1))return false;
 let q=[0],seen=new Set(q),ok=true;
 for(let i=0;i<q.length;i++)for(let a of [0,1]){let z=Math.floor((q[i]+t*a)/B);if(!seen.has(z)){seen.add(z);q.push(z)}}
 counts.reachable+=q.length;
 for(let c of q){let vis=new Set();while(c&&!vis.has(c)){vis.add(c);c=Math.floor((c+t*(c&1))/B)}if(c)ok=false;}
 return ok;
}
function digits(B,w){let a=0n,i=1n;for(let x=w;x;x>>=1){if(x&1)a+=i;i*=BigInt(B)}return a}
function project(B,x){let out=0n,i=1n,b=BigInt(B);while(x){if(x&1n)out+=i;i*=2n;x/=b}return out}
function decode(B,t,w){let c=0,a=0n,i=1n,x=w;while(x){let bit=(x&1)^(c&1);if(bit)a+=i;c=Math.floor((c+t*bit)/B);i*=BigInt(B);x>>=1;}let seen=new Set();while(c){if(seen.has(c))return null;seen.add(c);let bit=c&1;if(bit)a+=i;c=Math.floor((c+t*bit)/B);i*=BigInt(B)}return a}
for(let m=1;m<=8;m++){let B=2**m;for(let t=1;t<=1023;t++){let g=good(B,t);need(g===reachGood(B,t));counts.multipliers++;if(!(t&1))continue;let set=new Set();for(let w=0;w<64;w++){let y=project(B,BigInt(t)*digits(B,w));need(!set.has(y));set.add(y);if(g){let a=decode(B,t,w);need(a!==null&&project(B,BigInt(t)*a)===BigInt(w));counts.finiteInversions++;}}counts.orthogonalFamilies++;}}
for(let m=2;m<=4;m++){let B=2**m;for(let r=1;r<=3;r++)for(let c=2;c<=B-2;c+=2)for(let s=1;s<B;s+=2){let z=c*B**r;need(good(B,z-s)===(c>s));need(good(B,z+s)===(c+s<B));counts.explicitFamilies+=2;}}
console.log(JSON.stringify(counts));
