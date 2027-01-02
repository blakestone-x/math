// Exact finite diagnostic, standalone Node.js.
const assert=(x,m)=>{if(!x)throw Error(m)};
function pc(x){let n=0;while(x){n+=x&1;x>>=1}return n}
const table={};for(let d=3;d<=8;d++){
 const C=Array(1<<d).fill(0);
 for(let x=0;x<1<<d;x++){
  if(x===0||x===(1<<d)-1)continue;
  let z=0;for(let i=0;i<d;i++)z|=(((x>>i)^(x>>((i+d-1)%d)))&1)<<i;
  C[z]++;
 }
 for(let z=0;z<C.length;z++)assert(C[z]===((z!==0&&pc(z)%2===0)?2:0),"local d="+d);
 table[d]=C;
}
function check(n,E,d){
 const incidence=Array.from({length:n},()=>[]);
 E.forEach(([u,v],i)=>{incidence[u].push(i);incidence[v].push(i)});
 assert(incidence.every(a=>a.length===d),"regular");
 let baseline=0n, projected=0n;
 for(let mask=0;mask<2**E.length;mask++){
  const h=incidence.map(a=>a.reduce((s,e)=>s+((mask>>e)&1),0));
  if(h.every(w=>d===3?w===1:w===0||w===2))baseline++;
  let product=1n;
  for(const a of incidence){
   let z=0;a.forEach((e,i)=>{z|=(1-((mask>>e)&1))<<i});
   product*=BigInt(table[d][z]);
  }
  projected+=product;
 }
 assert(projected===(1n<<BigInt(n))*baseline,"global count");
 return [n,E.length,String(baseline),String(projected)];
}
const K4=[];for(let u=0;u<4;u++)for(let v=u+1;v<4;v++)K4.push([u,v]);
const K33=[];for(let u=0;u<3;u++)for(let v=3;v<6;v++)K33.push([u,v]);
const cube=[];for(let u=0;u<8;u++)for(let j=0;j<3;j++){let v=u^(1<<j);if(u<v)cube.push([u,v])}
const petersen=[];for(let i=0;i<5;i++){petersen.push([i,(i+1)%5],[i,5+i],[5+i,5+(i+2)%5])}
const oct=[];for(let u=0;u<6;u++)for(let v=u+1;v<6;v++)if(Math.floor(u/2)!==Math.floor(v/2))oct.push([u,v]);
const doubledTriangle=[[0,1],[0,1],[1,2],[1,2],[2,0],[2,0]];
const loopPair=[[0,0],[1,1],[0,1],[0,1]];
console.log("PASS local truth tables d=3..8", JSON.stringify([check(4,K4,3),check(6,K33,3),check(8,cube,3),check(10,petersen,3),check(6,oct,4),check(3,doubledTriangle,4),check(2,loopPair,4),check(1,[[0,0],[0,0]],4)]));