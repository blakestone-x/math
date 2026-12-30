const assert=(x,m)=>{if(!x)throw Error(m)};
function trial(q,irr,D,prod){
 const bits=Math.log2(q),mul=(a,b)=>{let z=0;for(;b;b>>=1){if(b&1)z^=a;a<<=1;if(a&q)a^=irr}return z};
 const unpack=(x,i)=>(x>>(bits*i))&(q-1);
 const smul=(a,x)=>{let z=0;for(let i=0;i<D;i++)z|=mul(a,unpack(x,i))<<(bits*i);return z};
 const span=vs=>{let s=new Set([0]);for(let v of vs){let u=new Set();for(let x of s)for(let a=0;a<q;a++)u.add(x^smul(a,v));s=u}return [...s].sort((a,b)=>a-b)};
 const N=q**D,P=new Set(),Z=new Set(),classes=new Set();let pair=0;
 for(let x=0;x<N;x++)for(let y=0;y<N;y++){
  const z=prod(x,y,unpack,mul,bits);
  let v=span([x,y]);if(v.length===q*q){P.add(v.join());if(!z)Z.add(v.join())}
  classes.add(span([x,y,z]).join());pair++;
 }
 let L=(N-1)/(q-1),pred=1+L+Z.size+(P.size-Z.size)/(q*q);assert(pred===classes.size,"count");
 return {q,D,pair,L,P:P.size,Z:Z.size,classes:classes.size,pred};
}
const alt=(x,y,u,m,bits)=>(m(u(x,0),u(y,1))^m(u(x,1),u(y,0)))<<(bits*2);
const squareZero=()=>0;
console.log(JSON.stringify([trial(2,3,3,alt),trial(4,7,3,alt),trial(2,3,4,squareZero),trial(4,7,2,squareZero)]));