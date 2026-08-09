import java.util.Scanner;

class Search{
public static void main(String [] args){
boolean found=false;

Scanner sc = new Scanner(System.in);
int [] arr = new int[6];

System.out.print("Enter Elements:");
for(int i=0; i<arr.length; i++){
 arr[i] = sc.nextInt();
}

System.out.print("Enter element to search:" );
int search=sc.nextInt();

for(int i=0; i<arr.length; i++){
if(arr[i]==search){
System.out.print("Element Found");
found=true;
break;
}

}
if(!found){
System.out.print("Element not Found");
}
}
}
