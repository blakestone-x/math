// Exact finite regression of support-union growth. Node or V8.
const H=10,m=7;
const samples=[[0,1,2,3,4,5,6],[0,1,3,5,6,7,8],[0,2,3,5,6,7,8],[0,1,2,4,6,8,9],[0,1,4,5,6,9,10],[0,2,4,5,9,11,12],[0,1,7,8,9,11,12],[0,3,5,7,9,11,13]];
let mon=0,chains=0,steps=0,disc=0;
const bits=q=>{let b=0;for(;q;q&=q-1)b++;return b;};
for(const w of samples){
 const all=new Map(), x=Array(m).fill(0), check=[];
 const rec=(i,h,v,mask)=>{if(i===m){
  if(!h)return;
  const key=h*512+v;let f=all.get(key);if(!f){f=[];all.set(key,f);}f.push(mask);mon++;
  if(h<=H&&bits(mask)<=3)check.push([x.slice(),h,v,mask]);
  return;
 }for(let j=0;j+h<=H+1;j++){x[i]=j;rec(i+1,h+j,v+j*w[i],mask|(j?1<<i:0));}};rec(0,0,0,0);
 for(const [k,f] of all){let g=[];for(let r of f){let z=[];for(const s of g)if(s&r)r|=s;else z.push(s);z.push(r);g=z;}all.set(k,g);}
 const sums=new Map();
 for(const [x,h,v,u] of check){
  const f=all.get(h*512+v), i=x.findIndex(y=>y>0);const g=all.get((h+1)*512+v+w[i]);
  const U=f.find(a=>a&u),V=g.find(a=>a&u);
  if((U&V)!==U||bits(V)-bits(U)<f.length-1)throw Error("growth");
  const key=x.map((z,j)=>j===i?"*":z).join(",");
  sums.set(key,(sums.get(key)??0)+f.length-1);steps++;disc+=+(f.length>1);
  if(sums.get(key)>m-bits(u))throw Error("chain");
 }
 chains+=sums.size;
}
if(mon!==254584||chains!==11648||steps!==41720||disc!==243)throw Error("counts");
console.log({samples:samples.length,H,mon,chains,steps,disc});
