function gcd(a,b){a=Math.abs(a);b=Math.abs(b);while(b){let r=a%b;a=b;b=r}return a}
function inv(a,h){for(let x=1;x<h;x++)if(a*x%h===1)return x;return 0}
function fac(h){let s=[];for(let d=2;d*d<=h;d++)if(h%d===0){s.push(d);while(h%d===0)h/=d}if(h>1)s.push(h);return s}
let fixtures=0,yes=0,checks=0,miss=0;
for(let h=2;h<=240;h++){const Q=fac(h);for(let a=1;a<h;a++)if(gcd(a,h)===1){fixtures++;let b=inv(a,h);let types=Q.map(p=>a*a%p===1?"A":a*a%p===p-1?"B":"C");let expected=h%2!==0&&(Q.length===1||(Q.length===2&&!(types[0]===types[1]&&types[0]!=="C"))||(Q.length===3&&types.every(z=>z==="C")));let actual=true;for(let n=0;n<h;n++){checks++;if([n-a,n+a,n-b,n+b].every(z=>gcd(z,h)!==1)){actual=false;break}}if(actual)yes++;if(actual!==expected)miss++;}}
console.log({fixtures,yes,checks,miss});
if(fixtures!==17543||yes!==10858||checks!==1758026||miss!==0)throw Error("unexpected check result");
