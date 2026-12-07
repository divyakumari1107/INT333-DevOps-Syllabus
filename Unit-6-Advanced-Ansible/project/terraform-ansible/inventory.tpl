[tf_webservers]
web01 ansible_host=${public_ip} ansible_user=${ssh_user} ansible_ssh_private_key_file=${private_key_path} ansible_ssh_common_args='-o StrictHostKeyChecking=no'
