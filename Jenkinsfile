pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                git branch: 'abhishek', url: 'https://github.com/abhitripathi25/springboot-demo.git'
            }
        }
        stage('Build Jar') {
            steps {
                sh './mvnw clean package'
            }
        }
        stage('Docker Build & Run') {
            steps {
                sh 'docker build -t springboot-app .'
                sh 'docker stop springboot-app || true'
                sh 'docker rm springboot-app || true'
                sh 'docker run -d -p 8282:8282 --name springboot-app springboot-app'
            }
        }
    }
}

