package main

import (
	"encoding/json"
	"net/http"
)

type Course struct {
	ID      int    `json:"id"`
	Code    string `json:"code"`
	Title   string `json:"title"`
	Credits int    `json:"credits"`
}

func getCourses(w http.ResponseWriter, r *http.Request) {
	rows, err := db.Query("SELECT id, code, title, credits FROM courses")
	if err != nil {
		http.Error(w, err.Error(), 500)
		return
	}
	defer rows.Close()

	var courses []Course

	for rows.Next() {
		var c Course
		rows.Scan(&c.ID, &c.Code, &c.Title, &c.Credits)
		courses = append(courses, c)
	}

	json.NewEncoder(w).Encode(courses)
}

func createCourse(w http.ResponseWriter, r *http.Request) {
	var c Course
	json.NewDecoder(r.Body).Decode(&c)

	err := db.QueryRow(
		"INSERT INTO courses (code, title, credits) VALUES ($1,$2,$3) RETURNING id",
		c.Code, c.Title, c.Credits,
	).Scan(&c.ID)

	if err != nil {
		http.Error(w, err.Error(), 500)
		return
	}

	w.WriteHeader(http.StatusCreated)
	json.NewEncoder(w).Encode(c)
}
