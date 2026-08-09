import java.util.Scanner;


class Student
{
	int FRN;
	String name;
	double distance;
Student(){
this.FRN=10;
this.name="Shree";
this.distance=80;
}
Student(int a, String b, double c){
this.FRN=a;
this.name=b;
this.distance=c;
}


	
	void display ()
	{
		System.out.println("\nStudent FRN no is:"+FRN+"\nStudent name is: "+name+"\nDistance in Km: "+distance);
	}
	
	void setFRN(int s)
	{
		this.FRN = s;
	}
	
	void setName(String s)
	{
		this.name = s;
	}
	
	void setDistance(double s)
	{
		this.distance = s;
	}
	
	int getFRN()
	{
		return this.FRN;
	}
	
	String getName()
	{
		return this.name;
	}
	
	double getDistance()
	{
		return this.distance;
	}

} // Student class ends here

class TestStudent
{
	public static void main (String [] args)
	{
        Scanner sc = new Scanner(System.in);
		Student S1;
		S1 = new Student();
                
                Student s2 = new Student(18,"Sneha",50);

		S1.setFRN (16);
		S1.setName ("Sakshi");
		S1.setDistance (18.34);
         System.out.println("Enter FRN:");
         int FRN = sc.nextInt();
         sc.nextLine();

         System.out.println("Enter Name:");
         String name = sc.nextLine();
         
         System.out.println("Enter Distance:");
         double distance = sc.nextDouble();

         Student s3 = new Student(FRN,name,distance);

	
		S1.display();
                s2.display();
                s3.display();	
	}
} //TestStudent class ends here