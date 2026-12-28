// Run: node check_two_pass.js. Independent exhaustive finite test, not the universal proof.
const gcd=(a,b)=>b?gcd(b,a%b):a;
function brute(w,d){
 const r=w.length/d,memo=new Set();
 function f(i,a){
  if(i===w.length)return a.every(x=>x===a[0]);
  const key=i+"|"+a.slice().sort().join(",");
  if(memo.has(key))return false;
  memo.add(key);const seen=new Set();
  for(let j=0;j<d;j++){
   if(a[j].length>=r||seen.has(a[j]))continue;
   seen.add(a[j]);const z=a.slice();z[j]+=w[i];
   if(z.some(x=>z.some(y=>!x.startsWith(y)&&!y.startsWith(x))))continue;
   if(f(i+1,z))return true;
  }return false;
 }return f(0,Array(d).fill(""));
}
let checks=0,errors=0;
function rec(m,A,B,i,n){
 if(i===m){
  const T=A.map((x,j)=>x+B[j]);
  if(T.some(x=>x===0)||n===0)return;
  const g=T.reduce(gcd),w=A.map((x,j)=>String(j).repeat(x)).join("")+B.map((x,j)=>String(j).repeat(x)).join("");
  for(let d=1;d<=g;d++)if(g%d===0){
   const result=A.every(x=>x%d===0)||A.slice(0,-1).every((x,j)=>Math.floor(d*x/T[j])>=Math.ceil(d*A[j+1]/T[j+1]));
   checks++;if(result!==brute(w,d)){errors++;console.error({A,B,d,result});}
  }return;
 }
 for(let a=0;a<=12-n;a++)for(let b=0;b<=12-n-a;b++)rec(m,[...A,a],[...B,b],i+1,n+a+b);
}
for(let m=1;m<=3;m++)rec(m,[],[],0,0);
console.log({checks,errors});if(errors||checks!==18249)process.exit(1);
