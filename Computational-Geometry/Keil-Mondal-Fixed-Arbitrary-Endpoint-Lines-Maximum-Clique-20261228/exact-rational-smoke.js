// Exact integer/rational smoke checker, no dependencies (Node or JS console).
let seed=812983;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n}
function orient(a,b,c){return (b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])}
function intersect([a,b],[c,d]){return [0,1].every(j=>Math.max(Math.min(a[j],b[j]),Math.min(c[j],d[j]))<=Math.min(Math.max(a[j],b[j]),Math.max(c[j],d[j])))&&orient(a,b,c)*orient(a,b,d)<=0&&orient(c,d,a)*orient(c,d,b)<=0}
// Small integer coordinates retained exactly in JS safe integers.
// Rational values are canonical numerator/positive denominator pairs; infinity pair has denominator zero.
function gcd(a,b){while(b){let t=a%b;a=b;b=t}return Math.abs(a)}
function rat(a,b=1){if(b===0)return [Math.sign(a),0];if(b<0){a=-a;b=-b};let g=gcd(a,b);return [a/g,b/g]}
const neg=[-1,0],pos=[1,0];
function cmp(a,b){if (!a[1]&&!b[1])return a[0]-b[0];if(!a[1])return a[0];if(!b[1])return -b[0];return a[0]*b[1]-b[0]*a[1]}
const min=(a,b)=>cmp(a,b)<=0?a:b,max=(a,b)=>cmp(a,b)>=0?a:b;
function evalSign(z,q,t){return z*t[1]+q*t[0]}
let runs=2000,states=0;
for(let it=0;it<runs;it++){
let lines=[[[0,0],[1,0]],[[0,0],[0,1]],[[0,1],[2,-1]],[[1,2],[1,2]]].slice(0,2+rnd(3));
let pts=lines.map(([o,d])=>Array.from({length:5},(_,j)=>[o[0]+d[0]*(j-2),o[1]+d[1]*(j-2)]));let ps=pts.flat();
let seg=Array.from({length:8},()=>[ps[rnd(ps.length)],ps[rnd(ps.length)],1+rnd(9)]);
let best=0;for(let m=0;m<256;m++){let Q=seg.filter((_,i)=>m>>i&1);if(Q.every((s,i)=>Q.slice(0,i).every(t=>intersect(s,t))))best=Math.max(best,Q.reduce((s,x)=>s+x[2],0))}
let got=0,non=[];for(let s of seg){if(s[0].join()==s[1].join())got=Math.max(got,seg.filter(t=>intersect(s,t)).reduce((a,t)=>a+t[2],0));else non.push(s)}
let shift=0;while(non.some(([a,b])=>b[1]-a[1]+shift*(b[0]-a[0])===0))shift++;
let tr=a=>[a[0],a[1]+shift*a[0]],L=lines.map(([o,d])=>[tr(o),tr(d)]);
function par(a){for(let h=0;h<L.length;h++){let[o,d]=L[h];if((a[0]-o[0])*d[1]===(a[1]-o[1])*d[0])return [h,d[0]?rat(a[0]-o[0],d[0]):rat(a[1]-o[1],d[1])]}}
let data=non.map(([a,b,w])=>{a=tr(a);b=tr(b);if(a[1]>b[1])[a,b]=[b,a];let dx=b[0]-a[0],dy=b[1]-a[1];return {a,b,w,dx,dy,B:dy*a[0]-dx*a[1],lo:par(a),up:par(b)}});
for(let g of data.map(s=>s.a[1])){
let curr=new Map,base=L.map(()=>[pos,neg,pos,neg,neg,pos,neg,pos]);curr.set(JSON.stringify(base),[base,0]);
for(let s of data.filter(s=>s.a[1]<=g&&g<=s.b[1]).sort((a,b)=>a.dx*b.dy-b.dx*a.dy)){
let nxt=new Map(curr);
for(let [S,v] of curr.values()){
let coef=L.map(([o,d])=>[s.dy*o[0]-s.dx*o[1]-s.B,s.dy*d[0]-s.dx*d[1]]);
let ok=S.every(([al,ar,bl,br],h)=>{let [z,q]=coef[h];return (cmp(al,ar)>0||Math.min(evalSign(z,q,al),evalSign(z,q,ar))>=0)&&(cmp(bl,br)>0||Math.max(evalSign(z,q,bl),evalSign(z,q,br))<=0)});
let[h,a]=s.lo,[k,b]=s.up;if(!ok||cmp(a,S[h][4])<0||cmp(a,S[h][5])>0||cmp(b,S[k][6])<0||cmp(b,S[k][7])>0)continue;
let T=S.map(x=>x.slice());T[h][0]=min(T[h][0],a);T[h][1]=max(T[h][1],a);T[k][2]=min(T[k][2],b);T[k][3]=max(T[k][3],b);
for(let h=0;h<L.length;h++){let[z,q]=coef[h],t=T[h];if(q>0){t[5]=min(t[5],rat(-z,q));t[6]=max(t[6],rat(-z,q))}else if(q<0){t[4]=max(t[4],rat(-z,q));t[7]=min(t[7],rat(-z,q))}else if(z>0){t[4]=pos;t[5]=neg}else if(z<0){t[6]=pos;t[7]=neg}
if(cmp(t[4],t[5])>0){t[4]=pos;t[5]=neg}if(cmp(t[6],t[7])>0){t[6]=pos;t[7]=neg}}
let key=JSON.stringify(T);if(!nxt.has(key)||nxt.get(key)[1]<v+s.w)nxt.set(key,[T,v+s.w]);
}curr=nxt;states+=curr.size;}got=Math.max(got,...[...curr.values()].map(x=>x[1]))}
if(got!==best)throw Error(JSON.stringify({it,seg,best,got}));}
console.log(JSON.stringify({runs,states,status:"PASS"}));
// Verified output: {"runs":2000,"states":469657,"status":"PASS"}
