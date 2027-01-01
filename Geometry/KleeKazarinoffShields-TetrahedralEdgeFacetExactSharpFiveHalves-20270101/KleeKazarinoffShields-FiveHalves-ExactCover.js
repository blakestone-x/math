/* Exact certificate for Klee K18 sharp 5/2 coefficient. Node >=18.
   Run: node KleeK18-FiveHalves-ExactCover.js
   Finite branch-and-bound; no external libraries or input. */
(function main(){
const Q=2**17,S=2**20,D=2**15,BB=BigInt(Q),SS=BigInt(S),E=[[0,1],[0,2],[0,3],[1,2],[1,3],[2,3]];
const count=[0,0,0,0],cache=new Map();let recent=[];
function ratbounds(n,d){let a=n*SS,q=a/d,r=a%d;return [Number(q-(r<0n?1n:0n)),Number(q+(r>0n?1n:0n))]}
function trig(x){let r=cache.get(x);if(r)return r;let a=BigInt(x),p=BB*BB,t=a*a;r=[ratbounds(p-t,p+t),ratbounds(2n*a*BB,p+t)];cache.set(x,r);return r}
function sincos(x){let a=trig(x[0]),b=trig(x[1]);return [[b[0][0],a[0][1]],[Math.min(a[1][0],b[1][0]),x[0]<=Q&&x[1]>=Q?S:Math.max(a[1][1],b[1][1])]]}
function mul(a,b){let x=a[0]*b[0],y=a[0]*b[1],z=a[1]*b[0],w=a[1]*b[1];return [Math.floor(Math.min(x,y,z,w)/S),Math.ceil(Math.max(x,y,z,w)/S)]}
function sub(a,b){return [a[0]-b[1],a[1]-b[0]]}
function paircos(a,b){if(a*b>=Q*Q)return [-S,-S];let A=BigInt(a),B=BigInt(b),p=BB*BB,aa=A*A,bb=B*B;return ratbounds((p-aa)*(p-bb)-4n*A*B*p,(p+aa)*(p+bb))}
function bounds(x){let [a,b,c,d,t]=x;if(a[0]>b[1]||a[0]*b[0]>Q*Q||c[0]*d[0]>Q*Q)return null;
let z12=[paircos(a[1],b[1])[0],paircos(a[0],b[0])[1]],z34=[paircos(c[1],d[1])[0],paircos(c[0],d[0])[1]];
if(z34[1]<z12[0])return null;
let [ca,sa]=sincos(a),[cb,sb]=sincos(b),[cc,sc]=sincos(c),[dd,sd]=sincos(d),tt=[t[0]*S/Q,t[1]*S/Q],mt=[-tt[1],-tt[0]];
let ac=sub(mul(mul(sa,sc),tt),mul(ca,cc)),ad=sub(mul(mul(sa,sd),mt),mul(ca,dd)),bc=sub(mul(mul(sb,sc),mt),mul(cb,cc)),bd=sub(mul(mul(sb,sd),tt),mul(cb,dd));let r=[z12,ac,ad,bc,bd,z34];
if(r.slice(1).some(z=>z[1]<z12[0]))return null;
return r.map(z=>Math.min(S,Math.max(-S,z[1])))}
function verify(c,l){let r0=l[0]+l[2]+l[4],r1=l[1]+l[6]+l[8],r2=l[3]+l[7]+l[10],r3=l[5]+l[9]+l[11];if(Math.min(r0,r1,r2,r3)*2<5*D)return false;for(let j=0;j<6;j++){let a=l[2*j],b=l[2*j+1];if(a<0||b<0||a>3*D||b>3*D)return false; // exact via BigInt for final check; numeric precheck safe under eps margin
let z=(a*a+b*b)*S+2*c[j]*a*b;if(z>D*D*S-16)return false;
if((BigInt(a)*BigInt(a)+BigInt(b)*BigInt(b))*SS+2n*BigInt(c[j])*BigInt(a)*BigInt(b)>BigInt(D)*BigInt(D)*SS)return false;
}return true}
function alloc(c,iter){for(let l of recent){if(verify(c,l))return true}
let v=c.map(x=>x/S);if(v.reduce((s,x)=>s+Math.sqrt(2/(1+x)),0)<10)return false;
for(let i=0;i<4;i++){let z=0;for(let j=0;j<6;j++)if(E[j].includes(i))z+=1/Math.sqrt(1-Math.min(0,v[j])**2);if(z<2.5)return false}
let l=new Float64Array(12).fill(5/6),rows=new Float64Array(4),old=0;
for(let z=0;z<iter;z++){rows.fill(0);for(let j=0;j<6;j++){let a=l[2*j],b=l[2*j+1],n=Math.sqrt(a*a+b*b+2*v[j]*a*b);if(n>1){a/=n;b/=n;l[2*j]=a;l[2*j+1]=b}rows[E[j][0]]+=a;rows[E[j][1]]+=b;}let m=Math.min(...rows);if(m>2.50025){let f=Array.from(l,x=>Math.floor(D*x*(1-.00004)));if(verify(c,f)){recent.unshift(f);if(recent.length>4)recent.pop();return true;}}
if(z%32===31){if(m<2.499&&m-old<.000001)return false;old=m;}
for(let j=0;j<6;j++){let i=E[j][0],k=E[j][1];l[2*j]+=Math.max(0,2.5006-rows[i])/3;l[2*j+1]+=Math.max(0,2.5006-rows[k])/3;}
}return false}
function test(x,depth){let c=bounds(x);if(!c)return 0;if(c.some(x=>25*x<=-23*S))return 1;if(alloc(c,depth<15?40:depth<23?150:400))return 2;return -1}
function split(x){let w=x.map((a,i)=> i===4?(a[1]-a[0])/Q:2*(a[1]-a[0])/Q/(1+((a[0]+a[1])/(2*Q))**2));return w.indexOf(Math.max(...w));}
let initial=[[0,Q],[0,5*Q],[0,5*Q],[0,5*Q],[0,Q]];

/* The search is proof-producing in the sense that each terminal decision is
   checked by exact rational/integer inequalities. Floating-point allocation
   iterations only propose integer candidates; they never certify a box. */
let stack=[[initial,0]],hist=[0,0,0,0],maxDepth=0,nodes=0;
while(stack.length){
  const [x,depth]=stack.pop();nodes++;maxDepth=Math.max(maxDepth,depth);
  if(nodes>2000000||depth>60)throw Error("cover not completed within recorded limits");
  const z=test(x,depth);
  if(z>=0){hist[z]++;continue;}
  hist[3]++;
  const j=split(x),m=Math.floor((x[j][0]+x[j][1])/2);
  if(m===x[j][0])throw Error("integer grid exhausted");
  const lo=x.map(a=>a.slice()),hi=x.map(a=>a.slice());
  lo[j][1]=m;hi[j][0]=m;
  stack.push([hi,depth+1],[lo,depth+1]);
}
if(nodes!==2*hist[3]+1||hist[0]+hist[1]+hist[2]!==hist[3]+1)throw Error("tree accounting");
const result={nodes,domainExclusions:hist[0],nearAntipodal:hist[1],rationalAllocations:hist[2],splits:hist[3],maxDepth,remaining:stack.length};
if(typeof console!=="undefined")console.log(JSON.stringify(result));
return result;

})();
