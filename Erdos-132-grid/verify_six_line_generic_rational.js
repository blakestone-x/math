const c=12960n,T=c+1n,u=T,v=T**6n,A=[0n,1n,1n+u,1n+u+v],L=[1n,u,v,1n+u,u+v,1n+u+v];
let pal=[...L.map(d=>[0n,0n,d*d]),[1n,0n,0n],[0n,1n,0n]];
function gcd(a,b){a=a<0n?-a:a;b=b<0n?-b:b;while(b)[a,b]=[b,a%b];return a}
function norm(r){let d=r.reduce(gcd,0n);if(!d)return r;if(r.find(x=>x)<0n)d=-d;return r.map(x=>x/d)}
function row(B,w){for(let v of B){let j=v.findIndex(x=>x);if(w[j])w=norm(w.map((x,i)=>v[j]*x-w[j]*v[i]));}return w}
function push(B,w){w=norm(row(B,w));let j=w.findIndex(x=>x);if(j<0)return B;if(j>1)return null;
 return [...B.map(v=>norm(v.map((x,i)=>w[j]*x-v[j]*w[i]))),w].sort((a,b)=>a.findIndex(x=>x)-b.findIndex(x=>x))}
function feasible(B){
 let P=pal.map(v=>row(B,v));
 for(let w of P)if(w.every(x=>!x))return false;
 for(let i=0;i<8;i++)for(let j=0;j<i;j++)if(P[i].every((_,k)=>!row(B,pal[i].map((x,k)=>x-pal[j][k]))[k]))return false;
 return true;
}
let profiles=[],M=new Map;
for(let a=0;a<8;a++)for(let b=0;b<8;b++)for(let c=0;c<8;c++)for(let d=0;d<8;d++){
 let s=[a,b,c,d];if(s.some(q=>s.filter(p=>q===p).length>2))continue;
 let B=[];
 for(let j of [2,3]){
   let z=A[j],r=pal[s[j]].map((x,i)=>x+(z-1n)*pal[a][i]-z*pal[b][i]);r[2]+=z*(1n-z);
   B=push(B,r);if(!B)break;
 }
 if(B)profiles.push(B);
 if(B&&feasible(B)){if(B.length!==2)throw Error('nonfull');let k=B.join(':');M.set(k,(M.get(k)||0)+1);}
}
if(profiles.length!==584||M.size!==552||[...M.values()].some(n=>n!==1))throw Error('mismatch');
console.log({profiles:profiles.length,palettes:M.size,maxProfiles:Math.max(...M.values())});
