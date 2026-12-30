// Exact sorted-orbit reachability versus bounded-residual criterion.
// Run: node checker.js
function perms(v,n){let a=[...v,...Array(n-v.length).fill(0)].sort((a,b)=>a-b),out=[];function rec(b){if(b.length===n){out.push([...b]);return;}let last=-1;for(let i=0;i<a.length;i++){if(a[i]===last)continue;last=a[i];const x=a.splice(i,1)[0];b.push(x);rec(b);b.pop();a.splice(i,0,x);}}rec([]);return out;}
let checks=0,instances=0;
for(const list of [[[1,1],[1,2,2]],[[1,1],[1,1,1],[1,2,2]],[[1,1,1],[1,1,1,1],[2,2,2,1]],[[1,1],[1,1,1,1,1],[3,3,1]]]){
 let m=list[0].length;
 for(let n=Math.max(...list.map(x=>x.length));n<=5;n++){
  const d=12, gens=list.map(v=>perms(v,n));let reach=Array.from({length:d+1},()=>new Set()); const zero=Array(n).fill(0);reach[0].add(zero.join(','));
  for(let k=0;k<=d;k++)for(let st of reach[k]){let x=st.split(',').map(Number);for(const g of gens.flat()){let q=g.reduce((a,b)=>a+b,0);if(k+q<=d)reach[k+q].add(x.map((u,i)=>u+g[i]).sort((a,b)=>b-a).join(','));}}
  let W=new Set([zero.join(',')]);
  for(let j=1;j<gens.length;j++){const old=[...W], cur=new Set(old);for(let r=1;r<m;r++){let next=new Set();for(const st of (r===1?old:W)){const x=st.split(',').map(Number);for(const y of gens[j])next.add(x.map((v,i)=>v+y[i]).sort((a,b)=>b-a).join(','));}W=next;for(const w of W)cur.add(w);}W=cur;}
  const wlist=[...W].flatMap(w=>perms(w.split(',').map(Number),n));
  function rec(a,rem,limit){if(a.length===n-1){if(rem>limit)return;let x=[...a,rem];let k=x.reduce((a,b)=>a+b);let actual=reach[k].has(x.join(','));let pred=wlist.some(w=>{let y=x.map((v,i)=>v-w[i]),s=y.reduce((a,b)=>a+b);return s>=0&&s%m===0&&y.every(t=>t>=0&&t<=s/m)});checks++;if(actual!==pred)throw Error(JSON.stringify({list,n,x,actual,pred}));return;}for(let i=0;i<=Math.min(rem,limit);i++)rec([...a,i],rem-i,i)}
  for(let k=0;k<=d;k++)rec([],k,k);instances++;
 }
}
console.log(JSON.stringify({instances,checks}));

