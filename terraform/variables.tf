variable "ubuntu_image_path" {
  description = "URL to Ubuntu 24.04 Cloud Image"
  type        = string
  default     = "https://cloud-images.ubuntu.com/releases/24.04/release/ubuntu-24.04-server-cloudimg-amd64.img"
}

variable "default_user_password_hash" {
  description = "SHA-512 password hash for lab users teacher and operator. Plain password is 12345678."
  type        = string
  default     = "$6$somesalt$N4Ku94ZLgwVR3Lu9v5ErfLG8p2AeymgssfpMzpZ4hTP/AkslaIHx.pKxm1.6fVmckpNZr.JZZOfRamDSqlHvK0"
}
