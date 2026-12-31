resource "aws_instance" "web" {
  ami                         = "ami-062900c135ab91582"
  instance_type               = "t3.micro"
  subnet_id                   = aws_subnet.public.id
  vpc_security_group_ids      = [aws_security_group.web.id]
  associate_public_ip_address = true

  user_data = <<-EOF
              #!/bin/bash
              dnf update -y
              dnf install -y httpd
              systemctl enable httpd
              systemctl start httpd

              cat > /var/www/html/index.html <<'HTML'
              <!DOCTYPE html>
              <html lang="en">
              <head>
                  <meta charset="UTF-8">
                  <meta name="viewport" content="width=device-width, initial-scale=1.0">
                  <title>Cloud Infrastructure with Terraform</title>
                  <style>
                      * { margin: 0; padding: 0; box-sizing: border-box; }
                      body {
                          font-family: Arial, Helvetica, sans-serif;
                          background: #0b1120;
                          color: #e5e7eb;
                          line-height: 1.6;
                      }
                      .container {
                          max-width: 1100px;
                          margin: auto;
                          padding: 30px 20px;
                      }
                      header {
                          display: flex;
                          justify-content: space-between;
                          align-items: center;
                          padding: 15px 0 25px;
                          border-bottom: 1px solid #243047;
                      }
                      .brand { font-size: 20px; font-weight: bold; color: #fff; }
                      .brand span { color: #60a5fa; }
                      .badge {
                          background: #12352d;
                          color: #4ade80;
                          border: 1px solid #28644c;
                          padding: 7px 13px;
                          border-radius: 20px;
                          font-size: 13px;
                      }
                      .hero { padding: 70px 0 45px; }
                      .tag {
                          color: #60a5fa;
                          text-transform: uppercase;
                          letter-spacing: 2px;
                          font-size: 13px;
                          font-weight: bold;
                      }
                      h1 {
                          font-size: clamp(32px, 5vw, 52px);
                          line-height: 1.2;
                          margin: 18px 0;
                          color: #fff;
                      }
                      h1 span { color: #60a5fa; }
                      .hero p {
                          color: #9ca3af;
                          max-width: 650px;
                          font-size: 17px;
                      }
                      .section-title {
                          font-size: 23px;
                          color: #fff;
                          margin: 35px 0 20px;
                      }
                      .grid {
                          display: grid;
                          grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
                          gap: 18px;
                      }
                      .card {
                          background: #111b2e;
                          border: 1px solid #243047;
                          padding: 24px;
                          border-radius: 14px;
                          transition: transform .2s;
                      }
                      .card:hover { transform: translateY(-4px); }
                      .icon { font-size: 28px; margin-bottom: 12px; }
                      .card h3 { color: #fff; margin-bottom: 8px; }
                      .card p { color: #9ca3af; font-size: 14px; }
                      .architecture {
                          background: #111b2e;
                          border: 1px solid #243047;
                          border-radius: 14px;
                          padding: 25px;
                          text-align: center;
                          margin-top: 20px;
                      }
                      .flow {
                          display: flex;
                          flex-wrap: wrap;
                          align-items: center;
                          justify-content: center;
                          gap: 12px;
                          margin-top: 20px;
                      }
                      .node {
                          background: #172640;
                          border: 1px solid #3b5a84;
                          border-radius: 10px;
                          padding: 14px 18px;
                          color: #dbeafe;
                          font-weight: bold;
                      }
                      .arrow { color: #60a5fa; font-size: 22px; }
                      .tech {
                          display: flex;
                          flex-wrap: wrap;
                          gap: 10px;
                          margin-top: 20px;
                      }
                      .tech span {
                          background: #172640;
                          color: #bfdbfe;
                          border: 1px solid #29476c;
                          padding: 8px 14px;
                          border-radius: 8px;
                          font-size: 14px;
                      }
                      footer {
                          margin-top: 50px;
                          padding: 25px 0;
                          border-top: 1px solid #243047;
                          text-align: center;
                          color: #6b7280;
                          font-size: 13px;
                      }
                      @media(max-width:600px) {
                          header { gap: 12px; flex-wrap: wrap; }
                          .hero { padding: 45px 0 30px; }
                          .arrow { transform: rotate(90deg); }
                      }
                  </style>
              </head>
              <body>
                  <div class="container">
                      <header>
                          <div class="brand">☁ Cloud<span>Terraform</span></div>
                          <div class="badge">● Deployment Successful</div>
                      </header>

                      <section class="hero">
                          <div class="tag">Infrastructure as Code</div>
                          <h1>Cloud Infrastructure<br>with <span>Terraform</span></h1>
                          <p>Automated cloud infrastructure deployment on Amazon Web Services using Terraform. Building, configuring and managing cloud resources through code.</p>
                      </section>

                      <h2 class="section-title">Infrastructure Overview</h2>
                      <div class="grid">
                          <div class="card">
                              <div class="icon">🌐</div>
                              <h3>Amazon VPC</h3>
                              <p>A dedicated virtual network providing an isolated cloud environment.</p>
                          </div>
                          <div class="card">
                              <div class="icon">📡</div>
                              <h3>Public Subnet</h3>
                              <p>A subnet configured for internet connectivity through routing.</p>
                          </div>
                          <div class="card">
                              <div class="icon">🖥️</div>
                              <h3>Amazon EC2</h3>
                              <p>A Linux virtual server hosting this webpage using Apache.</p>
                          </div>
                          <div class="card">
                              <div class="icon">🗄️</div>
                              <h3>Amazon S3</h3>
                              <p>Secure cloud storage with public access blocked and encryption enabled.</p>
                          </div>
                          <div class="card">
                              <div class="icon">📊</div>
                              <h3>CloudWatch</h3>
                              <p>Monitoring configured with an alarm for high EC2 CPU utilization.</p>
                          </div>
                          <div class="card">
                              <div class="icon">🔐</div>
                              <h3>Security Group</h3>
                              <p>Network traffic control with inbound HTTP access on port 80.</p>
                          </div>
                      </div>

                      <h2 class="section-title">Architecture Flow</h2>
                      <div class="architecture">
                          <p style="color:#9ca3af">How the deployed infrastructure works</p>
                          <div class="flow">
                              <div class="node">👤 Browser</div>
                              <div class="arrow">→</div>
                              <div class="node">🌐 Internet</div>
                              <div class="arrow">→</div>
                              <div class="node">☁ AWS VPC</div>
                              <div class="arrow">→</div>
                              <div class="node">🖥️ EC2 + Apache</div>
                          </div>
                      </div>

                      <h2 class="section-title">Technologies Used</h2>
                      <div class="tech">
                          <span>Terraform</span>
                          <span>AWS</span>
                          <span>Amazon EC2</span>
                          <span>Amazon VPC</span>
                          <span>Amazon S3</span>
                          <span>CloudWatch</span>
                          <span>Linux</span>
                          <span>Apache HTTP Server</span>
                          <span>Infrastructure as Code</span>
                      </div>

                      <footer>
                          Cloud Infrastructure with Terraform<br>
                          Automated Infrastructure Deployment on AWS
                      </footer>
                  </div>
              </body>
              </html>
              HTML
              EOF

  tags = {
    Name = "${var.project_name}-ec2"
  }
    lifecycle {
    ignore_changes = [user_data]
  }
}