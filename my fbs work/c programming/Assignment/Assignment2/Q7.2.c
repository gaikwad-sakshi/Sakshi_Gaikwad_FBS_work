//7 Accept the age and check if the person is: Child(age<12),Teenager(12-19),Adult(20-59),Senior(60 and above).

void main(){
	int age = 67;
	
	if(age>=1 && age<12){
		printf("Child");
	} else if(age>=12 && age<=19){
		printf("Teenager");
	}else if(age>=20 &&age<=59){
		printf("Adult");
	}else if (age>=60){
		printf("Senior");
	
	}else {
		printf("Invalid age");
	}
}