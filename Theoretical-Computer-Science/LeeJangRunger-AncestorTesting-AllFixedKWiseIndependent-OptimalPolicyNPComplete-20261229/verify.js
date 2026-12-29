// Exact finite sanity checker; node verify.js.
// All probabilities scaled by 4(M+1)(2m)^r.
function comb(n,k){let v=1n;for(let j=1;j<=k;j++)v=v*BigInt(n-j+1)/BigInt(j);return v}
function pop(x){let n=0;while(x){x&=x-1;n++}return n}
function* perms(a){if(!a.length){yield [];return}for(let j=0;j<a.length;j++)for(const p of perms([...a.slice(0,j),...a.slice(j+1)]))yield [a[j],...p]}
let graphs=0,orders=0,moments=0;
for(const r of [2,4,6]){
 const n=r===6?2:4,m=n+r-1,Q=BigInt(2*m),full=1<<m;
 const allE=[];for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)allE.push([a,b]);
 for(let mask=1;mask<1<<allE.length;mask++){
  const edges=allE.filter((_,j)=>mask>>j&1),M=edges.length,d=4n*BigInt(M+1),den=d*Q**BigInt(r);
  const a=((1<<m)-1)^((1<<n)-1),H=edges.map(([u,v])=>a|(1<<u)|(1<<v));
  let w0=Array(full).fill(0n),w=Array(full).fill(0n);
  for(let s=0;s<full;s++){
   let z=pop(s);
   if(z<=r)for(let j=0;j<=r-z;j++)w0[s]+=(-1n)**BigInt(j)*comb(m-z,j)*Q**BigInt(r-z-j)*d;
   w[s]=w0[s];for(const h of H)if((s&h)===s)w[s]+=(-1n)**BigInt(r+1-z);
   if(w[s]<0n)throw Error("negative");
  }
  for(let u=0;u<full;u++)if(pop(u)<=r){let sum=0n;for(let s=u;s<full;s++)if((s&u)===u)sum+=w[s];
  if(sum!==den/Q**BigInt(pop(u)))throw Error("moment");moments++;}
  let B=0n;for(let s=0;s<full;s++){let pos=0;while(pos<m&&(s&(1<<pos))===0)pos++;B+=w0[s]*BigInt(Math.min(pos+1,m))}
  let min=null,mlvc=null;for(const order of perms(Array.from({length:m},(_,i)=>i))){
   let rank=Array(m);order.forEach((v,i)=>rank[v]=i+1);
   let c=0n;for(let s=0;s<full;s++)if(w[s]){let i=0;while(i<m&&(s&(1<<order[i]))===0)i++;c+=w[s]*BigInt(Math.min(i+1,m))}
   let rhs=B+BigInt(H.reduce((sum,h)=>sum+Math.max(...Array.from({length:m},(_,i)=>(h>>i&1)?rank[i]:0)),0)-M*m);
   if(c!==rhs)throw Error("cost");
   if(min===null||c<min)min=c;
   if(order.slice(0,r-1).every(v=>v>=n)){let l=edges.reduce((z,[u,v])=>z+Math.max(rank[u],rank[v])-(r-1),0);if(mlvc===null||l<mlvc)mlvc=l}
   orders++;
  }
  if(min!==B+BigInt(mlvc-M*n))throw Error("anchor");
  graphs++;
 }
}
console.log(JSON.stringify({graphs,orders,moments}));

