pipeline {
    agent any

    parameters {
        choice(name: 'action', choices: ['apply', 'destroy'], description: 'Terraform action to run')
    }

    environment {
        TF = 'C:\\terraform\\terraform.exe'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }
        stage('Terraform Format') {
            steps {
                bat '"%TF%" fmt -check -recursive'
            }
        }
        stage('Terraform Init') {
            steps {
                bat '"%TF%" init -input=false'
            }
        }
        stage('Terraform Validate') {
            steps {
                bat '"%TF%" validate'
            }
        }
        stage('Terraform Plan') {
            steps {
                script {
                    if (params.action == 'destroy') {
                        bat '"%TF%" plan -destroy -input=false -out=tfplan'
                    } else {
                        bat '"%TF%" plan -input=false -out=tfplan'
                    }
                }
            }
        }
        stage('Approval') {
            steps {
                input message: "Review the plan. Approve Terraform ${params.action}?", ok: 'Proceed'
            }
        }
        stage('Terraform Apply') {
            steps {
                bat '"%TF%" apply -input=false tfplan'
            }
        }
    }

    post {
        success {
            echo 'Terraform workflow completed successfully.'
        }
    }
}
