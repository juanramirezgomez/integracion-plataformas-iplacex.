param(
    [string]$Escritorio = [Environment]::GetFolderPath([Environment+SpecialFolder]::DesktopDirectory)
)

$ErrorActionPreference = 'Stop'
$programa = Join-Path $PSScriptRoot 'Iniciar_Peluditos.bat'
$icono = Join-Path $PSScriptRoot 'Peluditos Pet Chile.ico'

if (!(Test-Path -LiteralPath $Escritorio -PathType Container)) {
    throw 'No se encontro la carpeta del Escritorio.'
}
if (!(Test-Path -LiteralPath $programa -PathType Leaf) -or !(Test-Path -LiteralPath $icono -PathType Leaf)) {
    throw 'Extrae el paquete completo antes de crear el acceso directo.'
}

$destino = Join-Path $Escritorio 'Peluditos Pet Chile.lnk'
$shell = New-Object -ComObject WScript.Shell
$acceso = $shell.CreateShortcut($destino)
if ((Test-Path -LiteralPath $destino) -and $acceso.TargetPath -ne $programa) {
    throw 'Ya hay un acceso de Peluditos Pet Chile que apunta a otra carpeta. Conserva o retira el anterior antes de continuar.'
}
$acceso.TargetPath = $programa
$acceso.WorkingDirectory = $PSScriptRoot
$acceso.Description = 'Abre Peluditos Pet Chile en el navegador'
$acceso.IconLocation = $icono + ',0'
$acceso.Save()

Write-Host 'El acceso directo Peluditos Pet Chile ya esta en el Escritorio.'
