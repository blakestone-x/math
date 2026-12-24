// Independent exact combinatorial replay of crossing-index weights, k=2..4, N=8.
// Enumerate all N! permutations directly with LIS patience tails, and compare
// against Young diagram paths stopped at the kth first-row arrival and
// weighted by f^lambda N!/|lambda|!. Uses only integer arithmetic.
const N=8;
const factorial=[1]; for(let n=1;n<=N;n++)factorial[n]=factorial[n-1]*n;
function check(b,s){if(!b)throw Error(s);}
function hookCount(shape) {
 let size=shape.reduce((a,b)=>a+b,0), hooks=1;
 for(let i=0;i<shape.length;i++)for(let j=0;j<shape[i];j++) {
  let h=shape[i]-j;
  for(let k=i+1;k<shape.length;k++)if(shape[k]>j)h++;
  hooks*=h;
 }
 check(factorial[size]%hooks===0,"noninteger hook count");
 return factorial[size]/hooks;
}
function add(map,key,w){map.set(key,(map.get(key)||0)+w);}
for(let k=2;k<=4;k++) {
 const observed=new Map(), predicted=new Map();
 function onePerm(a) {
  const tails=[], cross=[];
  for(let i=0;i<N;i++) {
   let j=0; while(j<tails.length && tails[j]<a[i])j++;
   if(j===tails.length)cross.push(i+1);
   tails[j]=a[i];
   if(cross.length===k) {add(observed,cross.join(","),1);return;}
  }
  add(observed,"miss",1);
 }
 function perms(a,unused) {
  if(!unused.length){onePerm(a);return;}
  for(let i=0;i<unused.length;i++)perms(a.concat(unused[i]),unused.slice(0,i).concat(unused.slice(i+1)));
 }
 perms([],Array.from({length:N},(_,i)=>i));
 function visit(shape,cross,m) {
  if(cross.length===k) {
   add(predicted,cross.join(","),hookCount(shape)*factorial[N]/factorial[m]);
   return;
  }
  if(m===N) {add(predicted,"miss",hookCount(shape));return;}
  for(let i=0;i<=shape.length;i++) {
   if(i>0 && i<shape.length && shape[i]>=shape[i-1])continue;
   const a=shape.slice(); if(i===a.length)a.push(1);else a[i]++;
   const b=i===0?cross.concat(m+1):cross;
   visit(a,b,m+1);
  }
 }
 visit([],[],0);
 check(observed.size===predicted.size,"support mismatch");
 for(const [key,v] of observed)check(predicted.get(key)===v,"count mismatch "+k+" "+key);
 check([...predicted.values()].reduce((a,b)=>a+b,0)===factorial[N],"total mismatch");
 console.log("k",k,"distinct bins",predicted.size,"miss",predicted.get("miss")||0,"PASS all",factorial[N],"permutations");
 if(k===3){
  const c11=observed.get("1,2,3"), c21=observed.get("1,3,4");
  let c1=0,c2=0; // B2=2 and B2=3 count known from 2- and 3-prefix orders
  c1=factorial[N]/2;c2=factorial[N]/3;
  check(3*c11===c1 && 8*c21===3*c2,"conditional count mismatch");
  console.log("conditional D3=1: D2=1",c11+"/"+c1,"D2=2",c21+"/"+c2);
 }
}
