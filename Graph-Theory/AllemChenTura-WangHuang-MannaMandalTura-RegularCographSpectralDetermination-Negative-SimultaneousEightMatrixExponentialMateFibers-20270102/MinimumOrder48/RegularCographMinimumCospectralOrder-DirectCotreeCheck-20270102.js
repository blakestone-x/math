const N=48;
const C=Array.from({length:N+1},()=>[]),D=Array.from({length:N+1},()=>[]);
let counter=0;
const leaf={n:1,d:0,s:[0],id:counter++,shape:"v"};
C[1].push(leaf);
const make=(n,d,s,tag,kids)=>({n,d,s:s.sort((a,b)=>a-b),id:counter++,shape:tag+"("+kids.map(x=>x.shape).join(",")+")"});
function enumerate(n,list,emit){
 const bag=[];
 function rec(left,start){
  if(!left){if(bag.length>=2)emit(bag);return;}
  for(let i=start;i<list.length;i++){
   const x=list[i];if(x.n>left)break;
   bag.push(x);rec(left-x.n,i);bag.pop();
  }
 }
 rec(n,0);
}
for(let n=2;n<=N;n++){
 for(let d=0;2*(d+1)<=n;d++){
  const list=C.slice(1,n).flat().filter(x=>x.d===d && x.n<=n-d-1);
  enumerate(n,list,bag=>D[n].push(make(n,d,bag.flatMap(x=>x.s),"U",bag)));
 }
 for(let c=1;2*c<=n;c++){
  const list=[leaf,...D.slice(2,n).flat()].filter(x=>x.n-x.d===c && x.n<=n-c);
  enumerate(n,list,bag=>{
   const s=bag.flatMap(x=>{if(x.s.at(-1)!==x.d)throw Error("degree");return x.s.slice(0,-1);});
   s.push(...Array(bag.length-1).fill(-c),n-c);
   C[n].push(make(n,n-c,s,"J",bag));
  });
 }
}
const hits=[];
for(let n=1;n<=N;n++){
 const m=new Map();
 for(const x of C[n]){
  const k=x.s.join(",");const v=m.get(k)||[];v.push(x);m.set(k,v);
 }
 for(const v of m.values())if(v.length>1)hits.push({n,d:v[0].d,s:v[0].s,shapes:v.map(x=>x.shape)});
}
const earlier=C.slice(1,48).reduce((a,b)=>a+b.length,0);
if(earlier!==3946||C[48].length!==691||hits.length!==6||hits.some(h=>h.n!==48||h.shapes.length!==2))throw Error("unexpected census");
console.log(JSON.stringify({earlier,last:C[48].length,counts:C.map(x=>x.length),hits}));
