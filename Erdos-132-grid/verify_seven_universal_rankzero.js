
function setsOf(m, cap=8) {
 const prim=new Set(), geo=new Set(), leaves={}, nodes=[0,0,0,0,0,0,0,0];
 const pop=v=>{v=v-((v>>>1)&0x55555555);v=(v&0x33333333)+((v>>>2)&0x33333333);return (((v+(v>>>4))&0xf0f0f0f)*0x1010101)>>>24};
 function gcd(a,b){while(b){let t=a%b;a=b;b=t}return a}
 const inv=[0];for(let i=1;i<67;i++){for(let j=1;j<67;j++){if(i*j%67===1){inv.push(j);break}}}
 let a=Array(7),bs=Array.from({length:m},()=>new Int32Array(m));
 function rank0() {
  const fr=new Int32Array(33).fill(-1),to=new Int32Array(33),bas=Array(6).fill(null);
  let rk=0;
  function add(u,v,s,t){
   const z=new Int32Array(6);
   if(u>0)z[u-1]++;if(v>0)z[v-1]--;if(s>0)z[s-1]--;if(t>0)z[t-1]++;
   for(let k=0;k<6;k++)if(z[k]){
    let b=z[k]; if(b<0)b+=67;
    if(bas[k]){for(let l=k;l<6;l++)z[l]=(z[l]+67*67-b*bas[k][l])%67}
    else{for(let l=k;l<6;l++)z[l]=((z[l]+67)*inv[b])%67;bas[k]=z;return ++rk===6}
   }return false;
  }
  for(let i=0;i<7;i++)for(let j=i+1;j<7;j++){
   let d=a[j]-a[i],u=j,v=i;
   if(2*d>m){d=m-d;u=i;v=j}
   if(fr[d]<0){fr[d]=u;to[d]=v;if(2*d===m&&add(u,v,v,u))return true}
   else if(add(u,v,fr[d],to[d]))return true;
  }
  return false;
 }
 let ds;
 function dfs(n,lo,s) {
  nodes[n]++;
  if(n===7){
   let g=m;for(let j=1;j<7;j++)g=gcd(g,a[j]);if(g!==1||!rank0())return;
   prim.add(s); const c=pop(s);leaves[c]=(leaves[c]??0)+1;return;
  }
  const hi=m-(7-n)*ds;
  for(let j=lo;j<=hi;j++){
   let t=s,k=0;
   for(;k<n;k++){const v=bs[j][a[k]];if(!v)break;t|=v;if(pop(t)>cap)break}
   if(k===n){a[n]=j;dfs(n+1,j+ds,t)}
  }
 }
 for(ds=1;7*ds<=m;ds++)if(m%ds===0){
  for(let i=0;i<m;i++)for(let j=0;j<m;j++){
   const d=Math.min(Math.abs(i-j),m-Math.abs(i-j));bs[i][j]=d&&gcd(d,m)>=ds?1<<(d-1):0;
  }
  a[0]=0;a[1]=ds;dfs(2,2*ds,1<<(ds-1))
 }
 for(let s of prim)for(let u=1;u<m;u++)if(gcd(u,m)===1){
  let t=0;for(let i=1;2*i<=m;i++)if(s&(1<<(i-1))){const k=i*u%m;t|=1<<(Math.min(k,m-k)-1)}geo.add(t)
 }
 return [leaves,nodes,[...geo].map(s=>Array.from({length:m>>1},(_,i)=>i+1).filter(i=>s&(1<<(i-1))))];
}

const {strictEqual}=require('node:assert/strict');
const counts={"7":{"3":1},"8":{"4":1},"9":{"4":1},"10":{"5":1},"11":{"5":1},"12":{"6":1},"13":{"6":1},"14":{"6":1,"7":1},"15":{"7":1},"16":{"7":7,"8":1},"17":{"7":8,"8":1},"18":{"7":3,"8":8},"19":{"8":9},"20":{"8":21},"21":{"8":27},"22":{"8":5},"24":{"8":2}};
for(let m=7;m<=64;m++) {
 const [leaves,nodes,pals]=setsOf(m);
 const check={};
 for(const p of pals) check[p.length]=(check[p.length]??0)+1;
 strictEqual(JSON.stringify(check),JSON.stringify(counts[m]??{}));
 pals.sort((a,b)=>a.length-b.length||a.join(',').localeCompare(b.join(',')));
 for(const p of pals) console.log('P',m,...p);
}
