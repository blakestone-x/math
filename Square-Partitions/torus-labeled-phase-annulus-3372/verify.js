// Cold numerical reconstruction for the torus annulus manuscript.
// Integer intervals on a 10^(-43) grid; all comparisons precede decimal formatting.
// Run with node.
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
const report=[];let worst=0;
function target(pts,vals){check(pts.length===vals.length,"length");return pts.forEach((x,i)=>{const err=sub(x,q(vals[i])),mx=max(err.map(abs));check(mx<B/10n**10n,"mismatch "+vals[i]);const e=Number(mx)/Number(B);worst=Math.max(worst,e);report.push([vals[i],Number(x[0])/Number(B),e])})}
for(const [m,t,u,x,y,expected] of [
[".06320",".45468547",".45468550",".21310933",".75119844",[".0632000025",".0631999971",".2912610272",".2912610368",".0631999868",".2912609958",".0000001762"]],
[".06321",".454641",".454643",".213126",".751177",[".0632101864",".0632098264",".2912567698",".2912574129",".0632104934",".2912587727","-.0000162060"]]]){
const Q=add(two,mul(c,sqrt(q(m)))),[a,b]=P(Q,t),[f,g]=P(Q,u),[i,j,k]=C(x,y,Q);target([a,f,b,g,i,j,k],expected);
check(a[0]>q(m)[1]&&f[1]<q(m)[0]&&b[0]>q(".29125")[1]&&g[1]<q(".29127")[0],"planar brackets");
check(m===".06320"?i[1]<q(m)[0]&&j[1]<b[0]&&k[0]>0n:i[0]>q(m)[1]&&j[0]>g[1]&&k[1]<0n,"chain direction")
}
const m1=div(one,sq(c));target([m1],[".2035217901"]);
const [a,b,t]=C(".4479390",".6093009",three),[d,e,u]=C(".44793905",".60930099",three);
target([a,b,t,d,e,u],[".2035218019",".3459477331","-.0000000540",".2035217724",".3459478312",".0000000630"]);
check(a[0]>m1[1]&&d[1]<m1[0]&&t[1]<0n&&u[0]>0n,"chain second");
check(b[0]>q(".3459477")[1]&&e[1]<q(".3459479")[0],"second bracket");
const gap=add(m1,mul(two,[b[0],e[1]]));
check(gap[0]>q(".8954172")[0]&&gap[1]<q(".8954175")[0],"Astar brackets");
const h=add(mul(two,beta),div(rt,two));
check(sub(sub(three,h),m1)[0]>div(rt,two)[1],"Astar lower");
check(sub(mul(q("1.36"),sub(three,h)),mul(q("2.44"),m1))[1]<one[0],"Astar upper");
check(add(q(".18"),div(two,pi))[1]<div(rt,two)[0],"first fits");
check(mul(sqrt(pi),add(sqrt(q(".2")),sqrt(q(".34")),sqrt(q(".54"))))[0]>three[0],"isoperimetry");
return {n:report.length,worst,report,Astar:gap.map(x=>Number(x)/Number(B))};
})();
globalThis.console?.log(JSON.stringify(result));
result;
