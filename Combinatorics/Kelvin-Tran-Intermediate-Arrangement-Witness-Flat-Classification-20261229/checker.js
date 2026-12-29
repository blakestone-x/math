console.log(JSON.stringify((()=>{
const canonical=a=>{let map=new Map(),z=0;return a.map(v=>{if(!v)return 0;let k=Math.abs(v);if(!map.has(k))map.set(k,(++z)*Math.sign(v));return Math.sign(v)*map.get(k)})}
const key=a=>a.join(',');
const exponent=(r,k)=>r===0?[]:[...Array.from({length:r-1},(_,i)=>2*i+1),r+k-1].sort((a,b)=>a-b);
const same=(a,b)=>a.length===b.length&&a.every((x,i)=>x===b[i]);
const fact=n=>{let v=1n;while(n)v*=BigInt(n--);return v};
const pred=(a,k)=>{let n=a.length,r=Math.max(...a.map(Math.abs)),h=n-k,R=Math.floor((n+k)/2);let groups=Array.from({length:r+1},()=>[]);a.forEach((u,i)=>groups[Math.abs(u)].push(i));if(r>R)return groups[0].length===0&&groups.slice(1).every(g=>g.length===1||g.length===2&&g.every(i=>i>=k));
let zero=groups[0].length>0,odd=groups.reduce((t,g)=>t+g.filter(i=>i>=k).length%2,0);
if(!zero&&!groups.slice(1).every(g=>g.length>=2||g.some(i=>i<k)))return false;
return zero?odd<=(h%2?1:2):odd===h%2;
};
let fixtures=0,flats=0,restrictionChecks=0,edgeChecks=0,good=0,examples=[];
for(let n=2;n<=7;n++)for(let k=0;k<=n;k++){
 if(n===7&&![0,1,3,7].includes(k))continue;
 fixtures++;const target=exponent(n,k),start=Array.from({length:n},(_,i)=>i+1);
 let levels=new Map([[key(start),{a:start,v:1n}]]);
 for(let r=n;r>=0;r--){
  const next=new Map();
  for(const {a,v} of levels.values()){
   flats++;let roots=new Map();
   const add=(i,j,sign)=>{let vec=Array(r).fill(0),u=a[i];if(u)vec[Math.abs(u)-1]+=Math.sign(u);if(j>=0){let w=a[j];if(w)vec[Math.abs(w)-1]+=sign*Math.sign(w)};let p=vec.find(t=>t);if(!p)return;let g=Math.abs(p)===2?2:1;let norm=vec.map(t=>t*Math.sign(p)/g);roots.set(key(norm),norm)}
   for(let i=0;i<n;i++){if(i<k)add(i,-1,0);for(let j=i+1;j<n;j++){add(i,j,1);add(i,j,-1)}}
   let z=[...roots.values()].filter(x=>x.filter(t=>t).length===1).length;
   let accurate=same(exponent(r,z),target.slice(0,r));
   restrictionChecks++;
   if((v>0n)!==pred(a,k))throw Error('pred mismatch '+JSON.stringify({n,k,r,a,v:String(v),z,accurate}));
   if(v>0n&&!accurate)throw Error('prefix invalid');
   if(v>0n)good++;
   const childs=new Map();
   for(const x of roots.values()){
    const ix=x.map((v,i)=>v?i+1:0).filter(Boolean);let b;
    if(ix.length===1)b=a.map(u=>Math.abs(u)===ix[0]?0:u);
    else if(ix.length===2){let i=ix[0],j=ix[1],sg=-x[i-1]*x[j-1];b=a.map(u=>Math.abs(u)===j?Math.sign(u)*sg*i:u)}else throw Error('root support');
    b=canonical(b);childs.set(key(b),b)
   }
   for(const [kb,b] of childs){edgeChecks++;let rec=next.get(kb);if(!rec){rec={a:b,v:0n};next.set(kb,rec)};if(v>0n){let zz=0; // determine directly by root restriction
    const coords=new Set();for(let i=0;i<n;i++){
     if(i<k&&b[i])coords.add(Math.abs(b[i]));
     for(let j=i+1;j<n;j++)for(const s of [-1,1]){
      let u=b[i],w=b[j]*s;if(u&&w&&Math.abs(u)===Math.abs(w)&&u===w)coords.add(Math.abs(u));else if(u&&!w)coords.add(Math.abs(u));else if(!u&&w)coords.add(Math.abs(w));
     }
    }
    zz=coords.size;if(same(exponent(r-1,zz),target.slice(0,r-1)))rec.v+=v
   }}
  }
  if(r===0){let h=n-k,s=Math.floor(h/2),R=k+s,expected=h===0?fact(n)**2n:h%2?fact(h)*BigInt(3*R)*fact(R)**2n:fact(h)*BigInt(R+1)*fact(R)**2n/2n;let v=[...levels.values()][0].v;if(v!==expected)throw Error('count mismatch '+JSON.stringify({n,k,v:String(v),expected:String(expected)}));if(k===0)examples.push([n,String(v)])}
  levels=next
 }
}
return {fixtures,flats,restrictionChecks,edgeChecks,good,examples};})()));

