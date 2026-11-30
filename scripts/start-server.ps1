param(
    [string]$Region = "us-east-1"
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$tf   = Join-Path $root "terraform"

Push-Location $tf
try {
    $id = (terraform output -raw instance_id).Trim()
    $ip = (terraform output -raw public_ip).Trim()
}
finally {
    Pop-Location
}

Write-Host "Encendiendo instancia $id ..."
aws ec2 start-instances --instance-ids $id --region $Region | Out-Null
aws ec2 wait instance-running --instance-ids $id --region $Region
Write-Host "Instancia encendida. El servicio de Minecraft arranca solo."
Write-Host ""
Write-Host "Servidor: ${ip}:25565"
Write-Host "Espera 2-5 minutos (mas la primera vez) a que el modpack termine de cargar."
Write-Host "Para ver el progreso: aws ssm start-session --target $id --region $Region"
