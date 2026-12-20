// Exact independent check; at n=9 the graph list is prefiltered before canonicalization.
// Run with node boyer-rooted-split-bags-nine-check.cjs. Finite checker is ancillary, not proof dependency.
console.log(JSON.stringify((()=>{
const bit=x=>31-Math.clz32(x), pc=x=>{let a=0;for(;x;x&=x-1)a++;return a;};
function canonical(A){
 const n=A.length, groups=Array.from({length:n},()=>0), ds=A.map(pc).sort((a,b)=>a-b);
 A.forEach((v,i)=>groups[pc(v)]|=1<<i);
 let best=Infinity;const path=new Int8Array(n);
 function visit(i,id){
   if(id*2**((n*(n-1)-i*(i-1))/2)>=best)return;
   if(i==n){best=id;return;}
   let mask=groups[ds[i]];
   for(let S=mask;S;S&=S-1){
     const lb=S&-S,v=bit(lb);let x=0;
     for(let j=0;j<i;j++)x|=((A[v]>>path[j])&1)<<j;
     groups[ds[i]]^=lb;path[i]=v;visit(i+1,id*2**i+x);groups[ds[i]]^=lb;
   }
 }
 // Prefix pruning is valid only against the best complete key (or its matching prefix).
 visit(0,0);return best;
}
function connected(A){const all=(1<<A.length)-1;let C=1,old;do{old=C;for(let v=0;v<A.length;v++)if(C>>v&1)C|=A[v]}while(C!==old);return C===all}
function twins(A){for(let v=0;v<A.length;v++)for(let u=0;u<v;u++)if(((A[u]^A[v])&~((1<<u)|(1<<v)))===0)return true;return false;}
function fort(A,W){for(let v=0;v<A.length;v++)if(!(W>>v&1)&&pc(A[v]&W)===1)return false;return true;}
let g=[[0]],summary=[];
for(let n=1;n<=9;n++){
 if(n>1){
  const next=new Map();
  for(const A of g)for(let R=0;R<(1<<(n-1));R++){
   const H=A.map((x,i)=>x|((R>>i&1)<<(n-1)));H.push(R);
   if(n===9&&(H.some(v=>pc(v)<pc(R))||pc(R)<2||!connected(H)||twins(H)))continue;
   const k=canonical(H);if(!next.has(k))next.set(k,H);
  }
  g=[...next.values()];
 }
 let inspected=0,markers=0,maxMin=0;
 for(const A of g)if(A.every(x=>pc(x)>=2)&&connected(A)&&!twins(A)){
   inspected++;
   for(let p=0;p<n;p++){
    let best=n;for(let W=1;W<(1<<n);W++)if(!(W>>p&1)&&pc(W)<best&&fort(A,W))best=pc(W);
    if(best>5) throw Error('missing fort A='+A+' p='+p);
    maxMin=Math.max(maxMin,best);markers++;
   }
 }
 summary.push({n,unlabeled:g.length,inspected,markers,maxMin});
}
const expected=[15,108,1260,27768,1062162];
expected.forEach((v,i)=>{if(summary[i+4].markers!==v)throw Error('marker count');});
const C=(n,k)=>{if(k<0||n<k)return 0;let q=1;for(let j=1;j<=k;j++)q=q*(n-j+1)/j;return q;};
for(const [k,n0,expected] of [[3,6,[4,9,3,0]],[4,9,[1,32,20,4,0]],[5,14,[121,320,175,46,5,0]]]){
 let values=Array.from({length:k+1},(_,i)=>{const n=n0+i;return C(n,k)-C(n-k,k)-(n-1)*3*C(n-4,k-3);});
 for(const want of expected){if(values[0]!==want)throw Error('wrong Newton coefficient');values=values.slice(1).map((x,i)=>x-values[i]);}
}
for(const n of [12,13]){
 const Ltarget=C(n,5)-C(n-5,5), M=3*C(n-4,2), overlap=8*(n-6)/3;
 const d=[];
 function check(remaining,minD){
  if(remaining){for(let i=minD;i<n;i++){d.push(i);check(remaining-1,i);d.pop();}return;}
  const L=n-1-d.length;
  const E=Math.max(0,Math.ceil((2*L-d.reduce((s,v)=>s+Math.min(v,L),0))/2));
  const ub=L*M+d.reduce((s,v)=>s+v*C(n-v-1,5-v),0)-overlap*E;
  if(ub>Ltarget)throw Error('degree-profile upper bound');
 }
 for(let h=0;h<n;h++)check(h,4);
}
return summary;
})(),null,2));
