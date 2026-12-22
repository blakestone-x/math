const R=12,D=27720n;
const p=(q=0,r=0,c=1n)=>new Map([[`${q},${r}`,c]]);
const zero=new Map(),un=p(),Q=p(1),r=p(0,1);
function add(a,b){let m=new Map(a);for(let [k,v] of b){let w=(m.get(k)||0n)+v;if(w)m.set(k,w);else m.delete(k);}return m}
const scale=(a,s)=>new Map([...a].map(([k,v])=>[k,v*s]).filter(([k,v])=>v));
const sub=(a,b)=>add(a,scale(b,-1n));
function mul(a,b,max=Infinity){let m=new Map();for(let[k,v]of a)for(let[l,w]of b){let[i,j]=k.split(",").map(Number),[h,g]=l.split(",").map(Number);if(i+h<=max){let z=`${i+h},${j+g}`;m.set(z,(m.get(z)||0n)+v*w);}}return new Map([...m].filter(([k,v])=>v))}
function pow(a,n){let m=un;for(let i=0;i<n;i++)m=mul(m,a);return m}
const F=mul(Q,r),G=sub(Q,F),eps=d=>d%2?-1n:1n;
const A=d=>mul(sub(pow(sub(Q,un),d),p(0,0,eps(d))),p(-1));
const A5=A(5),B=mul(A(1),A(4)),H=add(scale(A(4),eps(1)),scale(A(1),eps(4)));
const leaf=(tag)=>[sub(A5,p(0,0,tag===0?1n:0n)),sub(A5,p(0,0,tag===1?1n:0n))];
const total=([a,b])=>add(mul(F,a),mul(G,b));
function transfer(v,tag){const m=mul(B,total(v));return v.map((z,i)=>add(m,mul(sub(H,p(0,0,i===tag?1n:0n)),z)))}
let v=leaf(0);for(let tag of [1,0,1,0])v=transfer(v,tag);
let P=total(v);for(let tag of [0,1,1])P=mul(P,total(leaf(tag)));
function logZ(P,n){const Z=new Map([...P].map(([k,v])=>{let [i,j]=k.split(",").map(Number);return [`${n-i},${j}`,v]}).filter(([k,v])=>Number(k.split(",")[0])<=R));if(Z.get("0,0")!==1n)throw Error("bad normalization");const z=sub(Z,un);let power=un,out=zero;for(let k=1;k<=R;k++){power=mul(power,z,R);out=add(out,scale(power,(k%2?1n:-1n)*D/BigInt(k)))}return out}
let L=logZ(P,36);
const get=(L,k,j)=>L.get(`${k},${j}`)||0n;
console.log({base:[...L].filter(([k,v])=>k.split(",")[1]!=="0").map(([k,v])=>[k,`${v}/${D}`])});
function unary(k,tag){let l=k+1;return logZ(add(mul(Q,A(l)),scale(tag===0?F:G,eps(l))),l)}
function quad(d,sign){const Mod=mul(Q,mul(A5,sub(A5,un))),DD=scale(pow(mul(Q,B),2),sign);const PP=mul(add(mul(pow(Mod,2),pow(sub(Q,un),d)),mul(mul(F,G),DD)),p(-1));return logZ(PP,17+d)}
let tune=[],counts={base:1n};
const gcd=(a,b)=>b?gcd(b,a%b):a<0n?-a:a;
for(let k=5;k<=12;k++){
 let m=1n;
 for(let j=1;j<=3;j++){let x=D/gcd(D,get(L,k,j));m=m*x/gcd(m,x)}
 L=scale(L,m);for(let name of Object.keys(counts))counts[name]*=m;
 const origQuad=get(L,k,2)/D;
 if(origQuad){if(k<8)throw Error("early quadratic");let s=origQuad>0n?1n:-1n,amount=origQuad*s;L=add(L,scale(quad(k-8,s),amount));counts[`Q${k-8}/${s}`]=amount}
 const target=k===12?-get(L,k,3)/D:0n;
 let delta=target-get(L,k,1)/D;
 if(delta){let tag=(delta>0n?1n:-1n)===eps(k+1)?0:1,amount=delta>0n?delta:-delta;L=add(L,scale(unary(k,tag),amount));counts[`U${k+1}/${tag}`]=amount}
 tune.push({rank:k,scale:String(m),quadratic:String(origQuad),linearDelta:String(delta)});
 if(get(L,k,2)||get(L,k,1)!==target*D)throw Error("tune "+k);
}
for(let [key,value] of L){let [k,j]=key.split(",").map(Number);if(j&&!(k===12&&((j===1&&value===-D)||(j===3&&value===D))))throw Error("unexpected variable term");}
console.log({tune,counts:Object.fromEntries(Object.entries(counts).map(([k,v])=>[k,String(v)])),final:[...L].filter(([k,v])=>k.split(",")[1]!=="0").map(([k,v])=>[k,`${v}/${D}`])});