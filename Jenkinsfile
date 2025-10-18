pipeline {
    agent any

    stages {
        stage('Build') {
            steps {
                echo 'Building...'
                // Add your build commands here
                sh '''
                    echo "Performing build steps..."
                    # Example: mvn clean compile, npm install, etc.
                '''
            }
        }
        
        stage('Test') {
            steps {
                echo 'Testing...'
                // Add your test commands here
                sh '''
                    echo "Running tests..."
                    # Example: mvn test, npm test, etc.
                '''
            }
            post {
                always {
                    // Archive test results, if any
                    echo 'Tests completed'
                }
            }
        }
    }
    
    post {
        always {
            echo 'Pipeline completed'
        }
        success {
            echo 'Pipeline succeeded'
        }
        failure {
            echo 'Pipeline failed'
        }
    }
}