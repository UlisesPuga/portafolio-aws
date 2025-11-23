Write-Host "=== ELIMINANDO STACK DEL PORTAFOLIO ==="

try {
    $BucketName = aws cloudformation describe-stacks --stack-name PortafolioStack --query "Stacks[0].Outputs[?OutputKey=='BucketName'].OutputValue" --output text
    if ($BucketName) {
        Write-Host "Vaciando bucket: $BucketName"
        aws s3 rm "s3://$BucketName/" --recursive
    }
} catch {
    Write-Host "No se pudo obtener el nombre del bucket (puede ignorarse)"
}

Write-Host "Eliminando stack de CloudFormation..."
aws cloudformation delete-stack --stack-name PortafolioStack

if ($LASTEXITCODE -eq 0) {
    Write-Host "Stack en proceso de eliminacion..."
    Write-Host "Puedes ver el progreso en la consola de AWS"
} else {
    Write-Host "Error eliminando stack"
}