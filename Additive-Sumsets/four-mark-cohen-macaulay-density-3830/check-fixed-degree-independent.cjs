"use strict";
// Run: node verify-fixed-degree-acm.cjs
const gcd=(a,b)=>b?gcd(b,a%b):a;
function minCost(b,s,t,cs,ct) {
 const d=new Float64Array(b); d.fill(Infinity); d[0]=0;
 let heap=[[0,0]];
 function push(x) {let i=heap.length;heap.push(x);
  while(i){let p=(i-1)>>1;if(heap[p][0]<=x[0])break;heap[i]=heap[p];i=p;}heap[i]=x;}
 function pop() {const a=heap[0],x=heap.pop();if(heap.length){let i=0;
  for(let j=1;j<heap.length;j=2*i+1){if(j+1<heap.length&&heap[j+1][0]<heap[j][0])j++;if(heap[j][0]>=x[0])break;heap[i]=heap[j];i=j;}heap[i]=x;}return a;}
 while(heap.length){let [D,r]=pop();if(D!==d[r])continue;
  let q=(r+s)%b;if(D+cs<d[q]){d[q]=D+cs;push([d[q],q]);}
  q=(r+t)%b;if(D+ct<d[q]){d[q]=D+ct;push([d[q],q]);}
 }
 return d;
}
function acm(b,a,c){
 const Lo=minCost(b,a,c,a,c), Hi=minCost(b,a,c,b-a,b-c), L=minCost(b,a,c,1,1);
 for(let r=0;r<b;r++)if(Lo[r]+Hi[r]!==b*L[r])return false;
 return true;
}
function fixed(b){let count=0,yes=0;
 for(let a=1;a<b;a++)for(let c=a+1;c<b;c++)if(gcd(gcd(a,c),b)===1){count++;if(acm(b,a,c))yes++;}
 return {b,count,yes};
}
function cumulative(B){let count=0,yes=0;for(let b=3;b<=B;b++){const r=fixed(b);count+=r.count;yes+=r.yes;}return {B,count,yes};}
console.log([fixed(67),fixed(100),fixed(151),fixed(200),fixed(251),cumulative(50)]);
