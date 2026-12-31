// F3^2 four arbitrary matrix shifts (translate first to zero).
const add=(a,b)=>(a%3+b%3)%3+3*((Math.floor(a/3)+Math.floor(b/3))%3),neg=a=>add(a,a);
function mul(a,b,x){return add(x%3===0?0:x%3===1?a:neg(a),Math.floor(x/3)===0?0:Math.floor(x/3)===1?b:neg(b))}
const M=[];for(let a=0;a<9;a++)for(let b=0;b<9;b++){let t=Array.from({length:9},(_,x)=>mul(a,b,x));M.push({a,b,t})}
const GL=M.map((m,i)=>new Set(m.t).size===9?i:-1).filter(i=>i>=0);
const isGL=new Uint8Array(81);for(let i of GL)isGL[i]=1;
const plus=(i,j)=>add(M[i].a,M[j].a)*9+add(M[i].b,M[j].b);
let total=0,min=GL.length,sum=0;
for(let i=0;i<81;i++)for(let j=i;j<81;j++)for(let k=j;k<81;k++){
let n=0;for(let B of GL)if(isGL[plus(B,i)]&&isGL[plus(B,j)]&&isGL[plus(B,k)])n++;
if(!n)throw Error("counterexample "+[i,j,k]);
total++;min=Math.min(min,n);sum+=n;
}
console.log(JSON.stringify({GL:GL.length,total,min,sum,status:"PASS"}));