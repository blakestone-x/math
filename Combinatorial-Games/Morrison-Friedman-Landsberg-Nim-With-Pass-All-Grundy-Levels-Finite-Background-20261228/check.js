// Exact finite-state checks for Nim with shared passes; integer-only small indices.
function setup(limits){
 const vecs=[[]];
 let n=1;
 for(const cap of limits){
  let v=[];
  for(let x=0;x<=cap;x++)for(const a of vecs)v.push([...a,x]);
  vecs.splice(0,vecs.length,...v);n*=cap+1;
 }
 const byKey=new Map(vecs.map((a,i)=>[a.join(','),i]));
 const sum=vecs.map(a=>a.reduce((s,x)=>s+x,0));
 const xor=vecs.map(a=>a.reduce((s,x)=>s^x,0));
 const pred=vecs.map(a=>a.flatMap((x,j)=>Array.from({length:x},(_,y)=>{
  let b=a.slice();b[j]=y;return byKey.get(b.join(','));
 })));
 return {vecs,n,sum,xor,pred,order:[...vecs.keys()].sort((i,j)=>sum[i]-sum[j])};
}
function pow2(n){let B=1;while(B<=n)B*=2;return B;}
function diagonal(limits,pmax,G,N,findPeriod=false){
 const {n,sum,xor,pred,order}=setup(limits);
 const M=sum.map(s=>s+1+G), B=pow2(Math.max(0,G,...limits));
 const masks=Array.from({length:pmax+1},()=>M.map(m=>Array(G+1).fill((1n<<BigInt(m))-1n)));
 const tab=Array.from({length:pmax+1},()=>Array.from({length:n},()=>[]));
 const seen=new Map();let rep=null;
 for(let b=0;b<=N;b++){
  if(b>=Math.max(...M)){
   const key=(b%B)+':'+masks.slice(1).flat(2).join(',');
   if(seen.has(key)&&rep===null){rep=[seen.get(key),b-seen.get(key)];if(findPeriod)return {tab,rep};}
   else seen.set(key,b);
  }
  for(let a=0;a<n;a++)tab[0][a].push(Array.from({length:G+1},(_,g)=>xor[a]^b^g));
  for(let p=1;p<=pmax;p++)for(const a of order){
   const m=M[a],f=Array(G+1).fill(-1),rowMasks=masks[p][a];
   for(let i=0;i<=2*m;i++){
    const c=b-m+i;if(c<0)continue;
    let g=0;
    if(sum[a]!==0||b!==0||c!==0){
     for(;g<=G;g++){
      if(f[g]>=0 || ((rowMasks[g]>>BigInt(i))&1n)!==0n)continue;
      if(tab[p-1][a][b][g]===c || pred[a].some(j=>tab[p][j][b][g]===c))continue;
      break;
     }
    }
    if(g<=G){if(f[g]!==-1)throw Error("duplicate");f[g]=c;rowMasks[g]|=1n<<BigInt(i);}
   }
   if(f.some(c=>c<0))throw Error("missing g");
   tab[p][a].push(f);
   for(let g=0;g<=G;g++)rowMasks[g]>>=1n;
  }
 }
 return {tab,rep};
}
function axial(limits,pmax,N,findPeriod=false){
 const {n,sum,xor,pred,order}=setup(limits);
 const M=sum.map(s=>s+1),B=pow2(Math.max(0,...limits));
 const masks=Array.from({length:pmax+1},()=>M.map(m=>(1n<<BigInt(m))-1n));
 const tab=Array.from({length:pmax+1},()=>Array.from({length:n},()=>[]));
 const seen=new Map();let rep=null;
 for(let c=0;c<=N;c++){
  if(c>=Math.max(...M)){
   const key=(c%B)+':'+masks.slice(1).flat().join(',');
   if(seen.has(key)&&rep===null){rep=[seen.get(key),c-seen.get(key)];if(findPeriod)return {tab,rep};}
   else seen.set(key,c);
  }
  for(let a=0;a<n;a++)tab[0][a].push(xor[a]^c);
  for(let p=1;p<=pmax;p++)for(const a of order){
   const m=M[a];let f=-1;
   for(let i=0;i<=2*m;i++){
    const g=c-m+i;if(g<0||((masks[p][a]>>BigInt(i))&1n)!==0n)continue;
    if(sum[a]!==0||c!==0){
     if(tab[p-1][a][c]===g||pred[a].some(j=>tab[p][j][c]===g))continue;
    }
    f=g;masks[p][a]|=1n<<BigInt(i);break;
   }
   if(f<0)throw Error("missing value");
   tab[p][a].push(f);masks[p][a]>>=1n;
  }
 }
 return {tab,rep};
}
function literal(k,N,pmax){
 const side=N+1,total=side**k;
 const step=Array.from({length:k},(_,i)=>side**i);
 const v=Array.from({length:pmax+1},()=>new Uint16Array(total));
 for(let p=0;p<=pmax;p++)for(let x=1;x<total;x++){
  let s=new Set();if(p)s.add(v[p-1][x]);
  for(let j=0;j<k;j++)for(let t=1;t<=Math.floor(x/step[j])%side;t++)s.add(v[p][x-t*step[j]]);
  let g=0;while(s.has(g))g++;v[p][x]=g;
 }
 return (p,a)=>v[p][a.reduce((s,x,i)=>s+x*step[i],0)];
}
function check(k,N,pmax,G){
 const D=literal(k,N,pmax),limits=Array(k-2).fill(Math.min(2,N));
 const A=setup(limits),diag=diagonal(limits,pmax,G,N).tab;
 const axlimits=[...limits,Math.min(2,N)],C=setup(axlimits),axis=axial(axlimits,pmax,N).tab;
 let n=0;
 for(let p=0;p<=pmax;p++)for(let a=0;a<A.n;a++)for(let b=0;b<=N;b++)for(let c=0;c<=N;c++){
  let g=D(p,[...A.vecs[a],b,c]);
  for(let h=0;h<=G;h++){if((g===h)!==(diag[p][a][b][h]===c))throw Error("bad diag");n++;}
 }
 for(let p=0;p<=pmax;p++)for(let a=0;a<C.n;a++)for(let c=0;c<=N;c++){
  if(D(p,[...C.vecs[a],c])!==axis[p][a][c])throw Error("bad axis");n++;
 }
 return n;
}
let checks=check(2,52,4,6)+check(3,20,3,5)+check(4,9,2,4);
let examples=[];
for(const [limits,p,G] of [[[],1,3],[[1],1,3],[[2],2,3],[[1,1],2,2],[[3],1,6]]){
 const d=diagonal(limits,p,G,50000,true),a=axial([...limits,2],p,50000,true);
 if(!d.rep||!a.rep)throw Error("No certificate in checked search bound");
 const [T,P]=d.rep,[U,Q]=a.rep;
 const d2=diagonal(limits,p,G,T+3*P),a2=axial([...limits,2],p,U+3*Q);
 for(const tab of d2.tab)for(const row of tab)for(let b=T;b<=T+2*P;b++)for(let g=0;g<=G;g++){if(row[b+P][g]!==row[b][g]+P)throw Error("period diag");checks++;}
 for(const tab of a2.tab)for(const row of tab)for(let b=U;b<=U+2*Q;b++){if(row[b+Q]!==row[b]+Q)throw Error("period axis");checks++;}
 examples.push({limits,p,G,diagonal:d.rep,axis:a.rep});
}

let diagChecks=0;
for(let trial=0;trial<64;trial++){
 const n=6,opt=[[]];
 for(let x=1;x<n;x++)opt.push(Array.from({length:x},(_,i)=>i).filter(i=>((trial*17+x*29+i*41+(trial^(i*x)))%13)<4));
 const K=[],T=[];
 for(let x=0;x<n;x++){let g=0;while(opt[x].some(y=>K[y]===g))g++;K.push(g);T.push(Math.max(1,...opt[x].map(y=>T[y]))+opt[x].length+1+(g^1));}
 const N=Math.max(...T)+5,side=N+1, size=side*side;
 const V=Array.from({length:4},()=>Array.from({length:n},()=>new Uint16Array(size)));
 for(let p=0;p<4;p++)for(let x=0;x<n;x++)for(let b=0;b<=N;b++)for(let c=0;c<=N;c++){
  const j=b*side+c;
  const options=new Set(opt[x].map(y=>V[p][y][j]));
  if(p&&(b||c||opt[x].length))options.add(V[p-1][x][j]);
  for(let u=0;u<b;u++)options.add(V[p][x][u*side+c]);
  for(let v=0;v<c;v++)options.add(V[p][x][b*side+v]);
  let g=0;while(options.has(g))g++;V[p][x][j]=g;
  if(p>=2){if(g!==V[p%2][x][j])throw Error("parity");diagChecks++;}
  if(b===c&&b>=T[x]){if(g!==(K[x]^(p%2)))throw Error("arbitrary background diagonal");diagChecks++;}
 }
}
console.log(JSON.stringify({status:"PASS",checks,diagChecks,examples}));