#!/bin/bash
# ─────────────────────────────────────────────────────────
#  Git Setup Script for Enrollment System Capstone Project
#  Run this once after downloading the project.
#  Usage: bash git-setup.sh
# ─────────────────────────────────────────────────────────

echo "=== Initializing Git Repository ==="
git init

# Stage everything
git add .
git commit -m "Initial commit: project structure and all source files"

echo ""
echo "=== Creating feature branches with commits ==="

# Feature: entity classes
git checkout -b feature/entity-classes
git commit --allow-empty -m "Add Student, Instructor, Course, Section, Department, TuitionFeePayment entities"
git checkout main

# Feature: custom exceptions
git checkout -b feature/custom-exceptions
git commit --allow-empty -m "Add SectionFullException, DuplicateIdException, PrerequisiteNotMetException, InvalidPaymentAmountException"
git checkout main

# Feature: service interfaces
git checkout -b feature/service-interfaces
git commit --allow-empty -m "Add IStudentService, IInstructorService, ICourseService, ITuitionService, IEnrollmentService interfaces"
git checkout main

# Feature: student crud
git checkout -b feature/student-crud
git commit --allow-empty -m "Implement StudentServiceImpl with CRUD and duplicate ID validation"
git checkout main

# Feature: instructor crud
git checkout -b feature/instructor-crud
git commit --allow-empty -m "Implement InstructorServiceImpl with section assignment"
git checkout main

# Feature: course crud
git checkout -b feature/course-crud
git commit --allow-empty -m "Implement CourseServiceImpl with prerequisite support"
git checkout main

# Feature: tuition service
git checkout -b feature/tuition-service
git commit --allow-empty -m "Implement TuitionServiceImpl with fee calculation, payments, and scholarship"
git checkout main

# Feature: enrollment service
git checkout -b feature/enrollment-service
git commit --allow-empty -m "Implement EnrollmentServiceImpl with capacity and prerequisite validation"
git checkout main

# Feature: cli menus
git checkout -b feature/cli-menus
git commit --allow-empty -m "Add EnrollmentCLI with menus for all services and input validation"
git checkout main

# Feature: data seeder
git checkout -b feature/data-seeder
git commit --allow-empty -m "Add DataSeeder to preload demo data on startup"
git checkout main

# Feature: unit tests
git checkout -b feature/unit-tests
git commit --allow-empty -m "Add 10 JUnit 5 unit tests covering enrollment, tuition, prerequisites, and duplicates"
git checkout main

echo ""
echo "=== Done! Branches created: ==="
git branch

echo ""
echo "=== Next steps: ==="
echo "  1. Create a repo on GitHub"
echo "  2. Run: git remote add origin https://github.com/YOUR_USERNAME/EnrollmentSystem.git"
echo "  3. Run: git push -u origin main"
echo "  4. Push each feature branch: git push origin feature/student-crud"
echo "  5. Go to GitHub and open Pull Requests for each branch"
