pipeline {
    agent any

    environment {
        REPO_URL = 'git@github.com:arjunm052/aws-infra.git'
        PATH = "/usr/bin:/bin:/usr/sbin:/sbin:/opt/homebrew/bin"
        TF_PLUGIN_CACHE_DIR = "$HOME/.terraform.d/plugin-cache"
    }

    parameters {
        choice(name: 'ENVIRONMENT', choices: ['development', 'prod'], description: 'Choose the environment')
        choice(name: 'ACTION', choices: ['apply', 'destroy'], description: 'Choose whether to apply or destroy the infrastructure')
        choice(name: 'RESOURCE_TYPE', choices: ['all', 'vpc', 'eks'], description: 'Choose the resource type to manage')
    }

    stages {
        stage('Checkout') {
            steps {
                git branch: 'main', 
                    credentialsId: "github-ssh", 
                    url: "${REPO_URL}"
            }
        }

        stage('Resource Summary') {
            steps {
                script {
                    // Define all resource folders (excluding VPC, which is in the root)
                    def RESOURCE_FOLDERS = ['eks']  // Add more folders as needed
                    def selectedResources = params.RESOURCE_TYPE == 'all' ? RESOURCE_FOLDERS : (params.RESOURCE_TYPE == 'vpc' ? [] : [params.RESOURCE_TYPE])

                    // Determine the order of resources based on ACTION and RESOURCE_TYPE
                    def resourceSummary = []
                    if (params.ACTION == 'apply') {
                        // For apply: VPC is always first if selected or if EKS is selected
                        if (params.RESOURCE_TYPE == 'all' || params.RESOURCE_TYPE == 'vpc' || params.RESOURCE_TYPE == 'eks') {
                            resourceSummary.add("VPC")
                        }
                        resourceSummary.addAll(selectedResources.collect { it.toUpperCase() })  // Ensure EKS is in all caps
                    } else if (params.ACTION == 'destroy') {
                        // For destroy: Selected resources first, then VPC
                        resourceSummary.addAll(selectedResources.collect { it.toUpperCase() })  // Ensure EKS is in all caps
                        if (params.RESOURCE_TYPE == 'all' || params.RESOURCE_TYPE == 'vpc') {
                            resourceSummary.add("VPC")
                        }
                    }

                    echo "Resources to be ${params.ACTION == 'apply' ? 'created' : 'destroyed'} in the following order: ${resourceSummary.join(' -> ')}"
                }
            }
        }

        stage('Approval') {
            steps {
                script {
                    input message: "Do you want to proceed with Terraform ${params.ACTION} for ${params.RESOURCE_TYPE}?", ok: "Proceed"
                }
            }
        }

        stage('Terraform VPC') {
            when {
                expression { params.ACTION == 'apply' }
            }
            steps {
                script {
                    dir("$WORKSPACE") {
                        sh 'terraform init'
                        sh 'terraform validate'
                        sh "terraform plan --var-file=environments/$ENVIRONMENT/terraform.tfvars -out=tfplan-vpc"
                        sh "terraform show tfplan-vpc"  // Print plan output to console

                        if (params.ACTION == 'apply') {
                            sh "terraform apply --var-file=environments/$ENVIRONMENT/terraform.tfvars -auto-approve tfplan-vpc"
                        }
                    }
                }
            }
        }

        stage('Terraform Resources') {
            steps {
                script {
                    def RESOURCE_FOLDERS = ['eks']  // Add more folders as needed
                    def selectedResources = params.RESOURCE_TYPE == 'all' ? RESOURCE_FOLDERS : (params.RESOURCE_TYPE == 'vpc' ? [] : [params.RESOURCE_TYPE])
                    def envFile = "$WORKSPACE/environments/$ENVIRONMENT/terraform.tfvars"

                    selectedResources.each { resource ->
                        dir("$WORKSPACE/${resource}") {
                            sh 'terraform init'
                            sh 'terraform validate'
                            sh "terraform plan --var-file=${envFile} -out=tfplan-${resource}"
                            sh "terraform show tfplan-${resource}"  // Print plan output to console

                            if (params.ACTION == 'apply') {
                                sh "terraform apply --var-file=${envFile} -auto-approve tfplan-${resource}"
                            } else if (params.ACTION == 'destroy') {
                                sh "terraform destroy --var-file=${envFile} -auto-approve"
                            }
                        }
                    }
                }
            }
        }

        stage('Terraform Destroy VPC (if needed)') {
            when {
                expression { params.ACTION == 'destroy' && (params.RESOURCE_TYPE == 'all' || params.RESOURCE_TYPE == 'vpc') }
            }
            steps {
                script {
                    dir("$WORKSPACE") {
                        sh "terraform init"
                        sh "terraform destroy --var-file=environments/$ENVIRONMENT/terraform.tfvars -auto-approve"
                    }
                }
            }
        }
    }

    post {
        success {
            echo 'Pipeline succeeded. Cleaning workspace...'
            cleanWs()
        }
        failure {
            echo 'Pipeline failed. Cleaning workspace...'
            cleanWs()
        }
        aborted {
            echo 'Pipeline Aborted. Cleaning workspace...'
            cleanWs()
        }
    }
}