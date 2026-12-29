function make(j,r){
 const k=j+r,L=4*k;
 const C=[0n];for(let i=0;i<L;i++)C.push(1n<<BigInt(i));for(let i=0;i<L;i++)C.push((1n<<BigInt(i))|(1n<<BigInt((i+1)%L)));
 let orig=C;for(let d=0;d<j-2;d++){const x=1n<<BigInt(L+2*d),y=x<<1n;orig=orig.flatMap(z=>[z,z|x,z|y])}orig=orig.filter(x=>x);const pc=x=>{let n=0;while(x){x&=x-1n;n++}return n};orig.sort((a,b)=>pc(a)-pc(b)||(a<b?-1:1));let idx=new Map(orig.map((x,i)=>[x,i]));let chains=[],S=[];
 for(let i=0;i<orig.length;i++){let f=orig[i],c=[[i]];for(let u=(f-1n)&f;u;u=(u-1n)&f){let v=idx.get(u);for(const z of chains[v])c.push([...z,i])}chains.push(c);S.push(...c)}
 let A=Array.from({length:2*k},(_,i)=>idx.get(1n<<BigInt(2*i))),O=[[]];for(let i=0;i<k;i++)O=O.flatMap(z=>[z,[...z,A[2*i]],[...z,A[2*i+1]]]);O=O.filter(x=>x.length);
 const key=x=>x.slice().sort((a,b)=>a-b).join(',');const D=[...new Map([...S,...O].map(x=>[key(x),x.slice().sort((a,b)=>a-b)])).values()];
 // exact no outside vertex adjacent to two A in S, connectivity complement.
 let SA=Array.from({length:orig.length},()=>new Set());for(const [u,v] of S.filter(x=>x.length===2)){SA[u].add(v);SA[v].add(u)}for(let i=0;i<A.length;i++)for(let h=0;h<i;h++){if(SA[A[i]].has(A[h])||[...SA[A[i]]].some(x=>SA[A[h]].has(x)))throw Error('distance')}
 let DA=Array.from({length:orig.length},()=>new Set());for(const [u,v] of D.filter(x=>x.length===2)){DA[u].add(v);DA[v].add(u)}let vis=new Set([0]),stack=[0];while(stack.length){let u=stack.pop();for(let v=0;v<orig.length;v++)if(v!==u&&!DA[u].has(v)&&!vis.has(v)){vis.add(v);stack.push(v)}}if(vis.size!==orig.length)throw Error('not connected');
 return {j,r,k,n:orig.length,A,D,S,O};
}
function hom(D,W,maxd){let levels=Array.from({length:maxd+2},()=>[]);for(let f of D)if(f.length<=maxd+2&&f.every(x=>W[x]))levels[f.length-1].push(f);
 const key=x=>x.join(',');let ranks=Array(maxd+2).fill(0);for(let d=1;d<ranks.length;d++){let idx=new Map(levels[d-1].map((f,i)=>[key(f),i])),basis=new Map();for(const f of levels[d]){let col=0n;for(let a=0;a<f.length;a++){let x=idx.get(key(f.filter((_,b)=>b!==a)));if(x===undefined)throw Error('boundary missing');col^=1n<<BigInt(x);}while(col){let p=col.toString(2).length-1;if(!basis.has(p)){basis.set(p,col);break}col^=basis.get(p)}}ranks[d]=basis.size}
 return levels.map((x,d)=>x.length-ranks[d]-(ranks[d+1]??0)-(d===0&&x.length?1:0))}
let seed=17;const rand=()=>((seed=(Math.imul(seed,1664525)+1013904223)>>>0)/2**32);
let checks=0,tests=0,stats=[];
for(let j=3;j<=4;j++)for(let r=1;r<=3;r++){let {k,n,A,D,S,O}=make(j,r),outside=Array.from({length:n},(_,i)=>i).filter(i=>!A.includes(i));let WW=[Array(n).fill(true)];for(let s=j;s<=k;s++){for(let extra of [0,Math.floor(outside.length/2),outside.length]){let W=Array(n).fill(false);for(let u of A.slice(0,2*s))W[u]=true;for(let u of outside.slice(0,extra))W[u]=true;WW.push(W)}}for(let l=0;l<12;l++)WW.push(Array.from({length:n},()=>rand()<.6));for(let x of [A[0],outside[0]]){let W=Array(n).fill(true);W[x]=false;WW.push(W)}
 for(let W of WW){let h=hom(D,W,k-1);let all=W.every(Boolean),p=0,single=false;for(let i=0;i<k;i++){let t=Number(W[A[2*i]])+Number(W[A[2*i+1]]);if(t===2)p++;if(t===1)single=true;}for(let s=j;s<=k;s++){let expect=Number(all&&s===j)+Number(!single&&s===p);if(h[s-1]!==expect)throw Error(JSON.stringify({j,r,n,s,h,expect}));checks++}tests++}
 stats.push({j,r,n,faces:D.length,fixtures:WW.length})}console.log({tests,checks,stats})
