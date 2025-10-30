import 'package:banha_flutter3/employee.dart';
import 'package:banha_flutter3/model/course.dart';
import 'package:flutter/material.dart';

final List<Course> courses = [
  Course(
    name: 'Flutter for Beginners',
    price: 29.99,
    description: 'Intro to Flutter and widgets',
    duration: 8,
  ),
  Course(
    name: 'Advanced Dart',
    price: 39.99,
    description: 'Deep dive into Dart language features',
    duration: 12,
  ),
  Course(
    name: 'Kotlin Coroutines',
    price: 34.50,
    description: null,
    duration: 10,
  ),
  Course(
    name: 'Android Jetpack',
    price: 45.00,
    description: 'Architecture components and best practices',
    duration: 14,
  ),
  Course(
    name: 'Data Structures in Java',
    price: 24.00,
    description: 'Algorithms and data structures',
    duration: 16,
  ),
  Course(
    name: 'Machine Learning Basics',
    price: 59.99,
    description: 'Intro to ML concepts and tools',
    duration: 20,
  ),
  Course(
    name: 'Backend with Python',
    price: 49.00,
    description: null,
    duration: 18,
  ),
  Course(
    name: 'UI/UX Design Principles',
    price: 19.99,
    description: 'Design patterns and prototyping',
    duration: 6,
  ),
  Course(
    name: 'Testing with Gradle',
    price: 27.50,
    description: 'CI, testing and build automation',
    duration: 7,
  ),
  Course(
    name: 'Pub & Dart Packaging',
    price: 15.00,
    description: 'Publishing and versioning Dart packages',
    duration: 4,
  ),
];

final List<Employee> employees = [
  Employee(
    name: 'Alice Johnson',
    position: 'Senior Android Engineer',
    phone: '555-0101',
    email: 'alice.johnson@example.com',
    image: null,
    bio: 'Focuses on Kotlin, Jetpack and architecture.',
  ),
  Employee(
    name: 'Ben Martinez',
    position: 'Backend Developer',
    phone: null,
    email: 'ben.martinez@example.com',
    image: 'https://images.pexels.com/photos/1704488/pexels-photo-1704488.jpeg',
    bio: 'Python, microservices and REST APIs.',
  ),
  Employee(
    name: 'Clara Nguyen',
    position: 'Flutter Developer',
    phone: '555-0123',
    email: 'clara.nguyen@example.com',
    image: 'https://images.pexels.com/photos/943084/pexels-photo-943084.jpeg',
    bio: null,
  ),
  Employee(
    name: 'Diego Silva',
    position: 'DevOps Engineer',
    phone: '555-0145',
    email: null,
    image: null,
    bio: 'CI/CD, Docker, Kubernetes and Gradle integration.',
  ),
  Employee(
    name: 'Eva Schmidt',
    position: 'QA Engineer',
    phone: null,
    email: 'eva.schmidt@example.com',
    image: null,
    bio: 'Automated testing, test strategies and CI pipelines.',
  ),
  Employee(
    name: 'Faisal Khan',
    position: 'Mobile Architect',
    phone: '555-0167',
    email: 'faisal.khan@example.com',
    image: 'https://images.pexels.com/photos/771742/pexels-photo-771742.jpeg',
    bio: 'Cross-platform strategies, Dart, Kotlin and performance.',
  ),
  Employee(
    name: 'Grace Lee',
    position: 'Data Scientist',
    phone: null,
    email: null,
    image: 'https://images.pexels.com/photos/432059/pexels-photo-432059.jpeg',
    bio: 'ML models, data pipelines and model evaluation.',
  ),
  Employee(
    name: 'Hiro Tanaka',
    position: 'Java Engineer',
    phone: '555-0189',
    email: 'hiro.tanaka@example.com',
    image: null,
    bio: null,
  ),
  Employee(
    name: 'Imani Okoye',
    position: 'UX Designer',
    phone: null,
    email: 'imani.okoye@example.com',
    image: 'https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg',
    bio: 'User research, prototyping and design systems.',
  ),
  Employee(
    name: 'Jonas Berg',
    position: 'Build & Packaging Specialist',
    phone: '555-0200',
    email: null,
    image: null,
    bio: 'Gradle expert and Dart/pub packaging workflows.',
  ),
];

List<String> options = ['Previous', 'Recent', 'Upcoming'];
List<IconData> optionsIcons = [
  Icons.align_horizontal_left,
  Icons.align_horizontal_center,
  Icons.align_horizontal_right,
];
