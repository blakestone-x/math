const mod=(x,m)=>(x%m+m)%m,N=36,G=72;
function mul(a,b,twist=0){let j=a>=N?1:0,l=b>=N?1:0,s=j?-1:1;let x=a%N,y=b%N;return (j^l)*N+mod(x%4+s*(y%4)+2*twist*j*l,4)+4*mod(Math.floor(x/4)%3+s*(Math.floor(y/4)%3),3)+12*mod(Math.floor(x/12)+s*Math.floor(y/12),3)}
function inv(a,twist=0){return a>=N?N+(a%N)-(a%4)+mod(a%4-2*twist,4):mod(-(a%4),4)+4*mod(-(Math.floor(a/4)%3),3)+12*mod(-Math.floor(a/12),3)}
const f=[29,64,25,52,0,43,4,10,71,48,59,41,11,18,42,14,45,60,68,51,56,15,33,37,9,23,32,38,20,53,69,3,21,12,40,30,62,16,31,27,7,17,66,55,1,22,63,65,47,46,49,67,6,34,19,39,2,57,61,50,54,35,70,5,8,26,36,13,28,24,44,58],base=[46,34,45,60,29,37,57,44,31,58,30,11,47,28,5,16,7,54,0,65,14,23,24,66,8,35,59,15,20,64,68,42,41,56,67,6,2,17,22,62,43,71,39,27,36,69,53,38,70,63,9,48,25,13,32,40,49,18,4,33,10,1,26,19,3,61,52,50,51,21,12,55];
function verify(f,mul,inv){let n=f.length;for(let a of [f,f.map((y,x)=>mul(x,y)),f.map((y,x)=>mul(inv(x),y))])if(a.some(x=>x<0||x>=n)||new Set(a).size!==n)throw Error('not SCM');return 3*n}
let seed=verify(f,(a,b)=>mul(a,b,1),a=>inv(a,1));verify(base,(a,b)=>mul(a,b,0),a=>inv(a,0));
let h=2,chi=x=>x>=N?1:0;
if(mul(h,h)!==0||chi(h))throw Error('h');for(let a=0;a<G;a++){if(mul(a,h)!==mul(h,a))throw Error('central');for(let b=0;b<G;b++)if(chi(mul(a,b))!==(chi(a)^chi(b)))throw Error('chi')}
let fi=new Int32Array(G);base.forEach((y,x)=>fi[y]=x);let color=new Int8Array(G).fill(-1);for(let y=0;y<G;y++)if(color[y]<0){let z=fi[mul(h,base[y])];if(z===y)throw Error('fixed');color[y]=0;color[z]=1}
let F=new Array(2*G);for(let y=0;y<G;y++){F[y]=base[y]+G*color[y];let hy=mul(h,y);F[G+hy]=mul(h,base[y])+G*color[y]}
function mul2(x,y){let a=x%G,b=y%G;return mul(a,b)+G*((x>=G?1:0)^(y>=G?1:0)^(chi(a)*chi(b)))}
function inv2(x){let a=x%G;return inv(a)+G*((x>=G?1:0)^chi(a))}
let twistValues=verify(F,mul2,inv2);console.log(JSON.stringify({seedInputs:G,seedOutputs:seed,twistedInputs:2*G,twistedOutputs:twistValues}));