# Função PowerShell para obter informações do sistema e salvar em um arquivo com nome aleatório
function Get-SystemInfo {
    # Obtém informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-CimInstance Win32_OperatingSystem).Caption
        OSVersion = (Get-CimInstance Win32_OperatingSystem).Version
        Architecture = (Get-CimInstance Win32_OperatingSystem).OSArchitecture
        TotalPhysicalMemory = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory
        Processor = (Get-CimInstance Win32_Processor).Name -join ', '
        TotalVisibleMemorySize = (Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize
        LastBootUpTime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
        LocalDateTime = (Get-CimInstance Win32_OperatingSystem).LocalDateTime
    }
    
    # Gera um nome de arquivo aleatório
    $randomFileName = "SystemInfo_$(Get-Random -Maximum 99999999)_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
    
    # Caminho completo do arquivo
    $filePath = Join-Path $PSScriptRoot $randomFileName
    
    # Converte as informações para string e salva no arquivo
    $content = "System Information Report`n"
    $content += "Generated on: $(Get-Date)`n"
    $content += "=" * 50 + "`n"
    
    foreach ($key in $systemInfo.Keys) {
        $content += "$key`: $($systemInfo[$key])`n"
    }
    
    # Escreve o conteúdo no arquivo
    $content | Out-File -FilePath $filePath -Encoding UTF8
    
    Write-Host "System information saved to: $filePath"
    
    # Retorna o caminho do arquivo para referência
    return $filePath
}

# Executa a função
Get-SystemInfo