console.log(JSON.stringify((function(){
const gcd=(a,b)=>b===0n?(a<0n?-a:a):gcd(b,a%b);function R(a,b=1){a=BigInt(a);b=BigInt(b);if(b<0n){a=-a;b=-b}let g=gcd(a,b);return[a/g,b/g]}const add=(a,b)=>R(a[0]*b[1]+b[0]*a[1],a[1]*b[1]),neg=a=>[-a[0],a[1]],sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>R(a[0]*b[0],a[1]*b[1]),div=(a,b)=>R(a[0]*b[1],a[1]*b[0]),sq=a=>mul(a,a),sum=a=>a.reduce(add,R(0)),dot=(a,b)=>sum(a.map((x,k)=>mul(x,b[k]))),cross=(a,b)=>sub(mul(a[0],b[1]),mul(a[1],b[0])),vsub=(a,b)=>a.map((x,k)=>sub(x,b[k]));
const T=[R(0),R(1,10),R(9,2),R(-15),R(-6)],rho=[R(9,4),R(103,100),R(7,6),R(19,16),R(9,8)];
const E=T.map(t=>[div(sub(R(1),sq(t)),add(R(1),sq(t))),div(mul(R(2),t),add(R(1),sq(t)))]);
const P=E.map((e,i)=>{let s=sq(rho[i]),den=add(R(1),s),r=div(mul(R(2),rho[i]),den),z=div(sub(s,R(1)),den);return [...e.map(x=>mul(r,x)),z]});
const Q=[...P,[R(0),R(0),R(1)],[R(0),R(0),R(-1)]],F=[...E.map(e=>[...e,R(0)]),Q[5],Q[6]];
function tri(a,b,c){let u=vsub(a,b),v=vsub(a,c);return div(sub(mul(dot(u,u),dot(v,v)),sq(dot(u,v))),R(4))}
const scale=10n**12n;function isqrt(n){if(n<0n)throw Error();if(n<2n)return n;let x=1n<<BigInt(Math.ceil(n.toString(2).length/2));while(true){let y=(x+n/x)/2n;if(y>=x)return x;x=y}}function ceilSqrt(a){let q=a[0]*scale*scale/a[1],l=isqrt(q);return[l,l+1n]}
function bound(A){let lo=0n,hi=0n;for(let i=0;i<5;i++)for(let j of [5,6]){let [l,h]=ceilSqrt(tri(A[i],A[(i+1)%5],A[j]));lo+=l;hi+=h}return[lo,hi]}
let convex=[];for(let s of [1,-1]){let ps=E.map((e,i)=>e.map(x=>mul(x,s===1?rho[i]:div(R(1),rho[i]))));for(let i=0;i<5;i++){let j=(i+1)%5,k=(i+4)%5;convex.push(cross(vsub(ps[i],ps[k]),vsub(ps[j],ps[i]))[0]>0n);convex.push(cross(ps[i],ps[j])[0]>0n)}}
let B=bound(Q),C=bound(F);return {convex,B:B.map(String),C:C.map(String),gap:String(B[0]-C[1]),scale:String(scale)};
})()));
