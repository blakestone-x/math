// Exact bounded diagnostics for the sharp Enami count; proof is analytic.
function choose(n,k){let r=1n;for(let i=1;i<=k;i++)r=r*BigInt(n-i+1)/BigInt(i);return r;}
function bound(m){if(m===1)return 1n;if(m%2===0)return choose(m,m/2);return 2n*choose(m-1,(m-3)/2);}
function count(a){let q=0n,T=a.reduce((s,x)=>s+x,0);for(let mask=0;mask<(1<<a.length);mask++){let t=0;for(let i=0;i<a.length;i++)if(mask>>i&1)t+=a[i];if(2*t===T)q++;}return q;}
let checked=0,sharp=0;
for(let m=2;m<=16;m++){let a=Array(m).fill(1);if(m%2)a[m-1]=2;if(count(a)!==bound(m))throw Error("sharp "+m);sharp++;}
for(let m=2;m<=8;m++){let a=Array(m).fill(1);for(let t=0;t<3**m;t++){let q=t;for(let i=0;i<m;i++){a[i]=q%3+1;q=Math.floor(q/3);}if(count(a)>bound(m))throw Error("bound "+a);checked++;}}
console.log(JSON.stringify({checked,sharp})); // {"checked":9837,"sharp":15}
