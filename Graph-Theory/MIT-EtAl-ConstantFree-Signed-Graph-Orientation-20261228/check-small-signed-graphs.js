// Deterministic finite sanity check, not proof.
// Run with node. Compares arbitrary {h,h±3} feasibility with one-defect rule.
let rng=812734;
function rand(n){rng^=rng<<13;rng^=rng>>>17;rng^=rng<<5;return (rng>>>0)%n}
let tests=0, odd=0, sat=0, mismatch=null;
for(let trial=0;trial<1500;trial++){
 let n=1+rand(4),d=Array.from({length:n},()=>6+2*rand(2)),h=d.map(x=>x/2), flags=Array.from({length:n},()=>rand(4)),p=[];
 for(let i=0;i<n;i++)for(let j=0;j<d[i];j++)p.push(i);
 for(let i=p.length-1;i>0;i--){let j=rand(i+1);[p[j],p[i]]=[p[i],p[j]]}
 let es=[];
 for(let i=0;i<p.length;i+=2)es.push([p[i],p[i+1],rand(2)]);
 let reach=new Set([0]);
 for(let i=0;i<n;i++)for(let[a,b,s]of es)if(reach.has(a)||reach.has(b)){reach.add(a);reach.add(b)}
 if(reach.size<n)continue;
 let signOdd=es.reduce((z,e)=>z^(1^e[2]),0),allowed=h.map((x,i)=>new Set([x,...(flags[i]&1?[x-3]:[]),...(flags[i]&2?[x+3]:[])]));
 let exists=false,one=false;let arr=new Int8Array(n);
 for(let mask=0;mask<1<<es.length;mask++){
   arr.fill(0);
   for(let k=0;k<es.length;k++){let[a,b,s]=es[k],v=mask>>k&1;arr[a]+=v;arr[b]+=v^s}
   let valid=true,def=0;
   for(let j=0;j<n;j++){if(!allowed[j].has(arr[j])){valid=false;break}if(arr[j]!==h[j])def++}
   if(valid){exists=true;if(def===(signOdd?1:0)){one=true;break}}
 }
 tests++;if(signOdd)odd++;if(exists)sat++;
 if(exists!==one){mismatch={n,d,flags,es,signOdd,exists,one};break}
}
console.log({tests,odd,sat,mismatch});
// Observed {tests:1494,odd:743,sat:1254,mismatch:null}.
