param(
    [string]$Region = "us-east-1"
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$tf   = Join-Path $root "terraform"

Push-Location $tf
try {
    $id = (terraform output -raw instance_id).Trim()
}
finally {
    Pop-Location
}

Write-Host "Solicitando apagado ordenado de $id (backup + stop + shutdown) ..."

try {
    aws ssm send-command `
        --instance-ids $id `
        --region $Region `
        --document-name "AWS-RunShellScript" `
        --comment "Minecraft graceful stop" `
        --parameters "commands=/usr/local/bin/mc-backup.sh,systemctl stop minecraft.service,shutdown -h now" `
        --query "Command.CommandId" `
        --output text | Out-Null
}
catch {
    Write-Warning "SSM no respondio. Usando apagado directo de EC2."
    aws ec2 stop-instances --instance-ids $id --region $Region | Out-Null
}

Write-Host "Esperando a que la instancia se detenga (max ~5 min) ..."
aws ec2 wait instance-stopped --instance-ids $id --region $Region
Write-Host "Instancia detenida. El mundo quedo guardado (y con backup si SSM respondio)."
