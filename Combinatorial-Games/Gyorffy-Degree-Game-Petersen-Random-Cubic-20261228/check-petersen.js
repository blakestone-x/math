// Exact finite minimax (Node.js); no random numbers or symmetry assumptions.
const E=[];
for(let i=0;i<5;i++){
 E.push([i,(i+1)%5]); E.push([i+5,(i+2)%5+5]); E.push([i,i+5]);
}
const st=Array(10).fill(0);
E.forEach(([u,v],i)=>{st[u]|=1<<i;st[v]|=1<<i});
if(E.length!==15||st.some(s=>s.toString(2).replace(/0/g,"").length!==3))throw Error("graph");
const all=(1<<E.length)-1,memo=new Map();let calls=0;
function F(M,B,T){
 if(st.some(s=>(s&M)===s))return 0;
 if(st.every(s=>s&B))return Infinity;
 const S=all^(M|B);if(!S)return Infinity;
 const key=M+(B*2+Number(T))*32768;
 if(memo.has(key))return memo.get(key);
 calls++;let v=T?Infinity:-1;
 for(let U=S;U;U&=U-1){
  const e=U&-U;
  const z=T?1+F(M|e,B,false):F(M,B|e,true);
  v=T?Math.min(v,z):Math.max(v,z);
  if(T&&v===1||!T&&v===Infinity)break;
 }
 memo.set(key,v);return v;
}
const value=F(0,0,true), initial=E.map((_,i)=>F(1<<i,0,false));
if(value!==6||initial.some(x=>x!==5))throw Error("unexpected exact outcome");
console.log(JSON.stringify({E,value,calls,initial}));
