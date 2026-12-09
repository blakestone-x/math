// Node.js, no dependencies. Ledger entries are ordinary shore parameters, not host graphs.
"use strict";
const NEG=-999;
function feedbackCaps(){
  // C[o][r]: one cyclic block; B[o][r]: arbitrary cyclic blocks on at most o vertices.
  const C=Array.from({length:37},()=>Array(26).fill(NEG));
  const B=C.map(row=>row.slice());
  for(let o=0;o<=36;o++){
    C[o][0]=B[o][0]=0;
    for(let r=1;r<=25;r++){
      const boundaryCap=o-2*(r-1);
      const minimum=r===1?6:r===2?8:r===3?10:r===4?11:12;
      if(o>=minimum && boundaryCap>=2 && o>=({2:14,3:13,4:12,5:11}[boundaryCap]||0)){
        const simple=r<=2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
        const doubled=r>=3&&o>=6&&B[o-6][r-2]>=0 ? 1+B[o-6][r-2] : NEG;
        C[o][r]=Math.max(simple,doubled);
      }
      if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);
      B[o][r]=C[o][r];
      for(let j=1;j<r;j++)for(let v=6;v<=o-6;v++)
        if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
    }
  }
  return B;
}
const B=feedbackCaps();
function floors(o,b,q){
  const r=1+(o-b)/2-q;
  return Math.min(B[o][r],Math.floor((o-1+r)/5));
}
function ledger(d,t,z){
  const h=(55-d)/2, need=18,Ord=36-t-2*z, Cut=3*t+4*z, Units=19-d+t, Lost=d-t;
  const raw=z>0, limit=z?Math.floor(Cut/2):Math.max(1,t);
  let count=0,worst=raw?-1:Infinity,bad=0;
  function visit(O,D,S,Q,A,minb){
    if(!O&&!D&&!Q&&(raw||!S)){
      let value=0;
      for(const [o,b,q,s] of A){
        const f=floors(o,b,q);
        if(raw){value+=f;continue;}
        const n=(o+s)/2, m=(2*o+s-b)/2-q, a=4*n-m-1;
        const k=q===2?2:q;
        const near=k+Math.ceil(5*(a-3*k)/19);
        const strict=q===0?({15:5,18:6,19:6,22:7,26:8,53:15,57:16}[a]||0):0;
        value+=Math.max(o===b-2?n:0,near,Math.ceil((a+1)/4),strict,n-f);
      }
      count++;
      if(raw){worst=Math.max(worst,value);if(value>h-need-z)bad++;}
      else {worst=Math.min(worst,value);if(value<need)bad++;}
      return;
    }
    if(O<=0||A.length>=limit)return;
    for(let b=minb;b<=D;b++)for(let o=Math.max(1,b-2);o<=O;o++){
      if((o-b)%2)continue;
      const tree=o===b-2;
      if(tree&&((raw&&o<=3)||(!raw&&t===2&&o<=2)))continue;
      if(!tree&&o<({2:14,3:13,4:12,5:11}[b]||6))continue;
      for(let q=0;q<=Q;q++){
        const r=1+(o-b)/2-q;
        if(r<0||r>25||B[o][r]<0||o<[0,8,10][q])continue;
        if(raw){visit(O-o,D-b,0,Q-q,A.concat([[o,b,q,0]]),b);continue;}
        for(let s=o%2;s<=Math.min(S,o);s+=2){
          if(s<[0,8,10][q]||s+q>(3*o+b)/2||q&&tree)continue;
          const n=(o+s)/2,m=(2*o+s-b)/2-q;
          if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
          visit(O-o,D-b,S-s,Q-q,A.concat([[o,b,q,s]]),b);
        }
      }
    }
  }
  visit(Ord,Cut,Units,Lost,[],2);
  if(!count||bad)throw new Error(JSON.stringify([d,t,z,count,worst,bad]));
  return [d,t,z,count,worst,bad].join(" ");
}
for(const row of [[1,0,3],[1,1,2],[3,1,2],[3,2,0],[3,3,0],[5,3,0],[5,4,0],[5,5,0]])console.log(ledger(...row));
