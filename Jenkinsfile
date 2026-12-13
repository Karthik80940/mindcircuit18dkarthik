pipeline {
    agent any

    stages {
        stage('cloning git') {
            steps {
                echo 'cloning git'
                git branch: 'main', url: 'https://github.com/Karthik80940/mindcircuit18dkarthik.git'
            }
        }
        stage('maven') {
            steps {
                echo 'creating war file'
                sh 'mvn clean install'
            }
        }
        stage('tomcat') {
            steps {
                echo 'deploying war file'
                deploy adapters: [tomcat9(alternativeDeploymentContext: '', credentialsId: 'tomcat', path: '', url: 'http://13.50.105.143:8090/')], contextPath: 'sunday-funday', war: '**/*.war'
            }
        }
    }
}
