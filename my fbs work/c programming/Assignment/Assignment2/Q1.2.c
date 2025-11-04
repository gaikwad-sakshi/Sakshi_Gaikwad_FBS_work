//1. Accept two numbers from user and an operator (+,-,/,*,%) based on that perform the
//desired operations.

void main(){ 

		int ch = 1;
		int a = 5,b =4;
		int c;
		
		if(ch==1){
			c = a+b;
		}else if(ch==2){
			c = a - b;
		}else if(ch==3){
			c= a*b;
		}else if(ch==4){
			c = a/b;
		}else{
			printf("Invalid");
		}
	
}