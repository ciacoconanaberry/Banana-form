# Responsibility Matrix (RACI)

| Activity | Surveyor App | API Gateway | Google Forms |
| :--- | :---: | :---: | :---: |
| **User Authentication** | Accountable | Responsible | - |
| **Schema Validation** | Responsible | Accountable | - |
| **QR Code Decoding** | Accountable | - | - |
| **Offline Queuing** | Accountable | - | - |
| **Data Transformation** | Informed | Accountable | - |
| **Final Data Storage** | - | - | Accountable |
| **Session Management** | Accountable | Responsible | - |
| **Connectivity Monitoring** | Accountable | - | - |

- **Accountable**: The component that ensures the task is completed.
- **Responsible**: The component that performs the work.
- **Informed**: The component kept up-to-date on progress.
