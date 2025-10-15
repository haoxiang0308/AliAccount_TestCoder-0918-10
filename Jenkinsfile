pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building...'
                // Add your build commands here
                sh 'echo "Build completed successfully"'
            }
        }
        stage('Test') {
            steps {
                echo 'Testing...'
                // Add your test commands here
                sh 'echo "Running tests..."'
                sh 'echo "Tests completed successfully"'
            }
        }
    }

    post {
        always {
            echo 'Pipeline completed'
        }
    }
}