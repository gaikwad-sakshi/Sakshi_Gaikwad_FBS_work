import java.util.Scanner; 

class SalesManager{
int id,target;
String name;
double salary,incentive;

SalesManager(){
this.id=101;
this.name="Sakshi";
this.target=10;
this.salary=80000;
this.incentive=25000;
}
SalesManager(int a,int b,String c,double d,double e){
this.id=a;
this.target=b;
this.name=c;
this.salary=d;
this.incentive=e;
}

void setId(int s){
this.id=s;
}
void setName(String s){
this.name=s;
}
void setTarget(int s){
this.target=s;
}
void setSalary(double s){
this.salary=s;
}
void setIncentive(double s){
this.incentive=s;
}
int getId(){
return this.id;
}
String getName(){
return this.name;
}
int getTarget(){
return this.target;
}
double getSalary(){
return this.salary;
}
double getIncentive(){
return this.incentive;
}
void display(){
System.out.println("ID="+id);
System.out.println("Name="+name);
System.out.println("Target="+target);
System.out.println("Salary="+salary);
System.out.println("Incentive="+incentive);
}
}

class TestSalesManager{
public static void main(String args[]){
Scanner sc = new Scanner(System.in);

System.out.println("Enter Id:");
int id = sc.nextInt();
sc.nextLine();
System.out.println("Enter Name:");
String name = sc.nextLine();

System.out.println("Enter Target:");
int target = sc.nextInt();

System.out.println("Enter Salary:");
double salary = sc.nextDouble();

System.out.println("Enter Incentive:");
double incentive = sc.nextDouble();

   SalesManager s1;
s1 = new SalesManager();
s1.setId(102);
s1.setName("Shree");
s1.setTarget(25);
s1.setSalary(50000);
s1.setIncentive(15000);

SalesManager s2 = new SalesManager(103,15,"Sneha",55000,20000);

SalesManager s3 = new SalesManager(id,target,name,salary,incentive);

s1.display();
s2.display();
s3.display();
}
}



