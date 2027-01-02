// Exact integer DP diagnostics for fixed-cost triangle width.
const assert=(x,msg)=>{if(!x)throw Error(msg)};
const gcs=[
 {n:4,e:[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]]},
 {n:6,e:[[0,3],[0,4],[0,5],[1,3],[1,4],[1,5],[2,3],[2,4],[2,5]]},
 {n:6,e:[[0,1],[1,2],[2,0],[3,4],[4,5],[5,3],[0,3],[1,4],[2,5]]}
];
function run(G,num,den,cut=false){
 const n=G.n,N=1<<n,ready=new Uint16Array(N),card=new Uint8Array(N),dp=new Int32Array(N);
 assert(n<=21,"diagnostic n cap");
 const edges=G.e.map(e=>e.reduce((z,i)=>z|(1<<i),0));
 const by=Array.from({length:n},(_,i)=>edges.filter(z=>z&(1<<i)));
 for(let M=1;M<N;M++){
  let bit=M&-M,U=M^bit,i=31-Math.clz32(bit);
  card[M]=card[U]+1;
  ready[M]=ready[U]+by[i].filter(z=>(z&M)===z).length;
  let f=Infinity;
  for(let B=M;B;B&=B-1){
   let S=M^(B&-B);
   let peak=cut?3*card[S]-2*ready[S]:num*card[M]-den*ready[S];
   f=Math.min(f,Math.max(dp[S],peak))
  }
  dp[M]=f;
 }
 return dp[N-1];
}
function subdiv(G,L){
 let n=G.n,e=[];
 for(let [u,v] of G.e){
   for(let j=0;j<L;j++){e.push([u,n]);u=n++}
   e.push([u,v])
 }
 return {n,e}
}
function clone(G,l,p,r){
 let n=G.n*l,e=[];
 for(let [u,v] of G.e)for(let j=0;j<r;j++){
  let edge=[];
  for(let i=0;i<l;i++)edge.push(u*l+i,v*l+i);
  for(let i=0;i<p;i++)edge.push(n++);
  e.push(edge)
 }
 return {n,e}
}
let gc=0,hc=0,states=0;
for(let G of gcs){
 let cw=run(G,0,0,true);
 for(let L=0;L<=2;L++){
  let H=subdiv(G,L);if(H.n>21)continue;
  let den=3*L+2,num=3*L+3,T=run(H,num,den);
  // R den = 2L+2, q den=L
  let lo=(L+1)*cw+num+L,hi=(L+1)*cw+num+2*L;
  assert(lo<=T&&T<=hi,`graph L=${L} expected [${lo},${hi}] got ${T}`);
  gc++;states+=1<<H.n;
 }
 for(let l=1;l<=2;l++)for(let p=0;p<=2;p++)for(let r=1;r<=2;r++){
  if(p===0&&r!==1)continue;
  let H=clone(G,l,p,r);if(H.n>21)continue;
  let num=3*r,den=2*l+3*r*p,T=run(H,num,den);
  assert(T===r*l*cw+num*(l+p),"uniform cubic equality");
  hc++;states+=1<<H.n;
 }
}
const general=[{n:2,e:[[0,1]]},{n:3,e:[[0,1],[1,2]]},{n:4,e:[[0,1],[0,2],[0,3]]}, ...gcs];
let ac=0;
for(let G of general)for(let L=0;L<=1;L++){
 let G1=subdiv(G,L);if(G1.n>16)continue;
 let A=3*L+3,B=3*L+2;
 let Tg=run(G1,A,B);
 for(let l=1;l<=2;l++)for(let p=0;p<=2;p++)for(let r=1;r<=2;r++){
  if(p===0&&r!==1)continue;
  let H=clone(G1,l,p,r);if(H.n>21)continue;
  let num=r*A,den=l*B+r*A*p;
  let T=run(H,num,den);
  // R=l B/den, T_g=Tg/B, target numerator r l Tg+num p.
  assert(T===r*l*Tg+num*p,"affine transfer");
  ac++;states+=1<<H.n;
 }
}
if(typeof text==='function')text({gc,hc,ac,states});else console.log({gc,hc,ac,states});
