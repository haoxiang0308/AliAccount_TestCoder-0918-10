pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building...'
                // Add your build commands here
                sh 'echo "Performing build operations..."'
            }
        }
        stage('Test') {
            steps {
                echo 'Testing...'
                // Add your test commands here
                sh 'echo "Running tests..."'
            }
        }
    }

    post {
        always {
            echo 'Pipeline completed.'
        }
    }
}