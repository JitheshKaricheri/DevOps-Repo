pipeline {
 agent any
 stages {
  stage('Build') { steps { sh 'mvn -B package' } }
  stage('Scan') { steps { sh 'trivy image --exit-code 1 $IMAGE' } }
  stage('Push') { steps { sh 'docker push $IMAGE' } }
  stage('Deploy') { steps { sh 'terraform apply -auto-approve -var image=$IMAGE' } }
 }
}
