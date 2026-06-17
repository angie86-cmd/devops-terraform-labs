resource "local_file" "test" {
  filename = "test.txt"
  content  = "Hallo Terraform"
}