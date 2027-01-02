// exact finite-field diagnostics for radical-cube-zero pencil order
function field(p,ext=false){
const q=ext?p*p:p,mod=x=>((x%p)+p)%p;
let add=(a,b)=>ext?mod(a%p+b%p)+p*mod(Math.floor(a/p)+Math.floor(b/p)):mod(a+b);
let neg=a=>ext?mod(-(a%p))+p*mod(-Math.floor(a/p)):mod(-a);
let mul=(a,b)=>{
 if(!ext)return mod(a*b);
 let [x,u,y,v]=[a%p,Math.floor(a/p),b%p,Math.floor(b/p)];
 // alpha²=1+alpha in F4, -1 in F9
 return mod(x*y+(p===2?1:-1)*u*v)+p*mod(x*v+y*u+(p===2?1:0)*u*v)
};
let sub=(a,b)=>add(a,neg(b)), inv=a=>{if(!a)throw Error("zero inverse");for(let b=1;b<q;b++) if(mul(a,b)===1)return b;throw Error("nonfield")};
return {p,q,add,neg,mul,sub,inv};
}
function diagnostics(F){
const {p,q,add,mul,sub,inv}=F,n=p===7?8:7,vals=[...Array(q).keys()];
const c=2,d=3,lam=[0,1,c,d]; // distinct encoded field elements, q>=4
const vzero=()=>Array(n).fill(0),basis=i=>{let v=vzero();v[i]=1;return v};
function prod(a,b){
 const out=vzero();
 for(let i=0;i<n;i++)out[i]=add(mul(a[0],b[i]),i?mul(a[i],b[0]):0);
 for(let i=1;i<=4;i++){
 let xy=mul(a[i],b[i]);out[5]=add(out[5],xy);out[6]=add(out[6],mul(xy,lam[i-1]));}
 return out;
}
const same=(a,b)=>a.every((x,i)=>x===b[i]), assert=(x,label)=>{if(!x)throw Error(label)};
let associativity=0,regular=0,trace=0,roots=0,cr=0;
const B=Array.from({length:n},(_,i)=>basis(i));
for(let a of B)for(let b of B)for(let x of B){
 assert(same(prod(prod(a,b),x),prod(a,prod(b,x))),"assoc");associativity++;
 assert(same(prod(a,prod(b,x)),prod(prod(a,b),x)),"left regular");regular++;
}
for(let a of B){
 let tr=0;for(let i=0;i<n;i++)tr=add(tr,prod(a,B[i])[i]);
 assert(tr===mul(n%p,a[0]),"trace");trace++;
 assert(same(prod(a,B[0]),a),"first column");
}
for(let s of vals)for(let t of vals)if(s||t){
 let det=1;for(let l of lam)det=mul(det,add(s,mul(l,t)));
 assert((det===0)===lam.some(l=>add(s,mul(l,t))===0),"quartic root");roots++;
}
const wedge=(v,w)=>sub(mul(v[0],w[1]),mul(v[1],w[0]));
const cross=(a,b,c,d)=>mul(mul(wedge(c,a),wedge(d,b)),inv(mul(wedge(c,b),wedge(d,a))));
const points=lam.map(l=>[l,1]),r=cross(...points);
assert(r===mul(mul(c,sub(d,1)),inv(mul(sub(c,1),d))),"cross expression");
assert(d===mul(c,inv(sub(c,mul(sub(c,1),r)))),"mobius inverse");
for(let a of vals)for(let b of vals)for(let c of vals)for(let d of vals){if(!sub(mul(a,d),mul(b,c)))continue;
 const pts=points.map(([x,y])=>[add(mul(a,x),mul(b,y)),add(mul(c,x),mul(d,y))]);
 assert(cross(...pts)===r,"projective invariant");cr++;
}
return {p,q,n,associativity,regular,trace,roots,projective_changes:cr};
}
const out=[field(2,true),field(3,true),field(5),field(7),field(11)].map(diagnostics);console.log(JSON.stringify(out,null,2));