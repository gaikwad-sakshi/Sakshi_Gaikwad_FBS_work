import java.util.Scanner;

class PlacedStudent{
int FRN;
String name,companyName,designation;
double distance;

PlacedStudent(){
this.FRN=101;
this.name="Shree";
this.companyName="Cognizant";
this.designation="Tester";
}

PlacedStudent(int a, String b, String c, String d){
this.FRN=a;
this.name=b;
this.companyName=c;
this.designation=d;
}



void display(){
System.out.println("FRN ="+FRN);
System.out.println("Name ="+name);
System.out.println("Distance ="+distance);
System.out.println("Company Name ="+companyName);
System.out.println("Designation ="+designation);
}

}//PlacedStudent class ends here

class TestPlacedStudent{
public static void main(String args[]){
Scanner sc = new Scanner(System.in);

System.out.println("Enter FRN:");
int FRN = sc.nextInt();
sc.nextLine();
System.out.println("Enter Name:");
String name = sc.nextLine();

System.out.println("Enter Distance:");
double distance = sc.nextDouble();
sc.nextLine();
System.out.println("Enter Company:");
String companyName = sc.nextLine();

System.out.println("Enter Designation:");
String designation = sc.nextLine();

PlacedStudent p2 = new PlacedStudent(102,"Ovi","Google","Manager");

PlacedStudent p3 = new PlacedStudent(FRN,name,companyName,designation);






  PlacedStudent p1;
p1 = new PlacedStudent();
p1.FRN=101;
p1.name="Sakshi";
p1.distance=200;
p1.companyName="Barclay";
p1.designation="Devloper";
p1.display();
p2.display();
p3.display();


}
}

