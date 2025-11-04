// Write a C program to swap two numbers using a temporary third variable.

void main(){
	int a = 3;
	int b = 5;
	int temp;
	
	temp = a;
	a = b;
	b = temp;
	
	printf("a = %d\nb = %d",a,b);
}