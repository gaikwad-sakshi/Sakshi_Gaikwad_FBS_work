//3. Write a program to find greatest of three numbers using nested if-else.

void main(){
	int num1 = 9;
	int num2 = 6;
	int num3 = 7;
	
	if(num1>num2 && num1>num3){
		printf("Num1 is greatest");
	}else if(num2>num1 && num2>num3){
		printf("Num2 is greatest");
	}else{
		printf("Num3 is greatest");
	}
}