package model;
public class Student {
    private String id;
    private String name;
    private String password;
    private String role;
    private String scholarNo;
    private String contactNo;
    private String email;
    private String program;
    private String department;
    private String studentClass;
    private String section;
    private int admissionYear;
    private String address;
    private String motherName;
    private String motherContactNo;
    private String fatherName;
    private String fatherContactNo;
    private String fatherEmail;  
    public Student(String id, String name, String password, String role, String scholarNo,
                   String contactNo, String email, String program, String department,
                   String studentClass, String section, int admissionYear, String address,
                   String motherName, String motherContactNo, String fatherName,
                   String fatherContactNo, String fatherEmail) { 
        this.id = id;
        this.name = name;
        this.password = password;
        this.role = role;
        this.scholarNo = scholarNo;
        this.contactNo = contactNo;
        this.email = email;
        this.program = program;
        this.department = department;
        this.studentClass = studentClass;
        this.section = section;
        this.admissionYear = admissionYear;
        this.address = address;
        this.motherName = motherName;
        this.motherContactNo = motherContactNo;
        this.fatherName = fatherName;
        this.fatherContactNo = fatherContactNo;
        this.fatherEmail = fatherEmail; 
    }
    public String getId() { return id; }
    public String getName() { return name; }
    public String getPassword() { return password; }
    public String getRole() { return role; }
    public String getScholarNo() { return scholarNo; }
    public String getContactNo() { return contactNo; }
    public String getEmail() { return email; }
    public String getProgram() { return program; }
    public String getDepartment() { return department; }
    public String getStudentClass() { return studentClass; }
    public String getSection() { return section; }
    public int getAdmissionYear() { return admissionYear; }
    public String getAddress() { return address; }
    public String getMotherName() { return motherName; }
    public String getMotherContactNo() { return motherContactNo; }
    public String getFatherName() { return fatherName; }
    public String getFatherContactNo() { return fatherContactNo; }
    public String getFatherEmail() { return fatherEmail; } 
}
