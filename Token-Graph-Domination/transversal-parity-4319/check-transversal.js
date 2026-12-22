// Exact arithmetic for the transversal polynomial in the accompanying theorem.
function verify(){
const A=(b)=>{if(!b)throw Error("certificate failure");};
for(const r of [7,8]){
 const l=r-1, p=new Map();
 const key=(a)=>a.slice().sort((x,y)=>x-y).join(",");
 function exp(a,c){
  if(!c)return;
  let box=[];
  function go(j){if(j===a.length){let k=key(box);p.set(k,(p.get(k)||0)+c);return;}for(let i=0;i<=a[j];i++){box.push(i);go(j+1);box.pop();}}
  go(0);
 }
 for(let a=0;a<r;a++)for(let b=0;b<r;b++)for(let c=0;c<r;c++)for(let d=0;d<r;d++)for(let e=4;e<r;e++)
  exp([a,b,c,d,e],3+40*Number(a===b&&b===c&&c===d)-32*Number(b===c&&c===d)-192*Number(a<b&&b<c&&c<d));
 for(let a=0;a<r;a++)for(let b=a+1;b<r;b++)for(let c=b+1;c<r;c++)for(let d=c+1;d<r;d++)for(let e=d+1;e<r;e++)exp([a,b,c,d,e],384);
 const get=(...a)=>p.get(key(a))||0;
 const debts=Array.from({length:r},()=>[0n,1n]);
 const debt=(j,n,d)=>{A(n>=0&&d>0);n=BigInt(n);d=BigInt(d);let [a,b]=debts[j];debts[j]=[a*d+n*b,b*d];};
 let covered=new Set;
 for(let i=0;i<l;i++)for(let j=i+1;j<l;j++){
  const b=-get(i,j,l,l,l);if(b<=0)continue;
  const q=get(i,i,j,l,l);debt(j,b*b,4*q);covered.add(key([i,j,l,l,l]));
 }
 for(let i=0;i<l;i++) {
  let b=-get(i,l,l,l,l), q=get(i,i,l,l,l);
  if(r===8&&i===2){
   A(b===12&&q===-8&&get(i,i,i,l,l)===928);
   A(600*8>=97*49);debt(l,200,343);covered.add(key([i,i,l,l,l]));covered.add(key([i,l,l,l,l]));
  }else{
   if(q<0){debt(i,q*q,4*get(i,i,i,l,l));covered.add(key([i,i,l,l,l]));}
   if(b>0){debt(l,b*b,4*q);covered.add(key([i,l,l,l,l]));}
  }
 }
 for(let j=0;j<=l;j++){
   const [n,d]=debts[j];
   // A y_j l^4 coefficient that is negative has already been absorbed.
   if(n>0n) A(BigInt(get(j,l,l,l,l))*d>n);
 }
 for(const [k,v] of p)if(v<0) A(covered.has(k));
 for(let i=0;i<=l-2;i++)A(get(i,i,i,i,i)>0);
 console.log({r,coefficients:p.size,negative:covered.size,cost:debts.map(([a,b])=>Number(a)/Number(b))});
}
}
verify();
