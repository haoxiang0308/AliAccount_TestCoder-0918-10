/**
 * 学生类，包含学生的基本信息和相关方法
 */
public class Student {
    // 学生属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 无参构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }
    
    // 有参构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // Getter方法
    public String getName() {
        return name;
    }
    
    public int getAge() {
        return age;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public String getMajor() {
        return major;
    }
    
    public double getGpa() {
        return gpa;
    }
    
    // Setter方法
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0) {
            this.age = age;
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {
            this.gpa = gpa;
        }
    }
    
    // 计算成绩等级的方法
    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B";
        } else if (gpa >= 2.0) {
            return "C";
        } else if (gpa >= 1.0) {
            return "D";
        } else {
            return "F";
        }
    }
    
    // 判断是否为优秀学生
    public boolean isExcellentStudent() {
        return gpa >= 3.7;
    }
    
    // 显示学生信息
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("成绩等级: " + getGradeLevel());
    }
    
    // 重写toString方法
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                ", gradeLevel='" + getGradeLevel() + '\'' +
                '}';
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("张三", 20, "2023001", "计算机科学", 3.8);
        Student student2 = new Student();
        
        // 测试getter和setter方法
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2023002");
        student2.setMajor("数学");
        student2.setGpa(3.5);
        
        // 显示学生信息
        student1.displayInfo();
        System.out.println();
        student2.displayInfo();
        
        // 测试其他方法
        System.out.println("\n" + student1.getName() + " 是优秀学生吗? " + student1.isExcellentStudent());
        System.out.println(student2.getName() + " 是优秀学生吗? " + student2.isExcellentStudent());
        
        // 测试toString方法
        System.out.println("\n使用toString方法:");
        System.out.println(student1.toString());
        System.out.println(student2.toString());
    }
}