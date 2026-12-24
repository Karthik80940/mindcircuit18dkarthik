pipeline {
    agent any
     environment {
        GIT_URL = 'https://github.com/Karthik80940/mindcircuit18dkarthik.git'
        GIT_BRANCH = 'main'
        MAVEN_CMD = 'mvn clean deploy'
    
    }

    stages {
        stage('clean workspace'){
            steps{
                 cleanWs()
            }
        }
        stage('cloning git') {
            steps {
                echo 'cloning git'
                git branch: "${GIT_BRANCH}", url: "${GIT_URL}"
            }
        }
        stage('maven') {
            steps {
                echo "build number:${env.BUILD_NUMBER}"
                echo 'creating war file'
                sh "${MAVEN_CMD}"
            }
        }
        stage('tomcat') {
            steps {
                echo 'deploying war file'
                deploy adapters: [tomcat9(alternativeDeploymentContext: '', credentialsId: 'tomcat', path: '', url: 'http://44.195.83.157:8090/')], contextPath: 'wednesday', war: '**/*.war'
            }
        }
    }
}
