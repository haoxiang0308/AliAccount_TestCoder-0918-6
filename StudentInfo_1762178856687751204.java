public class Student {
    // 学生信息属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 构造函数
    public Student(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // 默认构造函数
    public Student() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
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
    
    // 学生行为方法
    public void study(String subject) {
        System.out.println(name + " is studying " + subject);
    }
    
    public void takeExam(String subject) {
        System.out.println(name + " is taking an exam in " + subject);
    }
    
    public String getStudentInfo() {
        return "Student Info:\n" +
               "Name: " + name + "\n" +
               "Age: " + age + "\n" +
               "Student ID: " + studentId + "\n" +
               "Major: " + major + "\n" +
               "GPA: " + gpa;
    }
    
    public boolean isHonorStudent() {
        return gpa >= 3.5;
    }
    
    public int yearsUntilGraduation(int currentYear, int enrollmentYear) {
        // 假设学制为4年
        int expectedGraduationYear = enrollmentYear + 4;
        return expectedGraduationYear - currentYear;
    }
    
    @Override
    public String toString() {
        return "Student{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }
    
    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生实例
        Student student1 = new Student("张三", 20, "S001", "计算机科学", 3.8);
        Student student2 = new Student();
        
        // 测试getter和setter
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("S002");
        student2.setMajor("数学");
        student2.setGpa(3.6);
        
        // 显示学生信息
        System.out.println(student1.getStudentInfo());
        System.out.println("\n" + student2.getStudentInfo());
        
        // 测试其他方法
        student1.study("数据结构");
        student1.takeExam("算法");
        System.out.println("\nIs " + student1.getName() + " an honor student? " + student1.isHonorStudent());
        
        System.out.println("\nUsing toString method:");
        System.out.println(student1.toString());
        System.out.println(student2.toString());
    }
}