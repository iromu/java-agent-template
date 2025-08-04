# Set GraalVM paths correctly
$graalPath = "$env:USERPROFILE\.jdks\graalvm-ce-24.0.1"
$env:GRAALVM_HOME = $graalPath
$env:JAVA_HOME = $graalPath
$env:PATH = "$graalPath\bin;$env:PATH"

# Move to project root (1 level above script location)
Set-Location (Get-Item $PSScriptRoot).Parent.FullName

./mvnw clean package -Pnative -DskipTests=true -DspringJavaFormatSkip=true -T 1
.\target\ProjectName.exe

