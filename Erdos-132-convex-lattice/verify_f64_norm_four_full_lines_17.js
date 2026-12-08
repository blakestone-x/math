'use strict';
function assert(x,message='assertion failed'){if(!x)throw new Error(message);}
function mul(x,y){
  let r=0;
  while(y){
    if(y&1)r^=x;
    y>>=1;x<<=1;
    if(x&64)x^=67; // Z^6+Z+1
  }
  return r;
}
function power(x,n){let r=1;while(n){if(n&1)r=mul(r,x);x=mul(x,x);n>>=1;}return r;}
const F=Array.from({length:64},(_,i)=>i);
for(const x of F.slice(1))assert(mul(x,power(x,62))===1,'not a field');
const L=F.filter(x=>power(x,4)===x);
const k=new Set(F.filter(x=>power(x,8)===x));
assert(L.length===4&&k.size===8);
const N=F.map(x=>power(x,9));
assert(L.slice(1).every(x=>N[x]===1));
const normalize=x=>Math.min(...L.map(y=>x^y));
const cosets=F.filter(x=>normalize(x)===x);
assert(cosets.length===16&&cosets[0]===0);
const inv=F.map(x=>x?power(x,62):0);
const independent=(v,w)=>!k.has(mul(w,inv[v]));

function forbiddenMonoRectangle(S){
  const A=new Set(S);
  for(let i=0;i<S.length;i++)for(let j=i+1;j<S.length;j++)for(let k=j+1;k<S.length;k++){
    const v=S[i]^S[j],w=S[i]^S[k];
    if(!A.has(S[i]^v^w))continue;
    if(N[v]!==1&&N[w]!==1&&N[v^w]!==1&&independent(v,w))return true;
  }
  return false;
}

function hasTokenColoring(S,w){
  // A full line contributes the two unordered pairs with difference w.
  const A=new Set(S), tokens=S.filter(x=>x<(x^w)&&A.has(x^w));
  assert(tokens.length===8);
  const incompatible=[];
  for(let i=0;i<tokens.length;i++)for(let j=i+1;j<tokens.length;j++){
    const v=tokens[i]^tokens[j];
    if(N[v]!==1&&N[v^w]!==1&&independent(w,v))incompatible.push([i,j]);
  }
  // Enumerate every actual two-color assignment up to swapping its names.
  for(let mask=0;mask<256;mask+=2){
    if(incompatible.every(([i,j])=>((mask>>i)^(mask>>j))&1))return true;
  }
  return false;
}

const count=[0,0,0];
for(let a=1;a<16;a++)for(let b=a+1;b<16;b++)for(let c=b+1;c<16;c++){
  const S=[0,cosets[a],cosets[b],cosets[c]].flatMap(x=>L.map(t=>x^t));
  assert(new Set(S).size===16);
  if(forbiddenMonoRectangle(S)){count[0]++;continue;}
  if(L.slice(1).some(w=>!hasTokenColoring(S,w))){count[1]++;continue;}
  count[2]++;
}
assert(count.join(',')==='35,420,0');
console.log('455 normalized four-full-line choices: 35 monochrome contradictions, 420 two-color contradictions, no survivors');
