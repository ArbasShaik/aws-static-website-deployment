# Static Website Deployment Using HTTPD on AWS EC2

This project demonstrates how to deploy a simple static website on an AWS EC2 instance using Apache HTTP Server (HTTPD).

## Prerequisites

- AWS Account
- EC2 Instance (Amazon Linux)
- SSH Client (Linux/macOS or Windows with WSL/Git Bash)

---

## Step 1: Launch an EC2 Instance

1. Open the AWS Management Console.
2. Navigate to **EC2** and click **Launch Instance**.
3. Configure the instance:
   - **Name:** `httpd-static-website`
   - **AMI:** Amazon Linux
   - **Instance Type:** `t2.micro` or `t3.micro` (Free Tier eligible)
4. Create a new **Key Pair**:
   - Select **PEM** format for Linux/macOS.
   - Download and save the key file securely.
5. Launch the instance.

### Security Group Configuration

Before connecting through SSH, ensure the security group allows:

| Type | Port | Source |
|---------|------|------------|
| SSH | 22 | Your IP address (Recommended) or `0.0.0.0/0` |

> **Note:** Restricting SSH access to your IP is more secure than allowing access from anywhere.

---

## Step 2: Connect to the EC2 Instance

### Change Key Permissions

Only the owner should have read and write permissions for the private key.

```bash
chmod 600 your-key.pem
```

### Connect Using SSH

```bash
ssh -i your-key.pem ec2-user@<EC2-Public-IP>
```

Replace:

- `your-key.pem` with your downloaded key file.
- `<EC2-Public-IP>` with your EC2 instance's public IP address.

---

## Step 3: Create a Deployment Script

Create a shell script:

```bash
nano script.sh
```

Add the content in script.sh


Save the file.

---

## Make the Script Executable

```bash
chmod +x script.sh
```

Run the script:

```bash
./script.sh
```

---

## Step 4: Allow HTTP Traffic

To access the website from a browser, update the EC2 Security Group.

Add an inbound rule:

| Type | Port | Source |
|---------|------|------------|
| HTTP | 80 | Your IP address or `0.0.0.0/0` |

> **Note:** Using `0.0.0.0/0` makes the website publicly accessible.

---

## Step 5: Access the Website

Open a browser and visit:

```
http://<EC2-Public-IP>
```

You should see:

```
Website Successfully Deployed!
```

---

## Project Structure

```
.
├── README.md
└── script.sh
```

---

## Technologies Used

- AWS EC2
- Amazon Linux
- Apache HTTP Server (HTTPD)
- Bash Scripting
- SSH

---

## Outcome
<img width="1007" height="385" alt="Screenshot 2026-06-22 121208" src="https://github.com/user-attachments/assets/fde6b778-db3c-4fb8-bfd0-a59d3beaba1e" />



- Launched an EC2 instance.
- Connected securely using SSH.
- Installed and configured Apache HTTP Server.
- Created and deployed a simple static HTML page.
- Configured Security Groups to allow web traffic.
- Successfully accessed the website using the EC2 public IP.
