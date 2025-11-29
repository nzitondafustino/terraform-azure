
resource "tls_private_key" "private_key" {
  algorithm = "RSA"
}

resource "local_file" "private_key" {
  filename = "key/privatekey.pem"
  content  = tls_private_key.private_key.private_key_openssh

  provisioner "local-exec" {
    command = "chmod 600 key/privatekey.pem"
  }
}

# Create virtual machine
resource "azurerm_linux_virtual_machine" "my_terraform_vm" {
  name                  = var.vm_name
  location              = var.location
  resource_group_name   = var.resource_group_name
  network_interface_ids = [var.nic_id]
  size                  = var.vm_size

  os_disk {
    name                 = "${var.vm_name}-disk"
    caching              = "ReadWrite"
    storage_account_type = "Premium_LRS"
  }

  provisioner "remote-exec" {
    connection {
      type = "ssh"
      user = var.username
      host = self.public_ip_address
      private_key = tls_private_key.private_key.private_key_openssh
    }
    inline = [  
      "sudo apt-get update",
      "sudo apt-get install -y nginx",
      "sudo systemctl start nginx",
      "sudo systemctl enable nginx"
    ]
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }

  computer_name  = var.username
  admin_username = var.username

  admin_ssh_key {
    username   = var.username
    public_key = tls_private_key.private_key.public_key_openssh
  }
}