//2. Accept three sides of a triangle from the user and determine whether the triangle is
//equilateral, isosceles, or scalene.

void main(){ 
    
    int a =3;
    int b = 3; 
    int c = 3;
	
	
	if(a==b &&b ==c){
		printf("Triangle is equilateral");
	}else if(a==b || b==c || a==c){
		printf("Triangle is isoscales");
	}else{
		printf("Triangle is scalene");
	}
}