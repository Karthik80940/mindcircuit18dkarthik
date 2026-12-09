pipeline {
    agent any

    stages {
        stage('Git checkout') {
            steps {
                echo 'cloning code from git'
                git branch: 'main', url: 'https://github.com/Karthik80940/mindcircuit18dkarthik.git'
            }
        }
         stage('building artifact by maven') {
            steps {
                echo 'artifact is generating'
                sh 'mvn clean install'
            }
        }
         stage('deploying to artifact in tomcat') {
            steps {
                echo 'building tomcat'
                deploy adapters: [tomcat9(alternativeDeploymentContext: '', credentialsId: 'tomcat', path: '', url: 'http://16.16.179.13:8090/')], contextPath: 'karthik', war: '**/*.war'
            }
        }
    }
}
