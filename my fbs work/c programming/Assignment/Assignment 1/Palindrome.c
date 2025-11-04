//No is pallindrome or not

void main(){
	int num = 312;
	int r1,r2,r3,rev;
	int q1;
	
	r1 = num%10;
	q1 = num/10;
	r2 = q1%10;
	r3 = q1/10;
	
	rev = r1*100+r2*10+r3;
	
	if(rev==num){
		printf("Num is pallindrome");
	}
	else{
		printf("Not palindrome");
	}
}