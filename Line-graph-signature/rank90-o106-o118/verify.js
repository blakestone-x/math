'use strict';
const g=a=>a===3?1:a===11?3:Math.ceil(5*(a+1)/19);
const c=a=>Math.ceil(5*a/19);
const old={"15":5,"18":6,"29":9,"33":10,"37":11,"44":13,"48":14,"51":15,"52":15,"55":16,"56":16,"59":17,"63":18,"67":19,"71":20,"74":21,"75":21,"78":22,"82":23,"85":24,"86":24,"89":25,"90":25,"93":26,"94":26,"97":27,"98":28,"101":28,"105":29,"108":30,"109":30,"112":32,"113":31,"115":32,"116":32,"118":33,"119":33,"120":33,"123":34,"124":34,"126":35,"127":35,"128":35,"130":36,"131":36,"132":36,"134":37,"135":37,"137":38,"138":38,"139":38,"141":39,"142":39,"143":39,"144":40,"145":40,"146":40,"147":40,"148":41,"149":41,"150":41,"151":41,"152":42,"153":42,"154":42,"156":43,"157":43,"158":43};
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);

// Published proper-block recurrence with just the factor-15 literal clamp.
function properBound(limitN,limitR){
 const C=Array.from({length:limitN+1},()=>Array(limitR+1).fill(-999)),B=C.map(row=>row.slice());
 for(let n=0;n<=limitN;n++){
  B[n][0]=C[n][0]=0;
  for(let r=1;r<=limitR;r++){
   const min=r===1?4:r===2?5:Math.max(6,2*(r-1));
   if(n>=min&&n-2*r+2>=1){
    const base=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
    C[n][r]=Math.max(base,n>=4&&r>=3&&B[n-4][r-2]>=0?1+B[n-4][r-2]:-999);
    if(n===6&&r===3)C[n][r]=Math.min(C[n][r],n-old[15]);
   }
   if(n)C[n][r]=Math.max(C[n][r],C[n-1][r]);
   B[n][r]=C[n][r];
   for(let j=1;j<r;j++)for(let v=4;v<=n-4;v++)
    if(C[v][j]>=0&&B[n-v][r-j]>=0)B[n][r]=Math.max(B[n][r],C[v][j]+B[n-v][r-j]);
  }
 }
 return B[limitN][limitR];
}

function verifyFactor(a,T,splitCounts,expectedForest){
 function feasible(A){
  for(let n=1;2*n<=A+1;n++){
   const m=4*n-A-1;
   if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))return true;
  }
  return false;
 }
 const bridge=[],cut=[];
 let dual=0;
 for(let type=0;type<=1;type++)for(let x=3;2*x<=a-type;x++){
  const y=a-type-x;
  if(!feasible(x)||!feasible(y)||type&&x===3||g(x)+g(y)>=T)continue;
  if(type&&c(x)+c(y)===T-1&&c(x+2)>c(x)&&c(y+2)>c(y)){dual++;continue;}
  if((old[x]||0)+g(y)<T&&g(x)+(old[y]||0)<T)throw Error(['factor split',a,type,x,y]);
  (type?cut:bridge).push([x,y]);
 }
 const counts=[bridge.length,dual,cut.length];
 if(!eq(counts,splitCounts))throw Error([a,counts,bridge,cut]);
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
  const r=3*n-a;
  let b=C[n][r];
  if(a===160&&n===64){
   const tail=properBound(n-4,r-2);
   if(tail!==19)throw Error(['proper',tail]);
   b=Math.max(Math.floor(2*(r-1)/3),1+tail);
  }
  if(!Number.isInteger(b)||b<0||n-b<T)throw Error(['subcubic',a,n,r,b]);
  forest.push(n-b);
 }
 if(!eq(forest,expectedForest))throw Error([a,forest]);
 console.log('factor',a,T,'bridge/dual/cut',counts.join('/'),forest.join(','));
}
verifyFactor(160,44,[33,0,50],[53,51,49,47,45,44,44,44,44,44,44]);
verifyFactor(161,44,[13,8,24],[53,52,50,48,46,45,44,44,44,44,44]);
verifyFactor(162,44,[1,11,1],[53,51,49,47,45,45,45,44,44,44,44]);

// Factor 159 is a separate sibling score used only in the connected endpoint.
const lit={...old,160:44,161:44,162:44};
const score=a=>Math.max(g(a),lit[a]||0);
function bdCharge(B){
 let mx=0;
 for(let v=0;6*v<=B;v++)mx=Math.max(mx,3*v+Math.floor((B-6*v)/4));
 return mx;
}
function exactCharge(O,t){
 if(t<=3)return 0;
 if(t===4)return 3;
 return bdCharge(3*t-2);
}

// Labels are (ordinary boundary, quartic potential), with the weakest local score
// among compatible shore triples. Global ordinary orders/marks are not enumerated.
function row(O,R,t){
 const budget=3*t,B=(O+R-t)/2+89+t;
 if(5*R-2*t<146)return [O,R,t,'linear'];
 if(t<=1){
  const endpoint=B-1===159?44:score(B-1);
  if(endpoint<44)throw Error(['connected',O,R,t,B-1]);
  return [O,R,t,'literal',B-1,endpoint];
 }
 const eta=exactCharge(O,t);
 if(5*(R-t)+2*eta<146){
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
 if(!Number.isFinite(ans)||ans<44)throw Error([O,R,t,ans]);
 return [O,R,t,'ledger',opts.reduce((s,m)=>s+m.size,0),ans];
}
for(let O=106;O<=118;O+=2){
 const R=89-O/2;
 let t=R%2;
 for(;(t<=Math.floor(R/3)||5*R-2*t>=146);t+=2)console.log(row(O,R,t).join(' '));
 if(5*R-2*t>=146)throw Error(['outside',O,R,t]);
}
