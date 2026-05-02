---
name: cardlink-project
description: CardLink Flutter + Spring Boot business card manager app
type: project
---

## Project Structure
- **Flutter app**: `/home/artem/personal_proj/cardlink` — Flutter 3.29.0, Riverpod, GoRouter, Dio, ML Kit OCR
- **Spring Boot backend**: `/home/artem/personal_proj/backend` — Spring Boot 3.3.0, JWT auth, JPA/MySQL, Java 17
- **Monorepo**: single git repo at `/home/artem/personal_proj/` (origin: github.com/Vishvas-Artem/cardlink-mobile-app)

## Backend
- Runs on port 5000, binds to `0.0.0.0` (reachable from phone at 10.102.236.178)
- Start: `JAVA_HOME=/home/artem/.jdks/azul-17.0.19 /usr/bin/mvn -f /home/artem/personal_proj/backend/pom.xml org.springframework.boot:spring-boot-maven-plugin:3.3.0:run`
- MySQL: `root/root123` on localhost:3306/cardlink
- Key fix: `open-in-view: true` in application.yml to avoid Hibernate lazy loading errors
- Test suite: `./test-api.sh` (runs from /home/artem/personal_proj/backend/)

## Flutter App
- API base URL: `http://10.102.236.178:5000/api` (in `lib/core/constants/api_constants.dart`)
- Auth: StateNotifier-based AuthNotifier with `isInitialized` flag (NOT AsyncNotifier)
- Auth flow: SplashScreen → `_checkAuth()` → listener redirects to login/home
- OCR: Local ML Kit via `lib/data/services/ocr_service.dart`
- Debug logging: `debugPrint` tags `[Auth]`, `[Api]`, `[Cards]`, `[Events]` throughout providers/services
- Error handling: SnackBars with retry on cards, events, card_detail screens

## Common Build Issues
- Android Gradle needs `org.gradle.java.home=/home/artem/.jdks/azul-17.0.19` in `android/gradle.properties`
- Azul JDK 17 at `/home/artem/.jdks/azul-17.0.19` has all tools (java, javac, jlink)
- APK output: `build/app/outputs/flutter-apk/app-debug.apk`
