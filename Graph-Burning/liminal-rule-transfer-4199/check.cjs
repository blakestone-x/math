'use strict';
const assert=require('node:assert/strict');
const two=(t,cycle=false,mode=1)=>{
const n=t*t,F=(1n<<BigInt(n))-1n,B=Array.from({length:n},(_,i)=>1n<<BigInt(i)), D=B.map(()=>0n), fire=B.map(()=>0n);
function rec(pos,av,c1=-1,c2=-1){
if(!av.length){if(cycle)for(let s=0;s<n;s++)D[(s+c1)%n]|=B[(s+c2)%n];else D[c1]|=B[c2];return;}
for(let j=0;j<av.length;j++){let r=av[j], v=pos+r;
rec(pos+2*r+1,av.filter((_,k)=>k!=j),r==t-1?v:c1,r==t-2?v:c2);
}}
rec(0,Array.from({length:t},(_,i)=>i));
let pc=x=>{let u=0;while(x){x&=x-1n;u++}return u};
let adj=D.slice();
for(let i=0;i<n;i++)for(let j=0;j<n;j++)if(D[i]&B[j])adj[j]|=B[i];
for(let i=0;i<n;i++) for(let j of [i-1,i,i+1]) if(cycle||j>=0&&j<n)fire[i]|=B[(j+n)%n];
const result=[];
for(let k=Math.ceil(n/3);k<=Math.ceil(n/2)+1;k++){
 const h=n-2*k; let allowed=F; for(let i=0;i<n;i++)if(D[i]&&pc(D[i])>h)allowed^=B[i];
 let nodes=0;
 const dfs=(p,s,len)=>{nodes++; if(len>=k){for(let i=0;i<n;i++)if((s&B[i])&&D[i]){let x=pc(fire[i]&~s);if(mode===1&&pc(D[i])+x>h||mode===2&&x>h)return null;}return s;} if(len+pc(p)<k)return null;
 let deg=-1,v=-1;for(let i=0;i<n;i++)if(p&B[i]){let d=pc(p&adj[i]);if(d>deg){v=i;deg=d;}}
 let p2=p^B[v];return dfs(p2&~adj[v],s|B[v],len+1)??((deg>0||mode>0)?dfs(p2,s,len):null);};
 const wit=dfs(allowed,0n,0);result.push([k,h,pc(allowed),nodes,wit==null?null:B.flatMap((b,i)=>b&wit?[i+1]:[])]);
 if(wit==null)break;
}
return result;};
const three=(t,k)=>{
const n=t*t,B=Array.from({length:n},(_,i)=>1n<<BigInt(i)),F=(1n<<BigInt(n))-1n, T=B.map(()=>B.map(()=>0n)); 
function rec(pos,av,cs=[-1,-1,-1]){if(!av.length){T[cs[0]][cs[1]]|=B[cs[2]];return;}for(let j=0;j<av.length;j++){let r=av[j],v=pos+r,ds=cs.slice();if(r>=t-3)ds[t-1-r]=v;rec(pos+2*r+1,av.filter((_,k)=>k!=j),ds);}}
rec(0,Array.from({length:t},(_,i)=>i));
const pc=x=>{let u=0;while(x){x&=x-1n;u++}return u};
const adj=T.map((e,v)=>B.map((_,i)=>e[i]|e.reduce((u,x,j)=>u|(x&B[i]?B[j]:0n),0n)));
const Ms=T.map(row=>B.reduce((u,b,i)=>u|(pc(row[i])<=n-3*k?b:0n),0n));
const vs=[];
let calls=0;
function indep(v,p,rem){calls++;if(rem<=0)return 0n;if(pc(p)<rem)return null;
let d=-1,w=-1;for(let i=0;i<n;i++)if(p&B[i]){let z=pc(p&adj[v][i]);if(z>d){d=z;w=i;}}
if(!d) {let s=0n;for(let j=0;j<n&&rem>0;j++)if(p&B[j]){s|=B[j];rem--;}return s;}
let q=p^B[w],x=indep(v,q&~adj[v][w],rem-1);return x!==null?x|B[w]:indep(v,q,rem);
}
let allowed=0n,A=B.map(()=>F),badset=[];
for(let v=0;v<n;v++){
if(!T[v].some(x=>x)){allowed|=B[v];vs.push([v+1,n]);continue;}
const sol=indep(v,Ms[v]&~B[v],2*k-1);
if(sol!==null){allowed|=B[v];A[v]=Ms[v];badset[v]=sol|B[v];}
vs.push([v+1,pc(Ms[v]),sol!==null]);
}
const get=(v,S)=>{
 if(!badset[v])return (allowed&B[v])?0n:null;
 if(S&~Ms[v])return null;
 let p=Ms[v]&~S;
 for(let i=0;i<n;i++)if(S&B[i]){if(adj[v][i]&S)return null;p&=~adj[v][i];}
 return indep(v,p,2*k-pc(S));
};
const P=B.map((b,v)=>B.reduce((z,c,w)=>z|((b&allowed)&&(c&allowed)&&v!==w&&(get(v,b|c)===null||get(w,b|c)===null)?c:0n),0n));
let firstCalls=0;
const search=(p,S,s)=>{firstCalls++;if(s>=k)return S;if(s+pc(p)<k)return null;
 let d=-1,v=-1;for(let i=0;i<n;i++)if(p&B[i]){let z=pc(p&P[i]);if(z>d){d=z;v=i;}}
 let q=p^B[v],N=S|B[v],ok=true;for(let i=0;i<n;i++)if((N&B[i])&&get(i,N)===null){ok=false;break;}
 const a=ok?search(q&~P[v],N,s+1):null;return a!==null?a:search(q,S,s);};
const W=search(allowed,0n,0);return [pc(allowed),firstCalls,calls,W!==null?B.flatMap((b,i)=>b&W?[i+1]:[]):null];
};
for(const [t,u,b] of [[5,11,12],[6,16,16],[7,20,20],[8,23,24]]) {
 const rows=[two(t,false,1),two(t,false,0)];
 for(const [i,k] of [[0,u],[1,b]]) {
   const a=rows[i]; assert.equal(a.at(-1)[0],k);assert.equal(a.at(-1)[4],null);
   assert.equal(a.at(-2)[0],k-1);assert.equal(a.at(-2)[4].length,k-1);
   console.log({t,k,unburnedOnly:i===0,lowerWitness:a.at(-2)[4],upperNodes:a.at(-1)[3]});
 }
}
let p=three(9,25),q=three(9,26);
assert.equal(p[3]?.length,25);assert.equal(q[3],null);
console.log({t:9,k:26,lower:p,upper:q});
const first=[1,2,3,4,5,6,36,22,24,26,27,28,29,30,31,32,33,34,35,76,77,78,79,80,81];
const certificates=new Map([[36,[1,2,3,4,5,6,7,10,12,14,16,18,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,38,39,40,41,42,43,44,45,46,47,48,49,50,51,54,72,76,77,78,79,80,81]],[22,[1,2,3,4,5,6,8,9,10,11,12,13,14,15,16,17,18,19,20,22,24,25,26,27,28,29,30,31,32,33,34,35,36,37,39,40,42,44,46,48,53,55,57,75,76,77,78,79,80,81]],[24,[1,2,3,4,5,6,7,9,10,11,12,13,14,15,16,17,18,19,20,21,22,24,26,27,28,29,30,31,32,33,34,35,36,37,38,39,42,44,46,48,55,57,59,75,76,77,78,79,80,81]],[26,[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,44,46,48,75,76,77,78,79,80,81]],[27,[1,2,3,4,5,6,9,10,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,45,49,50,54,55,56,58,76,77,78,79,80,81]],[28,[1,2,3,4,5,6,7,10,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,46,48,59,70,75,76,77,78,79,80,81]],[29,[1,2,3,4,5,6,7,9,10,11,12,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,47,72,76,77,78,79,80,81]],[30,[1,2,3,4,5,6,7,10,11,12,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,48,72,75,76,77,78,79,80,81]],[31,[1,2,3,4,5,6,7,9,10,11,12,13,14,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,76,77,78,79,80,81]],[32,[1,2,3,4,5,6,7,10,12,14,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,50,52,72,76,77,78,79,80,81]],[33,[1,2,3,4,5,6,10,15,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,51,53,55,57,59,75,76,77,78,79,80,81]],[34,[1,2,3,4,5,6,7,10,12,13,14,16,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,52,76,77,78,79,80,81]],[35,[1,2,3,4,5,6,7,10,13,14,17,20,21,22,23,24,25,26,27,28,29,30,31,32,33,34,35,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,52,53,76,77,78,79,80,81]]]);
const triple=new Map();
function doTile(a,pos,p) {
 if(!a.length){const [v,w,z]=p;if(!triple.has(v))triple.set(v,new Map());const A=triple.get(v);if(!A.has(w))A.set(w,new Set());A.get(w).add(z);return;}
 for(let i=0;i<a.length;i++){const j=a[i],q=p.slice();if(j>=6)q[8-j]=pos+j;doTile(a.filter((_,k)=>k!==i),pos+2*j+1,q);}
}
doTile(Array.from({length:9},(_,i)=>i),1,[]);
assert.equal(new Set(first).size,25);
let verified=0;
for(const v of first) {
 const opts=triple.get(v);if(!opts)continue;
 const R=new Set(certificates.get(v));
 assert.equal(R.size,50);
 assert([...R].every(x=>x>=1&&x<=81));
 assert(first.every(x=>R.has(x)));
 assert([v-1,v+1].every(x=>first.includes(x)||!R.has(x)));
 for(const [w,D] of opts) if(R.has(w)){
   assert([...D].every(x=>!R.has(x)));
   const F=new Set([v-2,v-1,v,v+1,v+2,w-1,w,w+1].filter(x=>x>=1&&x<=81&&!R.has(x)));
   assert(D.size+F.size<=81-3*25);
   verified++;
 }
}
console.log({t:9,unburnedOnly:26,verifiedSecondChoices:verified});
