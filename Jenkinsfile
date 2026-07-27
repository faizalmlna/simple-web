pipeline {
    agent any

    stages {
        stage('Build Docker Image') {
            steps {
                echo 'Membuat Docker Image terbaru...'
                sh 'docker build -t simple-web-app:latest .'
            }
        }

        stage('Deploy Container') {
            steps {
                echo 'Menjalankan Container...'
                // Hentikan & hapus container lama jika ada, lalu jalankan container baru di port 8080
                sh '''
                    docker stop my-web-container || true
                    docker rm my-web-container || true
                    docker run -d --name my-web-container -p 8888:80 simple-web-app:latest
                '''
            }
        }
    }
}
