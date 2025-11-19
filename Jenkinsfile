pipeline{
    agent { label 'Jenkins-Worker-001'}
    tools{
        jdk 'JDK-17.0.5.8'
        maven 'Maven-3.9.11'
    }
    stages{
        stage('CleanUp Workspace'){
            steps{
                cleanWs()
            }
        }
        stage('SCM Checkout'){
            steps{
                git branch: 'main', credentialsId: 'Token-for-Jenkins-Master', url: 'https://github.com/noman-akram29/Jave-Application-CICD-using-Jenkins-Docker-EKS-ArgoCD.git'
            }
        }
        stage('Build Application'){
            steps{
                sh "mvn clean package"
            }
        }
        stage('Test Application'){
            steps{
                sh "mvn test"
            }
        }
    }
}
