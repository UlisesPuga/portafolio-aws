Write-Host "=== DESPLIEGUE AUTOMATICO DEL PORTAFOLIO ==="

# Usar rutas desde la ubicación del script
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ProjectRoot = Split-Path -Parent $ScriptDir
$TemplatePath = Join-Path $ProjectRoot "template.yaml"
$IndexPath = Join-Path $ProjectRoot "frontend\index.html"

Write-Host "1. Desplegando stack de CloudFormation..."
aws cloudformation deploy --template-file "$TemplatePath" --stack-name PortafolioStack --capabilities CAPABILITY_IAM

Write-Host "Stack desplegado correctamente"

Write-Host "2. Obteniendo informacion del stack..."
$BucketName = aws cloudformation describe-stacks --stack-name PortafolioStack --query "Stacks[0].Outputs[?OutputKey=='BucketName'].OutputValue" --output text
$WebsiteURL = aws cloudformation describe-stacks --stack-name PortafolioStack --query "Stacks[0].Outputs[?OutputKey=='WebsiteURL'].OutputValue" --output text

Write-Host "Bucket: $BucketName"
Write-Host "URL: $WebsiteURL"

Write-Host "3. Subiendo archivo index.html..."
aws s3 cp "$IndexPath" "s3://$BucketName/"

Write-Host "Archivo subido correctamente"
Write-Host "URL final: $WebsiteURL"