// Source arithmetic audit only; not a proof by finite scan.
let counts={small:0,balanced:0,unbalancedLarge:0,unbalancedSmall:0,zeroEps:0,smallP:0},bad=[],exceptions=[];
for(let p=2;p<=65;p++)for(let k=p+1;k<2*p;k++){
 let r=k-2;
 for(let s=0;s<=Math.min(p-2,r);s++){
  let u=p-s,d=u-2;
  if(p>=6&&d<=Math.floor((p-2)/2)){
    let score=d===0?p*k:d===1?(2*k-5)*(p-1):d===2?4*(k-4)*(p-2):d*(p-d)*(1+4*(k-2-d)/u+(k-2-d)*(k-3-d)/(u*(u-1)));
    counts.small++;if(score+1e-8<p*k)bad.push({type:"small",p,k,s,score}); continue;
  }
  if(p<6&&s>0)continue;
  for(let s3=0;s3<=r-s;s3++)for(let s2=0;s2<=Math.min(s3,r-s-s3);s2++){
    let e=r-s3,w2=k-s2;
    let H=Math.min((u-2)*(e+2),u*e,w2*e)*4;
    if(p<6){if(e>0&&H<p*k){counts.smallP++;exceptions.push([p,k,s,s2,s3,e,H]);}continue}
    if(e===0){counts.zeroEps++;let D=Math.ceil(r*r/(p+r)),score=(1+2*D)*2*(p-2);if(score<p*k)bad.push({type:"zeroEps",p,k,s,s2,s3,score});continue}
    if(s3-s2<=1){counts.balanced++;if(H<p*k&&!(p===6&&k===7&&s===0&&s2===2&&s3===3))bad.push({type:"balanced",p,k,s,s2,s3,H});continue}
    if(2*e>=r){counts.unbalancedLarge++;if(H<p*k)bad.push({type:"unbalancedLarge",p,k,s,s2,s3,H});continue}
    let d0=Math.ceil(s3*s3/(u+s3)), a=(1+2*s3)*e*Math.min(u,w2), b=(1+2*d0)*(e+2)*Math.min(u-2,w2), c=(1+2*s3)*(e+1)*Math.min(u-1,w2);
    counts.unbalancedSmall++;if(Math.min(a,b,c)<p*k)bad.push({type:"unbalancedSmall",p,k,s,s2,s3,e,a,b,c});
  }
 }
}
console.log(JSON.stringify({counts,bad:bad.slice(0,50),badCount:bad.length,exceptions}));
if(bad.length||JSON.stringify(Object.values(counts))!==JSON.stringify([45215,2726170,28884509,17324466,2070,20]))throw Error("Unexpected arithmetic result");
const rows=[[1,1,6,[4,9,5,37,53,12,84,57,-9]],[2,1,6,[6,13,7,46,67,18,84,66,-24]],[2,2,7,[6,13,7,57,78,17,133,85,-12]],[3,1,6,[8,17,9,47,73,24,50,51,-69]],[3,2,7,[8,17,9,62,88,23,108,83,-58]],[3,3,9,[8,17,9,101,137,31,356,231,230]],[4,1,6,[10,21,11,40,71,30,-6,12,-108]],[4,2,7,[10,21,11,59,90,29,53,57,-122]],[4,3,9,[10,21,11,108,151,39,314,228,108]],[4,4,11,[10,21,11,157,212,49,727,475,834]]];
function add(a,b){let c=a.slice();for(let i=0;i<16;i++)c[i]+=b[i];return c}
function mul(a,b){let c=Array(16).fill(0);for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let s=0;s+i<4;s++)for(let t=0;t+j<4;t++)c[4*(i+s)+j+t]+=a[4*i+j]*b[4*s+t];return c}
function P(c=0,x=0,y=0){let a=Array(16).fill(0);a[0]=c;a[4]=x;a[1]=y;return a}
const order=[12,9,6,8,5,2,4,1,0], all=[];
for(let [e,s,p0,target] of rows){let p=P(p0,1),k=P(p0+1,1,1),u=P(p0-s,1),eta=P(p0-e-1,1,1);let Q=add(mul(mul(P(e+2),add(u,P(-2))),add(add(u,eta),mul(P(2),mul(eta,eta)))),mul(P(-1),mul(mul(p,k),add(u,eta))));let actual=order.map(i=>Q[i]);if(JSON.stringify(actual)!==JSON.stringify(target))throw Error(JSON.stringify({e,s,p0,actual,target}));
 function shifted(dx,dy){let p=P(p0+dx,1),k=P(p0+1+dx+dy,1,1),u=P(p0-s+dx,1),eta=P(p0-e-1+dx+dy,1,1);return add(mul(mul(P(e+2),add(u,P(-2))),add(add(u,eta),mul(P(2),mul(eta,eta)))),mul(P(-1),mul(mul(p,k),add(u,eta))))}
 let offset=([0,1,2,3,4].includes(all.length)?1:[6,7].includes(all.length)?2:0);for(let [dx,dy] of [[offset,0],[0,offset]])if(Math.min(...shifted(dx,dy))<0)throw Error("negative");
 all.push([e,s,p0,"PASS"]);
}
console.log(JSON.stringify(all));