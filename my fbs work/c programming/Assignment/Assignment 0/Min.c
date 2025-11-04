//Write a C program to convert given minutes into hours and remaining minutes.

void main(){
	 int hours,min,minuts;
	 minuts = 199;
	 
	 hours = minuts/60;
	 min = minuts%60;
	 
	 printf("%d minuts = %d hours and %d min",minuts,hours,min);
}