
pipeline {
   agent none

    stages {
        stage('Git Checkout') {
             agent {
        label 'test agent'
    }
            steps {
                echo 'Cloning codeeeeee'
                git branch: 'main',
                url: 'https://github.com/Karthik80940/mindcircuit18dkarthik.git'
                stash name:'my_code',
                includes:'**/*',
                excludes:'.git/**'
            }
        }

        stage('Parallel Environment') {
            parallel {
                

                stage('Maven Test') {
                     agent {
                        label 'maven agent'
                    }
                    steps {
                         unstash 'my_code'
                        echo 'Running Maven tests'
                        sh 'mvn clean test'
                        
                    }
                }

                stage('Maven Package') {
                    agent {
                        label 'maven agent'
                    }
                    steps {
                         unstash 'my_code'
                        echo 'Creating WAR file'
                        sh 'mvn clean package'
                       
                    }
                }
            }
        }
        stage('tomcat'){
            agent {
                label 'test agent'
            }
            steps{
                unstash 'my_code'
                echo 'deploying war file'
                deploy adapters: [tomcat9(alternativeDeploymentContext: '', credentialsId: 'tomcat', path: '', url: 'http://52.62.196.131:8090/')], contextPath: 'monday', war: '**/*.war'
            }
        }
    }
}
