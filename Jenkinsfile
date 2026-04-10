pipeline {
    agent any

    environment {
        AWS_REGION = 'eu-central-1'
        ECR_REGISTRY = '587601535880.dkr.ecr.eu-central-1.amazonaws.com'
        ECR_REPO = 'ecommerce-app'
        IMAGE_TAG = "${BUILD_NUMBER}"
    }

    stages {

        stage('Checkout') {
            steps {
                echo "Kod GitHub'dan çekiliyor..."
                checkout scm
            }
        }

        stage('Test') {
            steps {
                echo "Testler çalıştırılıyor..."
                sh """
                    docker run --rm \
                        -v \$(pwd)/src:/app \
                        -w /app \
                        node:18-alpine \
                        sh -c "npm install && npm test"
                """
            }
        }

        stage('Build Docker Image') {
            steps {
                echo "Docker image build ediliyor: ${ECR_REGISTRY}/${ECR_REPO}:${IMAGE_TAG}"
                sh """
                    docker build -t ${ECR_REGISTRY}/${ECR_REPO}:${IMAGE_TAG} .
                    docker tag ${ECR_REGISTRY}/${ECR_REPO}:${IMAGE_TAG} \
                               ${ECR_REGISTRY}/${ECR_REPO}:latest
                """
            }
        }

        stage('Push to ECR') {
            steps {
                echo "Image ECR'a push ediliyor..."
                sh """
                    aws ecr get-login-password --region ${AWS_REGION} | \
                    docker login --username AWS \
                                 --password-stdin ${ECR_REGISTRY}

                    docker push ${ECR_REGISTRY}/${ECR_REPO}:${IMAGE_TAG}
                    docker push ${ECR_REGISTRY}/${ECR_REPO}:latest
                """
            }
        }

    }

    post {
        success {
            echo "Pipeline başarıyla tamamlandı. Image: ${ECR_REGISTRY}/${ECR_REPO}:${IMAGE_TAG}"
        }
        failure {
            echo "Pipeline başarısız oldu. Logları kontrol et."
        }
    }
}