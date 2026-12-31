/* Exact supplemental Weyl-group checks on closed symmetric root subsets. */

function vecKey(a){return a.join(',')}
function add(a,b){return a.map((x,i)=>x+b[i])}
function dot(a,b){return a.reduce((s,x,i)=>s+x*b[i],0)}
function scale(a,c){return a.map(x=>c*x)}
function roots(type,n){
 let R=[], e=i=>Array.from({length:n},(_,j)=>i===j?1:0);
 if(type==="G"){for(let i=0;i<3;i++)for(let j=0;j<3;j++)if(i!==j)R.push(add(e(i),scale(e(j),-1)));for(let i=0;i<3;i++)for(let sg of [-1,1])R.push(Array.from({length:3},(_,j)=>sg*(i===j?2:-1)));return R}
 for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)for(let a of [-1,1])for(let b of [-1,1])if(type!=="A"||a!==b)R.push(add(scale(e(i),a),scale(e(j),b)));
 if(type==="B"||type==="C")for(let i=0;i<n;i++)for(let a of [-1,1])R.push(scale(e(i),a*(type==="C"?2:1)));
 return R
}
function run(type,n){
 let r=roots(type,n),idx=new Map(r.map((x,i)=>[vecKey(x),i])),pos=r.filter(v=>v.find(x=>x!==0)>0),pidx=new Map();
 pos.forEach((v,i)=>{pidx.set(vecKey(v),i);pidx.set(vecKey(scale(v,-1)),i)});
 let refl=pos.map(a=>r.map(b=>{let numerator=-2*dot(a,b),denominator=dot(a,a);if(numerator%denominator!==0)throw Error("nonintegral Cartan coefficient");return idx.get(vecKey(add(b,scale(a,numerator/denominator))));}));
 if(refl.some(p=>p.some(x=>x===undefined)||new Set(p).size!==r.length)) throw Error("reflection");
 let ident=r.map((_,i)=>i), compose=(a,b)=>a.map(x=>b[x]);
 function order(gs){let queue=[ident],seen=new Set([vecKey(ident)]);for(let i=0;i<queue.length;i++)for(let g of gs){let p=compose(queue[i],g),k=vecKey(p);if(!seen.has(k)){seen.add(k);queue.push(p)}}return queue.length}
 let full=order(refl),closed=0,proper=0,maxProper=0,subsets=1<<pos.length;
 for(let mask=0;mask<subsets;mask++){
  let rs=r.filter(v=>mask>>pidx.get(vecKey(v))&1),ok=true;
  for(let a of rs)for(let b of rs){let s=vecKey(add(a,b));if(idx.has(s)&&!(mask>>pidx.get(s)&1))ok=false;}
  if(!ok)continue;closed++;let w=order(refl.filter((_,i)=>mask>>i&1));if(mask!==subsets-1){proper++;maxProper=Math.max(maxProper,w);if(w>=full)throw Error("proper equal");}
 }
 return {type,n,positive:pos.length,subsets,closed,proper,full,maxProper}
}
console.log(JSON.stringify([run("A",3),run("A",4),run("B",2),run("B",3),run("C",3),run("D",4),run("G",3)],null,2));

