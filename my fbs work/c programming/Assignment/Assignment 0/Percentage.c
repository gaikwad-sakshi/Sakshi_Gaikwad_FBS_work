//Write a C program to input marks of five subjects, find the total marks, and calculate
//the percentage.

void main(){
	float Maths=90,Hindi=96,English=80,Chemistry=95,Cs=98;
	float Total=500;
	float Sum;
	float Percentage;
	
	Sum = Maths+Hindi+English+Chemistry+Cs;
	Percentage = (Sum/Total)*100;
	
	printf("Percentage=%0.2f",Percentage);
	
	
}