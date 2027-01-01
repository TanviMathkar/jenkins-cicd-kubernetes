// Portfolio/demo pipeline — configure credentials in Jenkins, never hard-code secrets.
pipeline {
  agent any
  environment {
    REGISTRY = 'docker.io/your-registry'
    IMAGE = "${REGISTRY}/demo-app"
    TAG = "${env.BUILD_NUMBER}"
    NAMESPACE = 'default'
  }
  stages {
    stage('Checkout') {
      steps { checkout scm }
    }
    stage('Build image') {
      steps { sh 'docker build -t ${IMAGE}:${TAG} .' }
    }
    stage('Push image') {
      steps {
        withCredentials([usernamePassword(credentialsId: 'registry-credentials', usernameVariable: 'REG_USER', passwordVariable: 'REG_PASS')]) {
          sh 'echo "$REG_PASS" | docker login -u "$REG_USER" --password-stdin'
          sh 'docker push ${IMAGE}:${TAG}'
        }
      }
    }
    stage('Deploy to Kubernetes') {
      steps {
        withCredentials([file(credentialsId: 'kubeconfig', variable: 'KUBECONFIG')]) {
          sh 'kubectl apply -f k8s/deployment.yaml -n ${NAMESPACE}'
          sh 'kubectl set image deployment/demo-app demo-app=${IMAGE}:${TAG} -n ${NAMESPACE}'
        }
      }
    }
    stage('Verify rollout') {
      steps {
        withCredentials([file(credentialsId: 'kubeconfig', variable: 'KUBECONFIG')]) {
          sh 'kubectl rollout status deployment/demo-app -n ${NAMESPACE} --timeout=180s'
        }
      }
    }
  }
  post {
    failure {
      echo 'Pipeline failed. Rollback with: kubectl rollout undo deployment/demo-app'
    }
    always { sh 'docker logout || true' }
  }
}
