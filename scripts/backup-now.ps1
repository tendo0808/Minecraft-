param(
    [string]$Region = "us-east-1"
)

$ErrorActionPreference = "Stop"

$root = Split-Path -Parent $PSScriptRoot
$tf   = Join-Path $root "terraform"

Push-Location $tf
try {
    $id     = (terraform output -raw instance_id).Trim()
    $bucket = (terraform output -raw backup_bucket).Trim()
}
finally {
    Pop-Location
}

Write-Host "Ejecutando backup manual del mundo ..."

$cmdId = (aws ssm send-command `
    --instance-ids $id `
    --region $Region `
    --document-name "AWS-RunShellScript" `
    --comment "Minecraft manual backup" `
    --parameters "commands=/usr/local/bin/mc-backup.sh" `
    --query "Command.CommandId" `
    --output text).Trim()

aws ssm wait command-executed --command-id $cmdId --instance-id $id --region $Region
Write-Host "Backup terminado. Ultimos backups en S3:"
aws s3 ls "s3://$bucket/worlds/" --region $Region
