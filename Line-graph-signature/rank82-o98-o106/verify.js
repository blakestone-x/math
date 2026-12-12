'use strict';
const ceil=a=>Math.ceil(5*a/19);
const g=a=>a===3?1:a===11?3:Math.ceil(5*(a+1)/19);
const old={"18":6,"33":10,"37":11,"38":11,"52":15,"56":16,"67":19,"71":20,"75":21,"82":23,"86":24,"90":25,"94":26,"101":28,"105":29,"109":30,"113":31,"116":32,"120":33,"124":34,"128":35,"131":36,"132":36,"134":37,"135":37,"139":38,"143":39};
const oldScore=a=>Math.max(g(a),old[a]||0);
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);

function verifyFactor(a,T,expectedCounts,expectedForest){
 function feasible(A){
  for(let n=1;2*n<=A+1;n++){
   const m=4*n-A-1;
   if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))return true;
  }
  return false;
 }
 const bridge=[],cut=[],square=[];
 let dual=0;
 for(let type=0;type<=1;type++)for(let x=3;2*x<=a-type;x++){
  const y=a-type-x;
  if(!feasible(x)||!feasible(y)||type&&x===3||g(x)+g(y)>=T)continue;
  if(type&&ceil(x)+ceil(y)===T-1&&ceil(x+2)>ceil(x)&&ceil(y+2)>ceil(y)){dual++;continue;}
  if(oldScore(x)+oldScore(y)>=T){(type?cut:bridge).push([x,y]);continue;}
  if(type&&a===48&&x===11&&3+oldScore(y+2)>=T){square.push([x,y]);continue;}
  throw Error(['split',a,type,x,y]);
 }
 const counts=[bridge.length,dual,cut.length,square.length];
 if(!eq(counts,expectedCounts))throw Error([a,counts,bridge,cut,square]);
 // Original triangle-free subcubic block cap (C: one block; B: union of blocks).
 const maxN=Math.floor(2*(a+1)/5),maxR=3*maxN-a;
 const C=Array.from({length:maxN+1},()=>Array(maxR+1).fill(-999)),B=C.map(row=>row.slice());
 for(let o=0;o<=maxN;o++){
  B[o][0]=C[o][0]=0;
  for(let r=1;r<=maxR;r++){
   const min=r===1?4:r===2?5:Math.max(6,2*(r-1));
   if(o>=min){
    const base=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
    C[o][r]=Math.max(base,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999);
   }
   if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);
   B[o][r]=C[o][r];
   for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)
    if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
  }
 }
 const forest=[];
 for(let n=Math.ceil((a+1)/3);n<=maxN;n++){
  const r=3*n-a,b=C[n][r];
  if(!Number.isInteger(b)||b<0||n-b<T)throw Error(['subcubic',a,n,r,b]);
  forest.push(n-b);
 }
 if(!eq(forest,expectedForest))throw Error([a,forest]);
 console.log('factor',a,T,'bridge/dual/cut/square',counts.join('/'),forest.join(','));
}
verifyFactor(48,14,[1,2,0,1],[15,14,14]);
verifyFactor(146,40,[9,10,15,0],[48,47,45,43,41,40,40,40,40,40]);
verifyFactor(147,40,[0,8,0,0],[48,46,44,42,41,41,40,40,40,40]);

// Factor 145 is a separate proved input. The other added scores were audited above.
const extra={48:14,145:40,146:40,147:40};
const score=a=>Math.max(oldScore(a),extra[a]||0);

function bdCharge(B){
 let mx=0;
 for(let v=0;6*v<=B;v++)mx=Math.max(mx,3*v+Math.floor((B-6*v)/4));
 return mx;
}
function exactCharge(O,t){
 if(O===98&&t===10)return bdCharge(3*t-2);
 if(O===102&&t===6)return bdCharge(3*t-2);
 if(O===102&&t===4)return Math.max(Math.floor((3*t-2)/4),3+Math.floor((3*t-2-8)/4));
 if(O===104&&t===3)return 0;
 return null;
}

// Labels are (ordinary boundary, quartic potential), with the weakest local score
// among compatible shore triples. Global ordinary orders/marks are not enumerated.
function row(O,R,t){
 const budget=3*t,B=(O+R-t)/2+81+t;
 if(t<=1){
  if(score(B-1)<40)throw Error(['connected',O,R,t,B-1]);
  return [O,R,t,'literal',B-1,score(B-1)];
 }
 if(5*R-2*t<138)return [O,R,t,'linear'];
 const eta=exactCharge(O,t);
 if(eta!==null){
  if(5*(R-t)+2*eta>=138)throw Error(['charge',O,R,t,eta]);
  return [O,R,t,'exact-charge',eta];
 }
 const opts=Array.from({length:budget+1},()=>new Map());
 for(let b=2;b<=budget;b++)for(let o=Math.max(2,b-2);o<=O-t;o++){
  if((o-b)%2)continue;
  const tree=o===b-2;
  if(tree&&(t===2&&o===2||t===3&&o<=3))continue;
  if(!tree&&o<Math.max(({2:14,3:13,4:12,5:11}[b]||6),t===3?9:t===4?8:0))continue;
  for(let s=o%2;s<=Math.min(o,R);s+=2){
   const n=(o+s)/2,m=(2*o+s-b)/2,P=4*n-m;
   if(P>B||m<(tree?n-1:n)||m>Math.min(2*n,Math.floor(n*n/4)))continue;
   const f=Math.max(tree?n:0,score(P-1));
   const prev=opts[b].get(P);
   if(prev===undefined||f<prev)opts[b].set(P,f);
  }
 }
 const dp=Array.from({length:budget+1},()=>Array(B+1).fill(Infinity));
 dp[0][0]=0;
 for(let b=0;b<=budget;b++)for(let p=0;p<=B;p++){
  if(!Number.isFinite(dp[b][p]))continue;
  for(let a=2;a<=budget-b;a++)for(const [P,f] of opts[a]){
   if(p+P<=B)dp[b+a][p+P]=Math.min(dp[b+a][p+P],dp[b][p]+f);
  }
 }
 const ans=dp[budget][B];
 if(!Number.isFinite(ans)||ans<40)throw Error([O,R,t,ans]);
 return [O,R,t,'ledger',opts.reduce((s,m)=>s+m.size,0),ans];
}
for(let O=98;O<=106;O+=2){
 const R=81-O/2;
 let t=R%2;
 for(;t<=Math.floor(R/3);t+=2)console.log(row(O,R,t).join(' '));
 if(5*R-2*t>=138)throw Error(['outside',O,R,t]);
}
