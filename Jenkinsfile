pipeline{
    agent { label 'Jenkins-Worker-001'}
    tools{
        jdk 'JDK-17.0.5.8'
        maven 'Maven-3.9.11'
    }
    environment{
        APP_NAME = "registration-application-pipeline"
        RELEASE = "1.0.0"
        DOCKER_USER = "nomanakram29"
        DOCKER_PASS = "DockerCreds"
        IMAGE_NAME = "${DOCKER_USER}" + "/" + "${APP_NAME}"
        IMAGE_TAG = "${RELEASE}-${BUILD_NUMBER}"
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
        stage('Build & Push Docker Image'){
            steps{
                script{
                    docker.withRegistry('',DOCKER_PASS) {
                        docker_image = docker.build "${IMAGE_NAME}"
                    }
                    docker.withRegistry('',DOCKER_PASS) {
                        docker_image.push("${IMAGE_TAG}")
                        docker_image.push('latest')
                    }                    
                }
            }
        }
        stage("Trivy Image Scan") {
           steps {
               script {
	            sh ('docker run -v /var/run/docker.sock:/var/run/docker.sock aquasec/trivy image nomanakram29/registration-application-pipeline:latest --no-progress --scanners vuln  --exit-code 0 --severity HIGH,CRITICAL --format table')
               }
           }
       }

       stage ('Cleanup Artifacts') {
           steps {
               script {
                    sh "docker rmi ${IMAGE_NAME}:${IMAGE_TAG}"
                    sh "docker rmi ${IMAGE_NAME}:latest"
               }
          }
       }

    }
}
