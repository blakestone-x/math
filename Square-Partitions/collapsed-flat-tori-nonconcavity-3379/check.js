// Cold numerical replay for arbitrary-dimensional collapsed flat tori.
// Outward-rounded integer intervals at grid 10^(-43). Float conversion is display only.
const result=(()=>{
const B=10n**43n;
const f=k=>[k,k], z=f(0n),q=s=>{
 let a=String(s),e=a.startsWith("-");if(e)a=a.slice(1);
 let [h,t=""]=a.split(".");return f((e?-1n:1n)*BigInt(h+t)*B/(10n**BigInt(t.length)))};
const abs=x=>x<0n?-x:x;
const lo=(x,y)=>x>=0n?x/y:-((-x+y-1n)/y),hi=(x,y)=>-lo(-x,y);
const min=a=>a.reduce((p,r)=>p<r?p:r),max=a=>a.reduce((p,r)=>p>r?p:r);
const mul=(a,b,...rest)=>{const p=[a[0]*b[0],a[0]*b[1],a[1]*b[0],a[1]*b[1]];let c=[lo(min(p),B),hi(max(p),B)];return rest.length?mul(c,...rest):c};
const add=(...vals)=>vals.reduce(([a,b],[c,d])=>[a+c,b+d],z);
const neg=([a,b])=>[-b,-a],sub=(x,y)=>add(x,neg(y));
const sq=x=>mul(x,x);
const div=(a,b)=>{if(b[0]<=0n)throw Error("division");return mul(a,[lo(B*B,b[1]),hi(B*B,b[0])]);};
function isq(x){let h=1n;while(h*h<=x)h*=2n;let l=h/2n;while(h-l>1n){let t=(l+h)/2n;if(t*t>x)h=t;else l=t}return l}
const sqrt=a=>[isq(a[0]*B),isq(a[1]*B)+1n];
const one=q(1),two=q(2),three=q(3);
const check=(p,s)=>{if(!p)throw Error(s)};
function trig(x,k){let t=k?x:one,out=t;check(x[0]>=0n&&x[1]<3n*B,"angle");for(let j=1;j<=28;j++){let i=2*j+k;t=div(mul(t,sq(x)),q(i*(i-1)));if(j<28)out=add(out,j%2?neg(t):t);else return add(out,[-t[1],t[1]])}}
const sin=x=>trig(x,1),cos=x=>trig(x,0);
function atan(x){check(x[0]>0n&&x[1]<=B/5n+2n,"atan range");let t=x,o=x;for(let j=1;j<=40;j++){t=mul(t,sq(x));let v=div(t,q(2*j+1));if(j<40)o=add(o,j%2?neg(v):v);else return add(o,[-v[1],v[1]])}}
const pi=sub(mul(q(16),atan(div(one,q(5)))),mul(q(4),atan(div(one,q(239))))),rt=sqrt(three);
const beta=div(pi,q(6)),c=sqrt(sub(mul(q(8),div(pi,three)),mul(two,rt)));
const M=v=>div(sub(v,mul(sin(v),cos(v))),mul(two,sq(sin(v))));
const J=v=>div(v,sin(v));
const P=(Q,u)=>{const t=q(u),v=sub(mul(q(4),beta),t),w=add(mul(q(4),beta),t),d=div(Q,add(J(v),J(w),J(t)));return [mul(div(sq(d),two),add(M(v),M(t))),mul(div(sq(d),two),sub(M(w),M(t)))]};
const C=(X,Y,Q)=>{const x=q(X),y=q(Y),w=sub(one,y),arg=div(sub(y,w),add(rt,div(mul(two,y,w),x)));check(arg[1]<q(".15")[0],"delta bound");const d=atan(arg),p=add(beta,d),n=sub(beta,d);return [add(mul(x,w),mul(sq(w),M(n)),mul(sq(x),M(d))),sub(add(mul(x,y),mul(sq(y),M(p))),mul(sq(x),M(d))),sub(mul(two,add(mul(x,J(d)),mul(y,J(p)),mul(w,J(n)))),Q)]};

const rows=[[".193",".233",".334304720321",".536329936757","2.7638766283"],[".219",".267",".394024521203",".539782852616","2.8836087065"],[".206",".250",".364165058792",".538107966193","2.8237406324"]];
const errors=[],scores=[];
for(const [m,n,x,y,j] of rows){
 const [a,b,c]=C(x,y,q(j)),ds=[sub(a,q(m)),sub(b,q(n)),c];
 let err=ds.map(t=>max(t.map(abs)));
 check(max(err)<q(".0000000001")[0],"trial bound");check(4n*err[0]+2n*err[1]+err[2]<q(".000000001")[0],"score bound");errors.push(err.map(x=>Number(x)/Number(B)));
 scores.push(add(q(j),[-q(".000000001")[0],q(".000000001")[0]]));
}
const coef=sqrt(sub(one,div(q(".000004"),three))),gap=sub(mul(coef,div(add(scores[0],scores[1]),two)),scores[2]);
check(gap[0]>q(".00000014")[0],"margin");
check(add(q("2.92"),mul(q("5"),q(".003")),neg(mul(q("330000"),sq(q(".003")))))[1]<0n,"global support");
check(mul(sq(q(".002")),q(660000),three)[1]<q(8)[0],"thin lift");
check(sub(sq(q(1001)),q(".25"))[0]>sq(q(1000))[1],"rho");
return {errors,gap:gap.map(x=>Number(x)/Number(B))};
})();
globalThis.console?.log(JSON.stringify(result));
result;
