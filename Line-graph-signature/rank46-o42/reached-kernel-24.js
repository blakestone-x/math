function run(j,maxMarks){
const n=2*j, degree=Array(n).fill(0), M=Array.from({length:n},()=>Array(n).fill(0));
let graphs=0, weighted=0, fail=0, minimum=9, first=null, nonStar=0;
function kernel(){
 const E=[];
 for(let u=0;u<n;u++)for(let v=u;v<n;v++)for(let k=0;k<M[u][v];k++)E.push([u,v]);
 const incident=Array.from({length:n},()=>[]);
 E.forEach(([u,v],i)=>{incident[u].push(i);if(v!==u)incident[v].push(i);});
 const check=new Set([0]);for(const u of check)for(const i of incident[u]){const [a,b]=E[i];check.add(a+b-u);}
 if(check.size!==n)return;graphs++;
 const cyc=new Map();
 function cycle(v,S,P){const a=S[0];for(const i of incident[v]){
   if(P.includes(i))continue;
   const [u,w]=E[i], y=u+w-v;
   if(y===a){const ids=[...P,i].sort((a,b)=>a-b);cyc.set(ids.join(),ids);continue;}
   if(y<a||S.includes(y))continue;
   cycle(y,[...S,y],[...P,i]);
 }}
 for(let a=0;a<n;a++)cycle(a,[a],[]);
 const L=E.length,C=Array.from({length:L},()=>[]),cycles=[...cyc.values()];
 for(const c of cycles)C[c.at(-1)].push(c);
 const len=Array(L).fill(0); const base=E.map(([u,v])=>u===v?7:1);const extra=base.reduce((a,b)=>a+b,0);if(extra>maxMarks)return;const positives=cycles.filter(c=>c.reduce((p,i)=>p+base[i],0)<7);const rem=Array(L+1).fill(0);for(let i=L-1;i>=0;i--)rem[i]=rem[i+1]+base[i];
 let cuts=null;
 function getCuts(){const cuts=[];
 for(let mask=0;mask<1<<L;mask++){
  let k=0;for(let v=mask;v;v&=v-1)k++;
  if(k!==j)continue;
  const con=new Set([0]);
  for(const u of con)for(const i of incident[u])if(!(mask>>i&1)){
   const [a,b]=E[i];con.add(a+b-u);
  }
  if(con.size===n)cuts.push(mask);
 }return cuts;}
 function go(i,left){
  const avail=left-rem[i];if(avail<0)return;
  const work=[];for(const c of positives){let m=0,tot=0;for(const k of c){tot+=k<i?len[k]:base[k];if(k>=i)m|=1<<k;}if(tot<7){if(!m||7-tot>avail)return;work.push([m,7-tot]);}}work.sort((x,y)=>y[1]-x[1]);let chosen=0,cost=0;for(const [m,c] of work)if(!(m&chosen)){chosen|=m;cost+=c;if(cost>avail)return;}
  if(i===L){
   weighted++;
   if(!cuts)cuts=getCuts();
   let best=0;
   for(const mask of cuts){
    const bad=Array(n).fill(0);
    function discover(u,w,p){
      for(const x of incident[w])if(!(mask>>x&1)&&p+len[x]<3){
        const [a,b]=E[x],v=a+b-w;
        bad[u]|=1<<v;discover(u,v,p+len[x]);
      }
    }
    for(let u=0;u<n;u++){bad[u]|=1<<u;discover(u,u,0);}
    const choices=E.map(([u,v],i)=> !(mask>>i&1)?[0]:len[i]===1||u===v?[(1<<u)|(1<<v)]:[1<<u,1<<v]).filter(a=>a[0]);
    function independent(use,int){if(!use)return int;const lo=use&-use,u=31-Math.clz32(lo);return Math.max(independent(use&~bad[u],int+1),independent(use^lo,int));}
    function configs(i,use){if(i===choices.length){best=Math.max(best,independent(use,0));return;}for(const item of choices[i]){configs(i+1,use|item);if(best>=j)return;}}
    configs(0,0);
    if(best>=j)break;
   }
   minimum=Math.min(minimum,best);
   if(best<j){fail++; if(j!==2||E.filter(([u,v],i)=>u===v&&len[i]===7).length!==3||E.filter(([u,v],i)=>u!==v&&len[i]===1).length!==3)nonStar++;if(!first)first={E,len:[...len],best};}
   return;
  }
  const [u,v]=E[i], c=i&&E[i-1][0]===u&&E[i-1][1]===v;
  for(let a=u===v?7:c?len[i-1]:1;a<=left-rem[i+1];a++){
    len[i]=a;
    if(C[i].some(p=>p.reduce((s,i)=>s+len[i],0)<7))continue;
    go(i+1,left-a);
  }
 }
 go(0,maxMarks);
}
function rows(u){
 if(u===n){kernel();return;}
 let available=3-degree[u];
 function links(v,d,prior){
  if(v===n){if(!d)rows(u+1);return;}
  const same=v>u+1&&degree[v]===degree[v-1]-prior&&M.slice(0,u).every(r=>r[v]===r[v-1]);
  for(let j=0;j<=Math.min(d,3-degree[v],same?prior:3);j++){
   M[u][v]=M[v][u]=j;degree[v]+=j;
   links(v+1,d-j,j);
   degree[v]-=j;M[u][v]=M[v][u]=0;
  }
 }
 for(let k=0;k<=Math.floor(available/2);k++){M[u][u]=k;links(u+1,available-2*k,0);M[u][u]=0;}
}
rows(0);return {j,graphs,weighted,minimum,fail,nonStar,first};
}
for(let j=1;j<=4;j++){
 const r=run(j,24);if(!r.weighted||r.nonStar||(j===2?r.fail!==2:r.fail))throw Error(JSON.stringify(r));
 console.log("kernel",j,r.graphs,r.weighted,r.minimum,r.fail,r.nonStar);
}
