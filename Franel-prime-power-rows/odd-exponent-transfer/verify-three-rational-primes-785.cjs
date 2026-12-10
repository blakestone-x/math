"use strict";
const ok=(b,m)=>{if(!b)throw Error(m);};
const limit=4913, table=new Uint8Array(3*limit+1).fill(1);table[0]=table[1]=0;
for(let p=2;p*p<table.length;p++)if(table[p])for(let i=p*p;i<table.length;i+=p)table[i]=0;
function factorialVal(n,l){let v=0;while(n){n=Math.floor(n/l);v+=n;}return v;}
function support(P,l,p){
 const n=3*P-1;let total=0,positions=[];
 const top=factorialVal(n,l);
 for(let j=0;j<=n;j++){
  const x=top-factorialVal(j,l)-factorialVal(n-j,l);
  ok(x===0||x===1,"valuation higher than one");
  if(x===1){positions.push(j);const i=Math.floor(j/P),k=j%P;total+=(i===1?-2:1)*(k%2?-1:1);}
 }
 ok(total%p!==0,"irregular coefficient vanished");return {total,positions};
}
const exceptions=new Map([[5,3],[13,23],[17,29],[29,47],[37,59]]);
let count=0,profiles=0,starts=[];
for(let p=5;p<limit;p++)if(table[p]){
 let power=1, irregular=false;
 for(let e=0;e<p-1;e++,power=2*power%p)if(e%2===1&&power===p-2)irregular=true;
 for(let P=p;irregular&&P<limit;P*=p){
  const U=P/p;
  let l=Math.floor(2*P/3)+1;
  while(4*l<3*P&&!table[l])l++;
  if(4*l>=3*P){
   ok(p===P&&exceptions.has(p),"missing exceptional pair");
   l=exceptions.get(p);exceptions.delete(p);
   starts.push([p,l,support(P,l,p).total]);
  }
  ok(table[l]&&l>3*U-1&&l<=3*P-1&&(p-1)%l!==0&&l!==p,"bad isolated prime");
  const r=support(P,l,p);profiles+=r.positions.length;
  count++;
 }
}
ok(count===284&&!exceptions.size,"case coverage");
const bottom=support(5,3,5);
let b=1n,direct=[];
for(let j=0;j<=14;j++){
 if(j)b=b*BigInt(15-j)/BigInt(j);
 if(b%3n===0n){ok(b%9n!==0n,"bottom valuation");direct.push(j);}
}
ok(JSON.stringify(bottom.positions)===JSON.stringify(direct)&&JSON.stringify(direct)==="[6,7,8]","bottom direct Pascal replay");
console.log(JSON.stringify({count,profiles,exceptions:starts,bottom:direct}));
