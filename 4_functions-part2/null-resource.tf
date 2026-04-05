resource "null_resource" "post-config" {
  provisioner "file" {
    source      = "userdata.sh"
    destination = "/tmp/userdata.sh"
    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("testkey.pem")
      host        = element(aws_instance.public-server.*.public_ip, 0)
    }
  }
  provisioner "remote-exec" {
    inline = [
      "sudo -u ubuntu sudo chmod +x /tmp/userdata.sh",
      "sudo -u ubuntu sudo /tmp/userdata.sh",
      "sudo -u ubuntu sudo apt update -y",
      "sudo -u ubuntu sudo apt install unzip jq -y",
    ]
    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("testkey.pem")
      host        = element(aws_instance.public-server.*.public_ip, 0)
    }
  }
  provisioner "local-exec" {
    command = <<EOT
      echo "--- Source Machine Details ---"
      echo "User: $USER"
      echo "Hostname: $HOSTNAME"
      echo "Current Directory: $(pwd)"
      echo "Workspace: $container_workspace_folder"
      echo "-----------------------------"
EOT
  }
}