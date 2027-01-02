// Exact finite-field diagnostics for differential quotient rank formula.
// All arithmetic modulo p; no symbolic or approximate computation.
// Tests derivations on truncated local cube F_p[y_i]/(y_i^p).
// For arbitrary derivation coefficients on that cube, compare dimension
// of cyclic evaluation row space (dual differential quotient) with p^rank
// of rows evaluated on tangent id generators at powers p^i.
// This tests the key local rank statement even when the original affine
// ambient extension is not specified; it does not certify the proof.
const emit = typeof text === 'function' ? text : (...a) => console.log(...a);
let seed=0x3ade9821;
function next(){seed=(Math.imul(1664525,seed)+1013904223)>>>0;return seed;}
function rank(rows,p){
 let piv=[],R=[];
 for(let a of rows){
  let v=a.map(x=>((x%p)+p)%p);
  for(let j=0;j<R.length;j++){let k=piv[j],c=v[k];if(c)for(let i=k;i<v.length;i++)v[i]=(v[i]-c*R[j][i]+p*p)%p;}
  let k=v.findIndex(x=>x);if(k<0)continue;let inv=1;while((v[k]*inv)%p!==1)inv++;
  for(let i=k;i<v.length;i++)v[i]=(v[i]*inv)%p;
  piv.push(k);R.push(v);
 }
 return R.length;
}
function fixture(p,n,trial){
 let N=p**n,E=Array.from({length:N},(_,j)=>Array.from({length:n},(_,i)=>Math.floor(j/p**i)%p));
 let weight=Array.from({length:n},(_,i)=>p**i);
 let M=Array.from({length:N},()=>Array(N).fill(0)); // M[output][input]
 let f=Array.from({length:n},(_,i)=>Array.from({length:N},(_,j)=> {
  // Mix generic, sparse, nilpotent tangent, and triangular variants.
  if(trial%5===0 && j!==0 && next()%3!==0)return 0;
  if(trial%5===1 && j===0)return 0;
  if(trial%5===2 && E[j].some((a,h)=>h>=i&&a!==0))return 0;
  return next()%p;
 }));
 for(let j=0;j<N;j++)for(let i=0;i<n;i++)if(E[j][i]){
  for(let h=0;h<N;h++)if(f[i][h]){
   let ex=E[j].map((a,k)=>a+E[h][k]-(k===i?1:0));
   if(ex.some(a=>a>=p))continue;
   let u=ex.reduce((v,a,k)=>v+a*weight[k],0);
   M[u][j]=(M[u][j]+E[j][i]*f[i][h])%p;
  }
 }
 let row=Array(N).fill(0);row[0]=1;
 let rows=[],tangent=[],q=1;
 for(let j=0;j<=N;j++){
  rows.push(row.slice());
  if(j===q){tangent.push(weight.map(w=>row[w]));q*=p;}
  row=Array.from({length:N},(_,b)=>row.reduce((s,a,h)=>(s+a*M[h][b])%p,0));
 }
 let d=rank(rows,p),s=rank(tangent,p);
 if(d!==p**s)throw Error('rank formula fail '+JSON.stringify({p,n,trial,d,s}));
 let ss=rank(tangent.slice(0,s),p);
 if(ss!==s)throw Error('first s independent failure');
 for(let j=s;j<tangent.length;j++)if(rank(tangent.slice(0,j+1),p)!==s)throw Error('rank revival');
 let pre=rank(rows.slice(0,d),p);
 if(pre!==d)throw Error('first p^s eval independence fail');
 return s;
}
let total=0;
for(let [p,n,count] of [[2,1,128],[2,2,512],[2,3,512],[2,4,128],[3,1,128],[3,2,512],[3,3,128],[5,1,128],[5,2,128]]){
 let hist=Array(n+1).fill(0);
 for(let j=0;j<count;j++){hist[fixture(p,n,j)]++;total++;}
 emit(JSON.stringify({p,n,count,hist}));
}
emit('PASS '+total+' exact finite field local derivation fixtures; all cyclic-kernel dimensions, first-rank and first p^s independence checked.');

