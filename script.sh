sudo yum update
sudo yum install httpd
sudo tee /var/wwww/html/index.html > /dev/null <<'EOF'
<html>
<head>
    <title>Static Website</title>
</head>
<body>
<h2>Website Successfully Deployed!</h2>
</body>
</html>
EOF

sudo systemctl start httpd

sudo systemctl status httpd
