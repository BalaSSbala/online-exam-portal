package com.example.DAO;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import com.example.ModelClass.Marks;
import com.example.ModelClass.Question;
import com.example.ModelClass.Student;
import com.example.Service.OnlineexamService;

import jakarta.persistence.EntityManager;
import jakarta.transaction.Transactional;

@Repository
@Transactional
public class OnlineExamDao implements OnlineexamService {

	@Autowired
	EntityManager entity;
	
	@Override
	public void savetodb(Student student) {
		// TODO Auto-generated method stub
		entity.persist(student);
	}

	@Override
	public void saveQuestion(Question question) {
		// TODO Auto-generated method stub
		entity.persist(question);
	}

	@Override
	public Student getStudentById(Long id) {
		// TODO Auto-generated method stub
	     return entity.find(Student.class, id);
	}

	@Override
	public Question getQuestionById(int id) {
		// TODO Auto-generated method stub
		 return entity.find(Question.class, id);
	}

	@Override
	public void savetodb2(Marks marks) {
		// TODO Auto-generated method stub
		entity.persist(marks);
	}

	@Override
	public List<Student> getAllStudents() {
		// TODO Auto-generated method stub
		String query="SELECT C FROM Student C";
		return entity.createQuery(query,Student.class).getResultList();
	}

	@Override
	public List<Marks> getAllMarks() {
		// TODO Auto-generated method stub
		String query="SELECT C FROM Marks C";
		return entity.createQuery(query,Marks.class).getResultList();
	}

	
}
