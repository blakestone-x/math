#!/usr/bin/env node
'use strict';

const A="00012221", B="01202021";
const remaining=`00011122 00011222 00012121 00102120 00102121 00102122 00112122 00121102 00122101 00122120 00122201 01010221 01010222 01020212 01100212 01102012 01102021 01102122 01112120 01112220 01120210 01121210 01121220 01122001 01122102 01122120 01122200 01122210 01122220 01200212 01200221 01201210 01202012 01210201 01210202 01212001 01212002 01212120 01220211 01221210`.split(" ");
const alphabet=[-10,-7,-4,-3,3,4,7,10];
function check(ok,msg) { if(!ok) throw Error(msg); }
function R(n) {
  check(n>0,"Rook argument must be positive.");
  while(n%2===0)n/=2;
  return Number(n%4===3);
}
function c(n) {
  const j=Math.floor(n/2),e=j%2?-1:1;
  return n%2===0?e:e*(1-R(j+2)-R(j+3));
}
function raw(i) { return alphabet.indexOf(7*c(i)+3*c(i+1)); }
function recode(code,N) { return Array.from({length:N},(_,i)=>Number(code[raw(i)])); }
function delta(u) { return R(u+3)+R(u+4)-R(u)-R(u+1); }
function family(H,shift,offset) {
  const s=shift+offset-1;
  if(s%(2*H)!==0)return false;
  const j=s/(2*H)+1;
  const direct=delta(j)===0&&delta(j+1)===0&&delta(j+2)===0;
  const congruence=j%16===10 ? R((j-10)/16+1)===0
    : j%16===0 ? R(j/16)===1 : false;
  check(direct===congruence,"Ternary Rook run classification mismatch.");
  return congruence;
}
function coefficients(H) {
  const v=[];
  for(let i=0;i<=4*H;i++)v[i]=Number(i%(2*H)===0)+(v[i-1]||0)-(v[i-2]||0);
  check(!v[4*H-1]&&!v[4*H],"The proposed quotient is not polynomial.");
  v.length=4*H-1;
  const q=Array(8*H-1).fill(0);
  for(let i=0;i<v.length;i++){q[i]+=v[i];q[i+4*H]-=v[i];}
  return q;
}
const values=[37,101,269]; let filterChecks=0;
for(const key of [A,B]) {
  const offset=key===A?3:4, amplitude=key===A?values[2]-values[1]:values[1]-values[2];
  for(let H=4;H<=256;H*=2) {
    const q=coefficients(H), positions=q.flatMap((x,j)=>x?[[j,x]]:[]);
    const number=64*H, w=recode(key,number+q.length).map(z=>values[z]);
    for(let n=0;n<number;n++){
      const wanted=(n+offset)%(2*H)?0:delta((n+offset)/(2*H))*amplitude;
      const got=positions.reduce((a,[j,x])=>a+x*w[n+j],0);
      check(got===wanted,"Explicit Rook filter mismatch.");
      filterChecks++;
    }
    const start=18*H-offset+1;
    check(family(H,start,offset),"First claimed family shift is missing.");
  }
}
for(let u=1;u<4096;u++) {
  const triple=delta(u)===0&&delta(u+1)===0&&delta(u+2)===0;
  const wanted=u%16===10 ? R((u-10)/16+1)===0
    : u%16===0 ? R(u/16)===1 : false;
  check(triple===wanted&&(!triple||delta(u+3)!==0),"Rook triple mismatch.");
}

const P=67108859, lab=[1,17012503,37947058];
for(let d=2;d*d<=P;d++)check(P%d!==0,"The field modulus is not prime.");
const mod=x=>{const z=x%P;return z<0?z+P:z;};
function inverse(x) {
  let a=P,b=x,u=0,v=1;
  while(b) {
    const q=Math.floor(a/b);
    let tmp=a-q*b;a=b;b=tmp;
    tmp=u-q*v;u=v;v=tmp;
  }
  check(a===1,"Zero denominator.");
  return mod(u);
}
function scan(key,N,onCell) {
  let h=1;while(h<N+2)h*=2;
  const W=12*h+2*N, word=recode(key,W), n0=new Int32Array(W).fill(1);
  let a=n0,b=Int32Array.from(word,z=>lab[z]),next=new Int32Array(W);
  for(let k=0;k<W;k++)onCell(1,k,b[k],word);
  const pref=new Int32Array(W+1), inv=new Int32Array(W);
  for(let n=2;n<=N;n++) {
    const L=W-2*(n-1);
    pref[0]=1;
    for(let k=0;k<L;k++)pref[k+1]=mod(pref[k]*a[k+2]);
    let prod=inverse(pref[L]);  // batch inversion of the denominator row
    for(let k=L-1;k>=0;k--){inv[k]=mod(prod*pref[k]);prod=mod(prod*a[k+2]);}
    for(let k=0;k<L;k++) {
      next[k]=mod(mod(b[k]*b[k+2]-b[k+1]*b[k+1])*inv[k]);
      onCell(n,k,next[k],word);
    }
    const old=a;a=b;b=next;next=old===n0?new Int32Array(W):old;
  }
}
const details={};let order31Cells=0;
for(const key of [A,B]) {
  const n0=31,H=4,offset=key===A?3:4, q=coefficients(H), zeros=new Set();
  scan(key,n0,(n,s,d,w)=>{
    if(n===n0)order31Cells++;
    const expected=n===n0&&family(H,s,offset);
    check((d===0)===expected,"Order-31 classification mismatch at "+[key,n,s]);
    if(!expected)return;
    const factor=w.slice(s,s+2*n-1).join("");
    if(zeros.has(factor))return;
    zeros.add(factor);
    for(let i=0;i<n;i++)for(let color=0;color<3;color++) {
      const sum=q.reduce((a,x,j)=>a+(w[s+i+j]===color?x:0),0);
      check(sum===0,"Bad symbolic kernel.");
    }
  });
  check(zeros.size===2,"Expected two exact symbolic factors.");
  details[key]=[...zeros];
}
console.log(JSON.stringify({filterChecks,order31Cells,distinctSymbolicFactors:Object.values(details).map(x=>x.length)}));

if(typeof process!=="undefined"&&process.argv.includes("--remaining")) {
  let total=0;
  check(new Set(remaining).size===40,"Expected 40 remaining recodings.");
  for(const key of remaining)scan(key,400,(n,s,d)=>{
    if(!d)throw Error("Unexpected finite-field zero: "+[key,n,s]);
    total++;
  });
  console.log(`Verified all shifts through order 400 for 40 residual codes; ${total} field cells.`);
}
