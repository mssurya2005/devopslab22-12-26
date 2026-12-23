pipeline {
    agent {
        label 'agent-shared-1'
    }
    environment {
        DOCKER_IMAGE = "${params.DOCKER_IMAGE}"
        IMAGE_TAG = "${params.IMAGE_TAG}"
    }

    stages {
        stage('Docker Build') {
            steps {
                sh '''
                    docker build \
                      --tag "${DOCKER_IMAGE}:${IMAGE_TAG}" \
                      --tag "${DOCKER_IMAGE}:build-${BUILD_NUMBER}" \
                      .
                '''
            }
        }
 
        stage('Docker Push') {
            when {
                expression { return params.PUSH_IMAGE }
            }
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'user1-docker-hub-token',
                    usernameVariable: 'DOCKER_USERNAME',
                    passwordVariable: 'DOCKER_PASSWORD'
                )]) {
                    sh '''
                        echo "$DOCKER_PASSWORD" | docker login docker.io -u "$DOCKER_USERNAME" --password-stdin
                        docker push "${DOCKER_IMAGE}:${IMAGE_TAG}"
                        docker push "${DOCKER_IMAGE}:build-${BUILD_NUMBER}"
                    '''
                }
            }
        }

    stages {

        stage('Dockerfile') {
            steps {
                sh '''
              kubectl get pod
                '''
            }
        }

    } // end stages
} // end pipeline


// pipeline {
//     agent any
//     // {
//     //     label 'agent-shared-5'
//     // }
//     // tools{
//     //     jdk 'jdk27'
//     // }
//     environment {
//         APP_NAME = 'sre-lab'
//         greetings = 'Building.. ${env.JOB_NAME}'
//         AWS_ACCESS_KEY_ID = credentials('user10-access-key')
//         AWS_SECRET_ACCESS_KEY = credentials('user10-key')
//     }
//     parameters{
//         string (name:'TARGET',defaultValue:'dev',description:'Environment Value')
//         choice (name:'LEVEL',choices : ['quick','full',],description : 'How much to run')
//         booleanParam (name : 'Fail_on_purpose',defaultValue:false,description:'Fail the  build')
//     }
    
//     stages {
//         stage('Build Docker Image') {
//             steps {
//                 script {
//                     sh """
//                         echo "Building Docker image..."
//                         docker build -t ${APP_NAME}:${env.BUILD_NUMBER} .
//                         docker images | grep ${APP_NAME}
//                     """
//                 }
//             }
//         }
//         stage('terraform'){
//             steps{
//                 sh '''
//                 aws sts get-caller-identity
//                 terraform init
//                 terraform plan
//                 '''
//             }
//         }
//         stage('terraform apply'){
//             steps{
//                 sh '''
//                 terraform validate
//                 terraform apply -auto-approve
//                 '''
//             }
//         }
//         stage('Always run'){
//             steps{
//                 echo "Target is ${params.TARGET}, level is ${params.LEVEL}"
//             }
//         }
//         stage('when full') {
//             when { expression { params.LEVEL == 'full'}}
//                 steps {
//                     echo "Running the full set"
//                 }
            
//         }
//         stage('Host') {
//             steps {
//                 script {
//                     sh 'hostname'
//                 }
//             }
        
//         }
        
//         stage("versions") {
//             steps {
//                 script {
//                     sh '''
//                         git --version
//                         docker --version
//                         terraform --version
//                         python3 --version
//                         java --version
//                     '''
                    
//                 }
//             }
//         }
//         stage("environment") {
//             steps {
//                 script {
//                     echo "${greetings}, build number ${env.BUILD_NUMBER}"
//                 }
//             }
//         }
//     }
// }
