package com.example.Service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.example.ModelClass.Marks;
import com.example.ModelClass.Question;
import com.example.ModelClass.Student;

@Service
public interface OnlineexamService {

	void savetodb(Student student);

	void saveQuestion(Question question);

	 Student getStudentById(Long studentId);      // 🔹 fetch student by ID
	    Question getQuestionById(int id);

		void savetodb2(Marks marks);

		List<Student> getAllStudents();

		List<Marks> getAllMarks();
}
