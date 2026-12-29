// Equilateral finite torus subgroups: exact rational-radical signatures.
// Run: node author-checker.js ; only small exact integers are used.
function gcd(a,b){while(b)[a,b]=[b,a%b];return a}
const lcm=(a,b)=>a*b/gcd(a,b);
let seed=81233;
const rand=n=>((seed=(Math.imul(seed,1664525)+1013904223)>>>0)>>>10)%n;
const groups=[[2],[3],[4],[5],[6],[7],[8],[9],[10],[11],[12],
 [2,2],[2,3],[2,4],[2,5],[3,3],[3,6],[4,4],[5,5],
 [2,2,2],[2,2,3],[3,3,3],[2,2,2,2]];
let fixtures=0,exps=0,eq=0,tuples=0,comp=0;
for(const D of groups){
 const m=D.reduce(lcm,1),N=D.reduce((a,b)=>a*b,1);
 const vec=i=>D.map(d=>{const j=i%d;i=Math.floor(i/d);return j});
 const enc=a=>a.reduceRight((x,r,i)=>x*D[i]+r,0);
 const V=Array.from({length:N},(_,i)=>vec(i));
 const chars=V.filter((a,i)=>i&&i<=enc(a.map((x,j)=>(D[j]-x)%D[j])));
 const vals=V.slice(1).map(x=>chars.map(a=>{
   const r=x.reduce((s,v,j)=>s+v*a[j]*(m/D[j]),0)%m;
   return Math.min(r,m-r);
 }));
 const elementary=D.every(d=>d===D[0])&&Array.from({length:D[0]-2},(_,i)=>i+2).every(i=>D[0]%i!==0);
 const weights=[];
 if(chars.length<=8){
   for(let i=0;i<3**chars.length;i++){let j=i;weights.push(chars.map(()=>{const r=j%3;j=Math.floor(j/3);return r}));}
 }else for(let i=0;i<160;i++)weights.push(chars.map(()=>rand(4)));
 for(let c=1;c<=3;c++)weights.push(chars.map(()=>c));
 for(const w of weights){
   if(w.every(x=>x===0))continue;
   const expected=elementary&&w.every(v=>v===w[0]);
   fixtures++;if(!elementary)comp++;
   for(const b of [2,3,4,5]){
     const a=b+1,rad=[];
     for(let i=0;i<=Math.floor(m/2);i++){
       let u=i,f=1,r=1;
       if(i===0){rad.push([0,0]);continue;}
       for(let p=2;p<=u;p++){let j=0;while(u%p===0){u/=p;j++;}f*=p**Math.floor(j/b);r*=p**(j%b);}
       rad.push([r,f**a]);
     }
     let ref=null,same=true,positive=false;
     for(const row of vals){
       const s=new Map();
       row.forEach((r,j)=>{if(r&&w[j]){const [key,coef]=rad[r];s.set(key,(s.get(key)||0)+coef*w[j]);}});
       tuples++;
       const key=[...s].sort((a,b)=>a[0]-b[0]).map(x=>x.join(":")).join(",");
       if(ref===null){ref=key;positive=!!key;}else if(key!==ref){same=false;break;}
     }
     if((same&&positive)!==expected)throw Error(JSON.stringify({D,w,b,expected,ref}));
     exps++;if(same&&positive)eq++;
   }
 }
}
console.log(JSON.stringify({groups:groups.length,fixtures,exps,eq,tuples,comp}));
// {"groups":23,"fixtures":7301,"exps":29204,"eq":196,"tuples":477888,"comp":4216}

