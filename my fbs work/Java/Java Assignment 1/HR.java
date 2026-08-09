import java.util.Scanner;

class HR{
int id;
String name;
double salary,commission;

HR(){
this.id=100;
this.name="Shree";
this.salary=50000;
this.commission=20000;
}

HR(int a,String b,double c,double d){
this.id=a;
this.name=b;
this.salary=c;
this.commission=d;
}
void setId(int s){
this.id=s;
}
void setName(String s){
this.name=s;
}
void setSalary(double s){
this.salary=s;
}
void setCommission(double s){
this.commission=s;
}

int getId(){
return this.id;
}
String getName(){
return this.name;
}
double getSalary(){
return this.salary;
}
double getCommission(){
return this.commission;
}

 void display(){
System.out.println("ID = "+this.id);
System.out.println("Name = "+this.name);
System.out.println("Salary = "+this.salary);
System.out.println("Commission = "+this.commission);
}
}

class TestHR{
public static void main(String args[]){
Scanner sc = new Scanner(System.in);
System.out.println("Enter ID:");
int id= sc.nextInt();

sc.nextLine();
System.out.println("Enter Name:");
String name= sc.nextLine();

System.out.println("Enter Salary:");
double salary= sc.nextDouble();
  
System.out.println("Enter Commission:");
double commission= sc.nextDouble();

HR h3 = new HR(id,name,salary,commission);
  
  
  HR h1;
h1 = new HR();

HR h2 = new HR(103,"Sneha",80000,15000);

h1.setId(101);
h1.setName("Sakshi");
h1.setSalary(90000);
h1.setCommission(20000);
h1.display();
h2.display();
h3.display();

}
}

