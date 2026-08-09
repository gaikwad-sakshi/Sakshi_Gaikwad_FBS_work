import java.util.Scanner;


class Book 
{
 int ISBN;
String bName;
String author;
String category;
double price;

Book(){
this.ISBN=101;
this.bName="The Alchemist";
this.author="Paulo Coelho";
this.category="Novel";
this.price=200;
}

Book(int a,String b,String c,String d,double e){
this.ISBN=a;
this.bName=b;
this.author=c;
this.category=d;
this.price=e;
}



void setISBN(int b)
{
	this.ISBN=b;
}
void setbName(String b)
{
	this.bName=b;
}
void setauthor(String b)
{
	this.author=b;
}
void setcategory(String b)
{
	this.category=b;
}
void setprice(double b)
{
	this.price=b;
}
int getISBN()
{
	return this.ISBN;
}
String getbName()
{
	return this.bName;
}
String getauthor()
{
	return this.author;
}
String getcategory()
{
	return this.category;
}
double getprice()
{
	return this.price;
}



void display()
{
 System.out.println("Book Id :"+this.ISBN);
  System.out.println("Book Name :"+this.bName);
 System.out.println("Book Author :"+this.author);
 System.out.println("Book category :"+this.category);
 System.out.println("Book price :"+this.price);
}
} // class Book ends here

class TestBook
{
public static void main(String args[])
{
 Book b1;
  b1 =new Book();
Book b2 = new Book(102,"Atomic Habits","James Clear","Personal Development",500);
Scanner sc = new Scanner(System.in);

System.out.println("Enter Book ID:");
int ISBN = sc.nextInt();
sc.nextLine();
System.out.println("Enter Book Name:");
String bName = sc.nextLine();

System.out.println("Enter Book Author Name:");
String author = sc.nextLine();

System.out.println("Enter Book Category:");
String category = sc.nextLine();

System.out.println("Enter Book Price:");
double price = sc.nextDouble();

Book b3 = new Book(ISBN,bName,author,category,price);





  

b1.setISBN (123);
b1.setbName("Chhava");
b1.setauthor("Shivaji Sawant");
b1.setcategory("Inspirational");
b1.setprice(260);

b1.display();
b2.display();
b3.display();




}

}// class TestBook ends here