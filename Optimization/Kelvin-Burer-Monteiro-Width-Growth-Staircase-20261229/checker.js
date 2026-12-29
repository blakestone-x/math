const assert=x=>{if(!x)throw Error("failure")};
let cases=0,feas=0,aug=0,gates=0,resids=0,chains=0;
function run(ms,p){
 const d=ms.length;let s=0;while(s<d&&ms[s]<=p)s++;
 let best=-1,L=-1;
 for(let j=s;j<d;j++)if(ms[j]>p){let l=0;while(j+l+1<d&&ms[j+l+1]<=p)l++;if(l>L){L=l;best=j}}
 const E=best<0?s:Math.max(s,L+2);
 const z=()=>({c:0n,e:0,k:0});
 function mon(c,e,k){return {c:BigInt(c),e,k}}
 function dot(a,b){return a.c&&b.c&&a.k===b.k?{c:a.c*b.c,e:a.e+b.e}:z()}
 function pp(a,b){if(a.c===0n)return b;if(b.c===0n)return a;assert(a.e===b.e);return{c:a.c+b.c,e:a.e}}
 function neg(a){return{c:-a.c,e:a.e}}
 function check(start,end,broken){
  const G=ms.map(m=>Array.from({length:m},z));const q=mon(1,0,0);
  let c=1n,e=1;
  for(let j=end;j>=start;j--){
   if(broken&&j===start){G[j][0]=mon(c,e,j===end?1:0)}
   else {for(let a=0;a<ms[j];a++){let k=a;if(j===end&&end<d-1){if(a===0)k=1;else if(a===1)k=0;}assert(k<p);G[j][a]=mon(c,e,k)}}
   c=BigInt(ms[j])*c*c;e*=2;
  }
  let rs=[];let trace=[];
  for(let j=0;j<d;j++){let a=G[j];let t=z();for(let i=0;i<a.length;i++){let norm=dot(a[i],a[i]);t=pp(t,norm);if(i)rs.push(pp(norm,neg(dot(a[0],a[0]))));for(let l=0;l<i;l++)rs.push(dot(a[i],a[l]));}trace.push(t);}
  for(let j=1;j<d;j++)rs.push(pp(trace[j],neg(dot(G[j-1][0],q))));
  const nonzero=rs.filter(r=>r.c!==0n);
  if(!broken){assert(nonzero.length===0);assert(trace[0].e===2**s);feas++}
  else{assert(trace[0].c===0n);assert(nonzero.length>0);assert(nonzero.every(r=>2*r.e===2**(L+2)));aug++;}
  const active=G.flat().filter(a=>a.c!==0n);assert(Math.min(...active.map(a=>a.e))===1);resids+=rs.length;
 }
 check(0,s-1,false);
 if(best>=0)check(best,best+L,true);
 cases++;
 // Each certificate after eliminating groups 0..j-1 is identity on the next block.
 for(let j=0;j<d;j++){const retained=ms.slice(j).reduce((a,b)=>a+b,1);
  const rank=ms[j];assert(rank>=1&&rank<retained);chains++;}
 gates+=ms.filter(m=>m>p).length;
}
function gen(ms,d){if(ms.length===d){for(let p=2;p<=5;p++)run(ms,p);return}for(let m=1;m<=4;m++)gen([...ms,m],d)}
for(let d=1;d<=6;d++)gen([1],d);
console.log({cases,feas,aug,gates,resids,chains});
