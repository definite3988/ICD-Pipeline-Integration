pipeline {
    agent any

    environment {
        DOCKER_IMAGE = "icd-test:latest"
    }

    stages {
        stage('Build Docker Image') {
            steps {
                script {
                    sh "docker build -t ${DOCKER_IMAGE} ."
                }
            }
        }

        stage('Run Tests') {
            steps {
                script {
                    sh "docker run --rm ${DOCKER_IMAGE}"
                }
            }
            post {
                always {
                    junit 'report.xml'       // Publish test results in Jenkins
                    slackSend(channel: '#ci-cd', message: 'Test run completed') // Requires Slack plugin
                }
            }
        }
    }
}
