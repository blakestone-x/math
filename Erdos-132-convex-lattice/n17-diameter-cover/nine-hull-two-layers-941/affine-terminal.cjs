const n=17,H=Array.from({length:9},(_,i)=>i),I=Array.from({length:8},(_,i)=>i+9),V=H.concat(I);
const PA=V.flatMap((a,i)=>V.slice(i+1).map(b=>[a,b]));
const key=([a,b])=>a<b?17*a+b:17*b+a;
const triple=(a,b,c)=>[a,b,c].sort((u,v)=>u-v).join();
const parity=(a,b,c)=>((a>b)+(a>c)+(b>c))%2?-1:1;
const dis=(e,f)=>e.every(i=>!f.includes(i));
const twin=(e,f)=>e.every(i=>f.includes(i));
const order=(p,a,b,c)=>(p[b]-p[a]+17)%17<(p[c]-p[a]+17)%17?1:-1;
function cross(p,[a,b],[c,d]){return order(p,a,b,c)!==order(p,a,b,d);}
function mixed(R){
 const O=new Map(), traces=new Map(), prove=(a,b,c,v,w)=>{const k=triple(a,b,c);v*=parity(a,b,c);if(O.has(k)&&O.get(k)!==v)throw Error("orientation inconsistency "+k);O.set(k,v);traces.set(k,w);};
 for(let A of [H,I.filter(x=>x!==16)])for(let a of A)for(let b of A)for(let c of A)if(a<b&&b<c)prove(a,b,c,1,"layer");
 const free=S=>PA.every(e=>R.get(key(e))!==8||!e.every(a=>S>>a&1));
 for(let S=1;S<512;S++){
  if(!free(S)||H.some(a=>!(S>>a&1)&&free(S|1<<a)))continue;
  const A=H.filter(a=>S>>a&1),B=I.filter(i=>A.some(a=>R.get(key([i,a]))===7)),Z=A.concat(B);
  const E=PA.filter(e=>e.every(a=>Z.includes(a))&&R.get(key(e))>=6);
  const os=[];
  function inter(i,j,v,B1){if(i===A.length&&j===B1.length){const p=[];v.forEach((a,k)=>p[a]=k);for(let i=0;i<E.length;i++)for(let j=0;j<i;j++){
    let e=E[i],f=E[j];if(!dis(e,f))continue;
    const r=R.get(key(e)),s=R.get(key(f));if(cross(p,e,f))continue;
    if(r===7&&s===7)return;
    const [a,b,c,d]=[...e,...f].sort((a,b)=>p[a]-p[b]),q=[R.get(key([a,c])),R.get(key([b,d]))];
    if(r+s===13&&Math.min(...q)<7||r+s===12&&Math.max(...q)<7)return;
   }os.push({p,v});return;}
   if(i<A.length)inter(i+1,j,v.concat(A[i]),B1);
   if(j<B1.length)inter(i,j+1,v.concat(B1[j]),B1);
  }
  if(!B.length)continue;for(let j=0;j<B.length;j++)inter(1,0,[A[0]],B.slice(j).concat(B.slice(0,j)));
  if(!os.length)throw Error("no mixed order "+S);
  for(let a of Z)for(let b of Z)for(let c of Z)if(a<b&&b<c){let t=order(os[0].p,a,b,c);if(os.every(o=>order(o.p,a,b,c)===t)&&!O.has(triple(a,b,c)))prove(a,b,c,t,{A,B,orders:os.map(o=>o.v)});}
 }
 return {O,traces};
}
function run(row){
 const R=new Map(PA.map(e=>[key(e),row[e[0]][e[1]]])),{O,traces}=mixed(R),eq=new Map(PA.map(e=>[key(e),key(e)])),log=[];
 const parent=k=>eq.get(k)===k?k:parent(eq.get(k));
 const sgn=(a,b,c)=> (O.get(triple(a,b,c))??0)*parity(a,b,c);
 function equal(e,f){return parent(key(e))===parent(key(f));}
 function join(e,f,why){let x=parent(key(e)),y=parent(key(f));if(x===y)return null;log.push({eq:[e,f],why});if(R.get(x)!==R.get(y))return {log,clash:[R.get(x),R.get(y)],traces:[...traces]};eq.set(x,y);return true;}
 for(let k of [6,7,8]){const es=PA.filter(e=>R.get(key(e))===k);for(let e of es.slice(1))join(e,es[0],"rank"+k);}log.length=0;
 let again=true;
 while(again){
  again=false;
  for(const [a,b] of PA){
   const Q=[[a,b],[b,a]];
   for(let x of V)if(x!==a&&x!==b){
     if(equal([a,x],[b,x]))Q.push([x,x]);
     const sx=sgn(a,b,x);if(!sx)continue;
     for(let y of V)if(y!==x&&y!==a&&y!==b&&sgn(a,b,y)===sx&&equal([a,x],[b,y])&&equal([b,x],[a,y]))Q.push([x,y]);
   }
   for(let i=0;i<Q.length;i++)for(let j=0;j<i;j++){const [x,y]=Q[i],[u,v]=Q[j];if(x===u||y===v)continue;const a0=join([x,u],[y,v],{axis:[a,b],maps:[[x,y],[u,v]]});if(a0&&a0.clash)return a0;if(a0)again=true;}
  }
 }
 return {log,clash:null, O:Object.fromEntries(O)};
}
function low(r,proved,orient){
 const N=17,V=Array.from({length:N},(_,i)=>i),id=(a,b)=>Math.min(a,b)*17+Math.max(a,b),arr=Array.from({length:289},(_,i)=>i),F=i=>arr[i]===i?i:(arr[i]=F(arr[i]));
 let ps=V.flatMap(a=>V.filter(b=>b>a).map(b=>[a,b])); for(const [[a,b],[c,d]] of proved){if(r[a][b]!==r[c][d])return {closed:true,how:'reflection'};arr[F(id(a,b))]=F(id(c,d));}
 let ix=(a,b)=>F(id(a,b)),L=new Int8Array(289),U=new Int8Array(289); for(let a of V)for(let b of V){let g=ix(a,b),v=r[a][b];L[g]=v===5?1:v;U[g]=v===5?5:v;}
 let clauses=[],seen=new Set(),bad=false;function clause(...atoms){
 let m=new Map();for(let [a,b,k=1] of atoms){if(a===b){if(!k)return;continue;}if(U[a]+k<=L[b])return;if(L[a]+k>U[b])continue;let h=2*(289*a+b)+k;m.set(h,[a,b,k]);}if(!m.size){bad=true;return;}let k=[...m.keys()].sort((a,b)=>a-b).join(',');if(!seen.has(k)){seen.add(k);clauses.push([...m.values()]);}}
 const tr=(a,b,c)=>{let p=(a>b)+(a>c)+(b>c);return (orient[[a,b,c].sort((x,y)=>x-y).join(',')]||0)*(p%2?-1:1);};
 for(let a=0;a<17;a++)for(let b=a+1;b<17;b++)for(let c=b+1;c<17;c++)for(let d=c+1;d<17;d++){let q=[a,b,c,d],s=[tr(b,c,d),-tr(a,c,d),tr(a,b,d),-tr(a,b,c)];if(s.includes(0))continue;
 for(let [i,j] of ps){let f=q.map((x,k)=>s[k]>0?[ix(i,x),ix(j,x)]:[ix(j,x),ix(i,x)]);clause(...f);clause(...f.map(([u,v])=>[v,u]));}}
 let visits=0;function solve(lo,hi){if(++visits>1)return true;let again=true,pool;while(again){again=false;pool=[];for(let clause of clauses){let avail=[],ok=false;
  for(let [a,b,k] of clause){if(hi[a]+k<=lo[b]){ok=true;break;}if(lo[a]+k<=hi[b])avail.push([a,b,k]);}if(ok)continue;if(!avail.length)return false;if(avail.length===1){let [a,b,k]=avail[0];if(hi[a]>hi[b]-k){hi[a]=hi[b]-k;again=true;}if(lo[b]<lo[a]+k){lo[b]=lo[a]+k;again=true;}if(lo[a]>hi[a]||lo[b]>hi[b])return false;}pool.push(avail);}}
 return true;} // Stabilized consistent intervals never count as an exclusion.
 return {closed:bad||!solve(L,U),visits,clauses:clauses.length};
}


function test(r){const m=run(r);if(m.clash)return {closed:true,reflection:true};return low(r,m.log.map(x=>x.eq),m.O);}
module.exports={test};
if(require.main===module){let rows=require('node:fs').readFileSync(process.argv[2],'utf8').trim().split('\n').filter(Boolean).map(JSON.parse);let failed=0;for(let [i,r] of rows.entries()){let v=test(r);if(!v.closed)failed++;console.log(i,JSON.stringify(v));}if(failed)process.exitCode=1;}
