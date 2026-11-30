output "instance_id" {
  description = "ID de la instancia EC2 (usalo para start/stop)."
  value       = aws_instance.mc.id
}

output "public_ip" {
  description = "IP publica del servidor."
  value       = var.eip_enabled ? aws_eip.mc[0].public_ip : aws_instance.mc.public_ip
}

output "server_address" {
  description = "Direccion que tus amigos deben poner en Minecraft."
  value       = "${var.eip_enabled ? aws_eip.mc[0].public_ip : aws_instance.mc.public_ip}:25565"
}

output "ssm_command" {
  description = "Comando para abrir una terminal en el servidor sin SSH."
  value       = "aws ssm start-session --target ${aws_instance.mc.id} --region ${var.aws_region}"
}

output "backup_bucket" {
  description = "Bucket S3 donde se guardan los backups del mundo."
  value       = aws_s3_bucket.backups.bucket
}

output "cf_slug" {
  description = "Modpack de CurseForge instalado."
  value       = var.cf_slug
}

output "instance_type" {
  description = "Tipo de instancia desplegada."
  value       = aws_instance.mc.instance_type
}

output "data_volume_id" {
  description = "ID del volumen EBS que guarda el mundo."
  value       = aws_ebs_volume.data.id
}

output "ssh_command" {
  description = "Comando SSH (solo si enable_ssh = true y key_name esta definido)."
  value       = var.enable_ssh && var.key_name != "" ? "ssh -i <ruta-a-tu-llave.pem> ubuntu@${var.eip_enabled ? aws_eip.mc[0].public_ip : aws_instance.mc.public_ip}" : "SSH deshabilitado. Usa SSM Session Manager."
}

output "como_conectar" {
  description = "Resumen para jugar."
  value       = "Instala el modpack ${var.cf_slug} en CurseForge (misma version), abre Minecraft y conectate a ${var.eip_enabled ? aws_eip.mc[0].public_ip : aws_instance.mc.public_ip}:25565"
}
