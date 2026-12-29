// Standalone exact finite verification for the normalizer theorem.
function choose(n,k){if(n<k)return 0n;let a=1n;for(let i=1;i<=k;i++)a=a*BigInt(n-i+1)/BigInt(i);return a}
function fact(n){let z=1n;for(let j=1;j<=n;j++)z*=BigInt(j);return z}
function partitions(n,max,p,cb){if(!n){cb(p);return}for(let a=Math.min(n,max);a>0;a--)partitions(n-a,a,[...p,a],cb)}
function selfConjugates(d,visit){
 function rec(left,max,arms){
  if(left===0){
   const L=arms[0]+1,p=Array(L).fill(0);
   for(let i=0;i<arms.length;i++)for(let j=i;j<=i+arms[i];j++){p[i]=Math.max(p[i],j+1);p[j]=Math.max(p[j],i+1)}
   if(p.reduce((a,b)=>a+b,0)!==d||p.some((m,i)=>m<1||m!==p.filter(t=>t>i).length))throw Error("invalid diagram");
   visit(p);return;
  }
  let h=Math.min(max,left);if(h%2===0)h--;
  for(;h>0;h-=2)rec(left-h,h-2,[...arms,(h-1)/2]);
 }
 rec(d,d,[]);
}
function stats(d,p){
 const q=Array.from({length:p[0]},(_,i)=>p.filter(x=>x>i).length);
 let R=0n,C=0n,T=0n,S2=0n,hook=1n;
 for(let i=0;i<p.length;i++)for(let j=0;j<p[i];j++){hook*=BigInt(p[i]-j+q[j]-i-1);S2+=BigInt((i-j)**2)}
 for(let a of p)R+=choose(a,2);
 for(let a of q){C+=choose(a,2);T+=choose(a,3)}
 let F=fact(d);if(F%hook)throw Error("hook");
 return {f:F/hook,R,C,T,S2,self:p.toString()===q.toString(),diag:p.filter((m,i)=>m>i).length};
}
function q22(d,p){
 const a=stats(d,p);if(!a.self||a.f%2n)throw Error("self/half");
 const {f,C,T,S2,diag}=a,D=choose(d,2),M=3n*choose(d,4),split=(d-diag)%4===0;
 const n=split?f/2n:f,B=C*(C-1n)/2n-3n*T,t=3n*S2-2n*D;
 const slack=(m)=>4n*M*B*(m+2n)-8n*M*M-m*t*t;
 return {split,n,slack:slack(n),halfSlack:slack(f/2n),S2};
}
let total=0,nonSplit=0,trivial=0,smallSelf=0,minSmall=null,smallRows=[];
for(let d=7;d<=9;d++){
 const D=choose(d,2);
 partitions(d,d,[],p=>{
  total++;const {f,R,C,self}=stats(d,p);
  if(f===1n){trivial++;return}
  if(!self){const B=R>C?R:C,s=B*D*(f+2n)-2n*D*D-f*(R-C)**2n;if(s<=0n)throw Error("Q_T");nonSplit++;if(minSmall===null||s<minSmall)minSmall=s;return}
  smallSelf++;
  const a=q22(d,p),row={d,p,n:String(a.n),slack:String(a.slack)};
  if(a.slack<=0n){
   const M3=2n*choose(d,3),numTrace=a.n*(a.S2-D);
   if(numTrace%M3)throw Error("Q3 trace");
   const chi=numTrace/M3,num=M3*(chi*chi+a.n+chi),den=a.n*(a.n+2n),lower=2n*choose(p[0],3);
   if(lower*den<=num)throw Error("Q3");
   const gcd=(a,b)=>b===0n?a:gcd(b,a%b),g=gcd(num,den);
   row.chi=String(chi);row.meanQ3=String(num/g)+"/"+String(den/g);row.lower=String(lower)
  }
  smallRows.push(row);
 });
}
let count=0,real=0,min=null,minHalf=null;
for(let d=10;d<=99;d++)selfConjugates(d,p=>{
 const a=q22(d,p);if(a.slack<=0n||a.halfSlack<=0n)throw Error("Q22");
 count++;if(a.split)real++;
 if(min===null||a.slack<min)min=a.slack;
 if(minHalf===null||a.halfSlack<minHalf)minHalf=a.halfSlack;
});
console.log(JSON.stringify({total,nonSplit,trivial,smallSelf,minSmall:String(minSmall),smallRows,
count,real,complex:count-real,min:String(min),minHalf:String(minHalf)},null,2));

/* Output
{
  "total": 67,
  "nonSplit": 56,
  "trivial": 6,
  "smallSelf": 5,
  "minSmall": "462",
  "smallRows": [
    {
      "d": 7,
      "p": [
        4,
        1,
        1,
        1
      ],
      "n": "20",
      "slack": "-95760",
      "chi": "2",
      "meanQ3": "91/22",
      "lower": "8"
    },
    {
      "d": 8,
      "p": [
        4,
        2,
        1,
        1
      ],
      "n": "90",
      "slack": "272160"
    },
    {
      "d": 8,
      "p": [
        3,
        3,
        2
      ],
      "n": "42",
      "slack": "184800"
    },
    {
      "d": 9,
      "p": [
        5,
        1,
        1,
        1,
        1
      ],
      "n": "35",
      "slack": "-712152",
      "chi": "5",
      "meanQ3": "312/37",
      "lower": "20"
    },
    {
      "d": 9,
      "p": [
        3,
        3,
        3
      ],
      "n": "42",
      "slack": "598752"
    }
  ],
  "count": 40421,
  "real": 20262,
  "complex": 20159,
  "min": "9248400",
  "minHalf": "8870400"
}
*/
