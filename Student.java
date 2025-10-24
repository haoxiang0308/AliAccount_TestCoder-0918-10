public class Student {
    // 私有成员变量
    private String name;
    private int age;
    private String studentId;
    private double gpa;
    private String major;

    // 构造函数
    public Student(String name, int age, String studentId, double gpa, String major) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
        this.major = major;
    }

    // 默认构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.gpa = 0.0;
        this.major = "";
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

    public double getGpa() {
        return gpa;
    }

    public String getMajor() {
        return major;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) { // 确保年龄为正数
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // 确保GPA在合理范围内
            this.gpa = gpa;
        }
    }

    public void setMajor(String major) {
        this.major = major;
    }

    // 自定义方法
    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("GPA: " + gpa);
        System.out.println("专业: " + major);
    }

    public boolean isExcellentStudent() {
        return gpa >= 3.5; // GPA大于等于3.5被认为是优秀学生
    }

    public int getStudyYear() {
        // 假设根据GPA估算学习年数，GPA越高可能学习时间越长
        if (gpa >= 3.7) return 4;
        else if (gpa >= 3.0) return 3;
        else if (gpa >= 2.0) return 2;
        else return 1;
    }

    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", gpa=" + gpa +
                ", major='" + major + '\'' +
                '}';
    }

    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        Student student1 = new Student("张三", 20, "2021001", 3.8, "计算机科学");
        Student student2 = new Student();

        // 显示学生信息
        student1.displayInfo();
        System.out.println();

        // 测试其他方法
        System.out.println("是否为优秀学生: " + student1.isExcellentStudent());
        System.out.println("预计学习年数: " + student1.getStudyYear());

        // 使用setter方法修改信息
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2021002");
        student2.setGpa(3.2);
        student2.setMajor("数学");

        System.out.println("\n第二个学生信息:");
        System.out.println(student2.toString());
    }
}