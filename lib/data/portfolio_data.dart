import '../models/project_model.dart';
import '../models/skill_model.dart';

class PortfolioData {
  static List<Project> projects = [
    Project(
      title: 'Online Exam App',
      description: 'A Flutter-based mobile application that enables users to take online exams, track their results, and manage their progress efficiently.',
      image: 'assets/images/project1.jpg',
      technologies: [
        "Easy Localization",
        "Local Database",
        "Apis",
        "Clean Architecture",
        "Cubit",
        "Injectable & GetIt",],
      liveUrl: 'https://drive.google.com/file/d/16sVHGD9bTuqSJxXXP6WF-rSfUhL3_cRb/view?usp=drive_link',
      githubUrl: 'https://github.com/Team5-Projects-Advanced-Flutter-Elevate/exam-app-group2.git',
    ),
    Project(
      title: 'Flowery E-Commerce App',
      description: 'A beautifully designed, full-featured Flutter e-commerce application tailored for flower shopping. It includes API-based payments, live order tracking, and a companion driver tracking app.',
      image: 'assets/images/project2.jpg',
      technologies: [
        "Firebase",
        "Easy Localization",
        "Apis",
        "Clean Architecture",
        "Cubit",
        "Maps",
        "Notifications",
        "Injectable & GetIt",],
      liveUrl: 'https://drive.google.com/file/d/1THdlk7sDRrGFYMQwluTriuHkqSvA2wk4/view?usp=drive_link',
      githubUrl: 'https://github.com/Team5-Projects-Advanced-Flutter-Elevate/flower_ecommerce_app_team5.git',
    ),
    Project(
      title: 'Flowery Tracking App',
      description: 'A modern delivery tracking app built for our Flower E-commerce platform. This app empowers delivery drivers to manage and track orders.',
      image: 'assets/images/project3.jpg',
      technologies: [
        "Firebase",
        "Localization",
        "Apis",
        "Clean Architecture",
        "Cubit",
        "Maps",
        "Notifications",
        "Injectable & GetIt",],
      liveUrl: 'https://drive.google.com/file/d/1n3Z77xbEDwm0IOpIboiHc77gLBztmLvq/view?usp=drive_link',
      githubUrl: 'https://github.com/Team5-Projects-Advanced-Flutter-Elevate/flower_tracking_app.git',
    ),
    Project(
      title: 'Fitness App',
      description: 'A Flutter-based fitness application designed to guide users through personalized training, nutrition, and progress tracking using AI-powered features.',
      image: 'assets/images/project4.jpg',
      technologies: [
        "Firebase",
        "Localization",
        "Local Database",
        "Apis",
        "Clean Architecture",
        "Cubit",
        "Provider",
        "Injectable & GetIt",],
      liveUrl: 'https://drive.google.com/file/d/1lzTHb12yzGkXMKTz6Hz3k7c-NziNZOYo/view?usp=drive_link',
      githubUrl: 'https://github.com/Team5-Projects-Advanced-Flutter-Elevate/super_fitness.git',
    ),
  ];

  static List<Skill> skills = [
    Skill(name: 'Flutter', icon: 'flutter', percentage: 95, category: 'Mobile'),
    Skill(name: 'Dart', icon: 'dart', percentage: 90, category: 'Language'),
    Skill(name: 'Firebase', icon: 'firebase', percentage: 85, category: 'Backend'),
    Skill(name: 'REST API', icon: 'api', percentage: 88, category: 'Backend'),
    Skill(name: 'Git', icon: 'git', percentage: 85, category: 'Tools'),
    //Skill(name: 'JavaScript', icon: 'javascript', percentage: 75, category: 'Language'),
    //Skill(name: 'Node.js', icon: 'nodejs', percentage: 70, category: 'Backend'),
    //Skill(name: 'MongoDB', icon: 'mongodb', percentage: 75, category: 'Database'),
    //Skill(name: 'SQLite', icon: 'sqlite', percentage: 80, category: 'Database'),
    Skill(name: 'UI/UX Design', icon: 'design', percentage: 85, category: 'Design'),
  ];

  static Map<String, String> socialLinks = {
    'github': 'https://github.com/Mohamed-Samir-Ibrahim/',
    'linkedin': 'https://www.linkedin.com/in/mohamed-samir-95884819b/',
    'twitter': 'https://twitter.com/Mohamed39055493/',
    'email': 'mohamed.samir.ibrahim98@gmail.com',
    'phone': '+20 106 777 0917',
  };

  static Map<String, dynamic> personalInfo = {
    'name': 'Mohamed Samir Ibrahim',
    'title': 'Flutter Developer',
    'location': 'Cairo, Egypt',
    'email': 'mohamed.samir.ibrahim98@gmail.com',
    'phone': '+20 106 777 0917',
    'yearsExperience': 3,
    'projectsCompleted': 25,
    'happyClients': 15,
  };
}
