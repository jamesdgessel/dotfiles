# SSH Shortcuts

function ssh-aws {
    ssh aws-sky
}

function ssh-unvc {
    ssh unvc
}

function aws-restart {
    Write-Host "Restarting SkySpark on AWS..." -ForegroundColor Yellow
    ssh aws-sky "sudo systemctl restart skyspark4"
    Write-Host "Restart complete!" -ForegroundColor Green
}
