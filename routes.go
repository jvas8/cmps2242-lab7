package main

import "net/http"

func registerRoutes() {
	http.HandleFunc("/students", getStudents)
	http.HandleFunc("/students/create", createStudent)

	http.HandleFunc("/courses", getCourses)
	http.HandleFunc("/courses/create", createCourse)
}
