package com.example.Controller;

import java.util.List;
import java.util.Map;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.servlet.ModelAndView;

import com.example.ModelClass.Marks;
import com.example.ModelClass.Question;
import com.example.ModelClass.Student;
import com.example.Service.OnlineexamService;

import jakarta.persistence.EntityManager;
import jakarta.persistence.TypedQuery;

@RestController
public class LoginController {
	
	@Autowired
	OnlineexamService service;
	@Autowired
	EntityManager entity;
	


	@RequestMapping("/")
	public ModelAndView index()
	{
		return new ModelAndView("index");
	}
	 @RequestMapping("/loginurl")
	 public ModelAndView loginurl(@RequestParam String username, @RequestParam String password) {

	     // ✅ Admin login
	     if (username.equals("Admin") && password.equals("1234")) {
	         return new ModelAndView("adminwork");
	     }

	     // ✅ Student login (check DB)
	     TypedQuery<Student> query = entity.createQuery(
	             "SELECT s FROM Student s WHERE s.name = :username AND s.password = :password", Student.class);
	     query.setParameter("username", username);
	     query.setParameter("password", password);

	     try {
	         Student student = query.getSingleResult();
	         Long id = student.getId();

	         if (student != null) {
	             // ✅ Check if student already attended the test
	             TypedQuery<Marks> marksQuery = entity.createQuery(
	                     "SELECT m FROM Marks m WHERE m.student.id = :id", Marks.class);
	             marksQuery.setParameter("id", id);

	             List<Marks> marksList = marksQuery.getResultList();

	             if (!marksList.isEmpty()) {
	                 // Student already has a Marks entry → test attended
	                 return new ModelAndView("alreadyAttended")
	                         .addObject("student", student)
	                         .addObject("score", marksList.get(0).getScore())
	                         .addObject("percentage", marksList.get(0).getPercentage());
	             }

	             // ✅ If not attended → load questions
	             TypedQuery<Question> query1 = entity.createQuery("SELECT q FROM Question q", Question.class);
	             List<Question> questions = query1.getResultList();

	             ModelAndView mv1 = new ModelAndView("studentwork");
	             mv1.addObject("questions", questions);
	             mv1.addObject("userid", id);
	             return mv1;
	         }
	     } catch (Exception e) {
	         // No student found
	     }

	     // ❌ Invalid login
	     ModelAndView mv = new ModelAndView("index");
	     mv.addObject("error", "Invalid Username or Password!");
	     return mv;
	 }

	@RequestMapping("/adduserurl")
	public ModelAndView adduser()
	{
		return new ModelAndView("addStudent");
	}
	@RequestMapping("/addquestionurl")
	public ModelAndView addquestionurl()
	{
		return new ModelAndView("addQuestion");
	}
	
    @GetMapping("/viewstudent")
    public ModelAndView viewStudent() {
        List<Student> students = service.getAllStudents();
        return new ModelAndView("viewtable", "students", students);
    }
	@RequestMapping("/savestudenttodb")
	public ModelAndView savestudenttodb(
	        @RequestParam("name") String name,
	        @RequestParam("age") int age,
	        @RequestParam("selectedGender") String gender,
	        @RequestParam("dob") String dob,
	        @RequestParam("address") String address,
	        @RequestParam("aadhaar") String aadharNo,
	        @RequestParam("pan") String panNum,
	        @RequestParam("status") String status,
	        @RequestParam("password") String password)  // 🔹 new field
	{
	    Student student = new Student();
	    student.setName(name);
	    student.setAge(age);
	    student.setGender(gender);
	    student.setDob(dob);
	    student.setAddress(address);

	    // new fields
	    student.setAadharNo(aadharNo);
	    student.setPanNum(panNum);
	    student.setStatus(status);
	    student.setPassword(password); // 🔹 set password

	    service.savetodb(student);

	    return new ModelAndView("addStudent"); 
	}
	

    @RequestMapping("/savequestion")
    public ModelAndView saveQuestion(
            @RequestParam("questionText") String questionText,
            @RequestParam("optionA") String optionA,
            @RequestParam("optionB") String optionB,
            @RequestParam("optionC") String optionC,
            @RequestParam("optionD") String optionD,
            @RequestParam("correctAnswer") String correctAnswer) {

        Question question = new Question();
        question.setQuestionText(questionText);
        question.setOptionA(optionA);
        question.setOptionB(optionB);
        question.setOptionC(optionC);
        question.setOptionD(optionD);
        question.setCorrectAnswer(correctAnswer);

        service.saveQuestion(question);

        return new ModelAndView("addQuestion"); // JSP page after saving
    }
    @RequestMapping("/submiturl")
    public ModelAndView submitExam(@RequestParam Map<String, String> answers) {

        // ✅ Get studentId from answers
        String studentIdStr = answers.get("studentId");
        if (studentIdStr == null) {
            return new ModelAndView("index").addObject("error", "Student ID missing!");
        }

        Long studentId = Long.parseLong(studentIdStr);
        Student student = service.getStudentById(studentId);

        if (student == null) {
            return new ModelAndView("index").addObject("error", "Student not found!");
        }

        int score = 0;
        int total = answers.size() - 1; // exclude studentId

        for (Map.Entry<String, String> entry : answers.entrySet()) {
            if (entry.getKey().equals("studentId")) continue;

            int qId = Integer.parseInt(entry.getKey().replace("answer", ""));
            String givenAns = entry.getValue();

            Question question = service.getQuestionById(qId);
            if (question != null && givenAns.equalsIgnoreCase(question.getCorrectAnswer())) {
                score++;
            }
        }

        double percentage = (score * 100.0) / total;

        // ✅ Save score into student
       Marks marks=new Marks();
       
       marks.setScore(score);
       marks.setTotal(total);
       marks.setPercentage(percentage);
       marks.setStudent(student);
        service.savetodb(student);
        service.savetodb2(marks);

        // return result.jsp
        ModelAndView mv = new ModelAndView("result");
        mv.addObject("student", student);
        mv.addObject("score", score);
        mv.addObject("total", total);
        mv.addObject("percentage", percentage);
        return mv;
    }

    @GetMapping("/scorestudent")
    public ModelAndView getScores() {
        List<Marks> marksList = service.getAllMarks();

        ModelAndView mv = new ModelAndView("scoretable"); // JSP name = scoretable.jsp
        mv.addObject("marksList", marksList);
        return mv;
    }
    @RequestMapping("/backtohome")
    public ModelAndView backToHome() {
        return new ModelAndView("index"); // or "studenthome" if you want another page
    }
    @RequestMapping("/adminworkurl")
    public ModelAndView adminwork() {
        return new ModelAndView("adminwork"); // JSP name = adminDashboard.jsp
    }


}
