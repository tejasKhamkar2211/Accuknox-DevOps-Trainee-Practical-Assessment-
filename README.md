Title: Containerisation and Deployment of Wisecow Application on Kubernetes 

Project Repository: https://github.com/nyrahul/wisecow Wisecow App 
Objective: To containerize and deploy the Wisecow application, hosted in the above-mentioned GitHub repository, on a Kubernetes environment with secure TLS communication. 

1. Dockerization:
   Build container image of the Wisecow application.
   <img width="1354" height="745" alt="image" src="https://github.com/user-attachments/assets/295933fc-fac3-43d6-bda9-86590804d7db" />

2. Kubernetes Deployment:
    2.1) deployed the Wisecow application in a Kubernetes environment.
   <img width="1272" height="311" alt="image" src="https://github.com/user-attachments/assets/f478dea1-a3e6-425d-8088-39df9971ad04" />

   2.2) exposed  Kubernetes load balancer service for accessibility.
   <img width="1087" height="494" alt="image" src="https://github.com/user-attachments/assets/c663df5c-c135-4886-a3f6-ac3c2356bc41" />

3. Continuous Integration and Deployment (CI/CD):
   3.1) Automated the build and push of the Docker image to a container registry whenever changes are committed to the repository.
   <img width="1366" height="625" alt="image" src="https://github.com/user-attachments/assets/e767f8a2-61b2-4ca1-b387-39766b2e96a8" />
   3.2) Automatically deployed the updated application to the Kubernetes environment.
   <img width="1366" height="645" alt="image" src="https://github.com/user-attachments/assets/b5e57a60-3d71-4fa1-8263-aff092603dc0" />
4. TLS Implementation:
   4.1) Configured Route 53 Alias A records for hostreda.xyz to point to the AWS Network Load Balancer (NLB), and configured an ACM TLS certificate on the NLB using a TLS listener on port 443. The NLB terminates HTTPS traffic and forwards requests to the Kubernetes worker node through the target group using TCP NodePort 30732, where the Wisecow application is running.

   <img width="1075" height="461" alt="image" src="https://github.com/user-attachments/assets/5e5b0525-e2b0-4973-8ef7-3d591fb57103" />

   



6. 
 


