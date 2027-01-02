"use strict";
function run(n){
const es=[], ix=Array.from({length:n},()=>Array(n).fill(-1));
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++){ix[i][j]=ix[j][i]=es.length;es.push([i,j])}
const lim=1<<es.length, ts=[];
for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let k=j+1;k<n;k++)ts.push([ix[i][j],ix[i][k],ix[j][k]]);
const bit=(g,i,j)=>(g>>>ix[i][j])&1;
function sig(g){let s=0;for(let t=0;t<ts.length;t++){const [i,j,k]=ts[t];if(((g>>>i)&1)+((g>>>j)&1)+((g>>>k)&1)>=2)s|=1<<t}return s}
function good(g,S){let a=0,b=0, ds=[];for(const u of S){let d=0;for(const v of S)if(v!==u)d+=bit(g,u,v);a=Math.max(a,d);b=Math.max(b,S.length-1-d);ds.push(d)}if(a<=1)return "M";if(b<=1)return "A";if(S.length===4&&ds.sort().join(",")==="1,1,2,2")return "P";return ""}
function closure(g,u,v){let S=[u,v], used=(1<<u)|(1<<v);for(let change=true;change;){change=false;for(let z=0;z<n;z++)if(!(used>>z&1)){const a=bit(g,z,S[0]);if(S.some(w=>bit(g,z,w)!==a)){used|=1<<z;S.push(z);change=true}}}return S}
function modules(g){let adj=Array(n).fill(0);for(const [u,v] of es){let S=closure(g,u,v);if(good(g,S)){adj[u]|=1<<v;adj[v]|=1<<u}}
let seen=0, out=[];for(let u=0;u<n;u++)if(!(seen>>u&1)){let S=[u];seen|=1<<u;for(let i=0;i<S.length;i++)for(let v=0;v<n;v++)if((adj[S[i]]>>v&1)&&!(seen>>v&1)){seen|=1<<v;S.push(v)}if(S.length>1){const typ=good(g,S);if(!typ)throw Error("bad component");out.push([S,typ])}}return out}
const tel=[1,1];for(let i=2;i<=n;i++)tel.push(tel[i-1]+(i-1)*tel[i-2]);
const map=new Map();for(let g=0;g<lim;g++){const s=sig(g);let rec=map.get(s);if(!rec)map.set(s,rec={count:0,or:0,and:lim-1,ms:[]});rec.count++;rec.or|=g;rec.and&=g;if(n<=5)rec.ms.push(g)}
let checked=0,maxfiber=0,generated=0;for(let g=0;g<lim;g++){
const ms=modules(g),rec=map.get(sig(g));let count=1,variable=0,choices=[g];for(const [S,t] of ms){count*=t==="P"?2:tel[S.length];let inds=[];for(let i=0;i<S.length;i++)for(let j=i+1;j<S.length;j++)inds.push(ix[S[i]][S[j]]);let mask=inds.reduce((s,i)=>s|1<<i,0);
let opt=[];for(let k=0;k<(1<<inds.length);k++){if(t!=="P"){if(n>5)break;let deg=Array(n).fill(0),m=0;for(let i=0;i<inds.length;i++)if(k>>i&1){let [u,v]=es[inds[i]];deg[u]++;deg[v]++;m|=1<<inds[i]}if(Math.max(...deg)<=1)opt.push(t==="M"?m:mask^m)}else{let m=0;for(let i=0;i<inds.length;i++)if(k>>i&1)m|=1<<inds[i];const h=(g&~mask)|m;if(sig(h)===sig(g))opt.push(m)}}
if(t==="P"){if(opt.length!==2)throw Error("P count");variable|=opt[0]^opt[1]}else variable|=mask;
if(n<=5)choices=choices.flatMap(h=>opt.map(x=>(h&~mask)|x));
}
if(count!==rec.count||variable!==(rec.or^rec.and))throw Error("factor/forced mismatch n="+n+" graph="+g);
if(n<=5){choices.sort((a,b)=>a-b);if(choices.join(",")!==rec.ms.join(","))throw Error("full masks mismatch");generated+=choices.length}
checked++;maxfiber=Math.max(maxfiber,count)
}
console.log(JSON.stringify({n,graphs:checked,signatures:map.size,maxfiber,generated}));
}
for(let n=0;n<=6;n++)run(n);