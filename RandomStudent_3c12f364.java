public class Student {
    // 学生属性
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

    // 无参构造函数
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
        this.age = age;
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setMajor(String major) {
        this.major = major;
    }

    public void setGpa(double gpa) {
        this.gpa = gpa;
    }

    // 方法：显示学生信息
    public void displayInfo() {
        System.out.println("学生信息：");
        System.out.println("姓名：" + name);
        System.out.println("年龄：" + age);
        System.out.println("学号：" + studentId);
        System.out.println("专业：" + major);
        System.out.println("GPA：" + gpa);
    }

    // 方法：判断学生是否为优秀学生
    public boolean isExcellentStudent() {
        return gpa >= 3.5;
    }

    // 方法：更新GPA
    public void updateGpa(double newGpa) {
        if (newGpa >= 0.0 && newGpa <= 4.0) {
            this.gpa = newGpa;
            System.out.println("GPA已更新为：" + newGpa);
        } else {
            System.out.println("无效的GPA值，GPA应在0.0到4.0之间");
        }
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
                '}';
    }

    // 主方法用于测试
    public static void main(String[] args) {
        // 创建一个学生对象
        Student student1 = new Student("张三", 20, "2021001", "计算机科学", 3.8);
        
        // 显示学生信息
        student1.displayInfo();
        
        // 检查是否为优秀学生
        if (student1.isExcellentStudent()) {
            System.out.println(student1.getName() + " 是优秀学生");
        } else {
            System.out.println(student1.getName() + " 不是优秀学生");
        }
        
        // 更新GPA
        student1.updateGpa(3.9);
        
        // 显示更新后的信息
        System.out.println("更新后的学生信息：" + student1.toString());
    }
}