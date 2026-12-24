// Independent finite simulation of Lichev-Mitsche online nearest neighbor tree in d=1.
// Unit circle rescaling; iid uniform spatial points and iid uniform arrival marks.
// Counts actual graph degree==1, including first vertex if it is a leaf.
// Supporting numerical consistency only, not a proof.
let seed=0x9e3779b97f4a7c15n,mask=(1n<<64n)-1n;
function rnd(){seed=(seed+0x9e3779b97f4a7c15n)&mask;let z=seed;z=((z^(z>>30n))*0xbf58476d1ce4e5b9n)&mask;z=((z^(z>>27n))*0x94d049bb133111ebn)&mask;z^=z>>31n;return Number(z>>11n)/9007199254740992}
function sample(n){
 let points=Array.from({length:n},()=>({x:rnd(),t:rnd()})).sort((a,b)=>a.x-b.x);
 let order=Array.from({length:n},(_,i)=>i).sort((a,b)=>points[a].t-points[b].t);
 let ft=new Int32Array(n+1),deg=new Int32Array(n);
 function add(i){for(i++;i<=n;i+=i&-i)ft[i]++}
 function prefix(i){let s=0;for(;i>0;i-=i&-i)s+=ft[i];return s}
 function kth(k){let idx=0;for(let bit=2**Math.floor(Math.log2(n));bit>=1;bit=Math.floor(bit/2)){let j=idx+bit;if(j<=n&&ft[j]<=k){idx=j;k-=ft[j]}}return idx}
 add(order[0]);for(let a=1;a<n;a++){let i=order[a],c=prefix(i),l=kth(c>0?c-1:a-1),r=kth(c<a?c:0);let dl=(points[i].x-points[l].x+1)%1,dr=(points[r].x-points[i].x+1)%1;let p=dl<dr?l:r;deg[i]++;deg[p]++;add(i)}
 let leaves=0;for(let d of deg)if(d===1)leaves++;return leaves/n
}
let out=[];for(let n of [2000,10000,50000]){let reps=n===50000?20:100,a=[];for(let j=0;j<reps;j++)a.push(sample(n));let mean=a.reduce((x,y)=>x+y,0)/reps,sd=Math.sqrt(a.reduce((s,x)=>s+(x-mean)**2,0)/(reps-1));out.push({n,reps,mean,sd,sem:sd/Math.sqrt(reps),min:Math.min(...a),max:Math.max(...a)})}
console.log(JSON.stringify(out,null,2));
