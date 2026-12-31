// Independent exact group-law verification of D8/Q8×C3² witnesses,
// then lift through a noncentral C3² by both left- and right-coordinate constructions.
const maps=[
[0,66,37,56,27,69,39,42,36,52,3,4,13,23,32,38,26,65,53,10,64,17,57,1,19,15,34,28,30,61,12,5,31,40,18,47,2,58,62,49,29,60,55,22,70,33,21,54,20,67,16,48,46,51,24,9,71,8,50,44,45,68,59,6,11,63,41,7,43,25,14,35],
[0,34,32,53,49,9,14,23,25,46,48,6,60,39,37,52,45,51,7,65,42,4,15,54,17,64,13,2,19,28,22,41,56,44,50,24,20,57,8,36,58,47,69,63,38,40,10,68,35,26,62,55,27,11,66,16,67,29,5,18,70,21,59,43,61,30,12,31,33,71,1,3]];
const mod=(x,p)=>(x%p+p)%p, add=(a,b)=>mod(a%3+b%3,3)+3*mod(Math.floor(a/3)+Math.floor(b/3),3),neg=a=>add(a,a);
const shear=(k,x)=>mod(x%3+k*Math.floor(x/3),3)+3*Math.floor(x/3);
function emul(e,a,b){let j=a>=4?1:0,l=b>=4?1:0;return mod(a%4+(j?-1:1)*(b%4)+e*j*l,4)+4*(j^l)}
function qmul(e,a,b){return emul(e,a%8,b%8)+8*add(Math.floor(a/8),Math.floor(b/8))}
function qinv(e,a){let g=a%8,j=g>=4?1:0;return (j?mod(g%4-e,4)+4:mod(-g,4))+8*neg(Math.floor(a/8))}
function act(q,n){return shear(Math.floor(q/8)%3,n)}
function prod(e,a,b){let n=a%9,q=Math.floor(a/9),h=b%9,r=Math.floor(b/9);return add(n,act(q,h))+9*qmul(e,q,r)}
function inv(e,a){let n=a%9,q=Math.floor(a/9),qi=qinv(e,q);return act(qi,neg(n))+9*qi}
let baseInputs=0,liftInputs=0,tests=0;
function verify(f,mul,inverse,n){let seen=Array.from({length:3},()=>new Uint8Array(n));for(let x=0;x<n;x++){let y=f[x];if(mul(x,inverse(x))!==0||mul(inverse(x),x)!==0)throw Error("inverse");[y,mul(x,y),mul(inverse(x),y)].forEach((v,c)=>{if(v<0||v>=n||seen[c][v]++)throw Error("collision "+[x,y,v,c])})}tests++;}
for(let h=0;h<2;h++){let e=2*h,beta=maps[h];verify(beta,(a,b)=>qmul(e,a,b),a=>qinv(e,a),72);baseInputs+=72;
 let left=Array(648),right=Array(648);
 for(let q=0;q<72;q++){let k=Math.floor(q/8)%3,eps=k===1?1:0;
  let alpha=x=>mod(2*Math.floor(x/3)+eps*(x%3),3)+3*(x%3);
  // Independently find phi for the right-coordinate lemma among all 2×2 F3 matrices.
  let phi=null;for(let a=0;a<9&&!phi;a++)for(let b=0;b<9&&!phi;b++){let f=Array.from({length:9},(_,x)=>{let y=0;for(let i=0;i<x%3;i++)y=add(y,a);for(let i=0;i<Math.floor(x/3);i++)y=add(y,b);return y;});if(new Set(f).size===9&&new Set(f.map((y,x)=>add(y,x))).size===9&&new Set(f.map((y,x)=>add(y,neg(shear(k,x))))).size===9)phi=f;}
  if(!phi)throw Error("P2 fiber");
  for(let n=0;n<9;n++){left[n+9*q]=alpha(n)+9*beta[q];right[act(q,n)+9*q]=phi[n]+9*beta[q];}
 }
 verify(left,(a,b)=>prod(e,a,b),a=>inv(e,a),648);verify(right,(a,b)=>prod(e,a,b),a=>inv(e,a),648);liftInputs+=1296;
}
console.log(JSON.stringify({tests,baseInputs,liftInputs,outputValues:3*(baseInputs+liftInputs),status:"PASS"}));