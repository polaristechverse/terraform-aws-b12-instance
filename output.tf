output "privarteinstance" {
  value = aws_instance.PrivateInstance.*.id
}

output "Publicinstance" {
  value = aws_instance.PublicInstance.*.id
}
