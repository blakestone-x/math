'use strict';
const g=a=>a===3?1:a===11?3:Math.ceil(5*(a+1)/19);
const lit={"18":6,"37":11,"48":14,"52":15,"56":16,"67":19,"71":20,"75":21,"82":23,"86":24,"90":25,"94":26,"101":28,"105":29,"109":30,"113":31,"116":32,"120":33,"124":34,"127":35,"128":35,"132":36,"135":37,"139":38,"143":39,"147":40,"149":41,"150":41,"151":41};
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
 const budget=3*t,B=(O+R-t)/2+83+t;
 if(t<=1){
  if(score(B-1)<41)throw Error(['connected',O,R,t,B-1]);
  return [O,R,t,'literal',B-1,score(B-1)];
 }
 if(5*R-2*t<140)return [O,R,t,'linear'];
 const eta=exactCharge(O,t);
 if(5*(R-t)+2*eta<140){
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
 if(!Number.isFinite(ans)||ans<41)throw Error([O,R,t,ans]);
 return [O,R,t,'ledger',opts.reduce((s,m)=>s+m.size,0),ans];
}
for(let O=100;O<=110;O+=2){
 const R=83-O/2;
 let t=R%2;
 for(;t<=Math.floor(R/3);t+=2)console.log(row(O,R,t).join(' '));
 if(5*R-2*t>=140)throw Error(['outside',O,R,t]);
}
