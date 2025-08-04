# Set GraalVM paths correctly
$graalPath = "$env:USERPROFILE\.jdks\graalvm-ce-24.0.1"
$env:GRAALVM_HOME = $graalPath
$env:JAVA_HOME = $graalPath
$env:PATH = "$graalPath\bin;$env:PATH"

# Move to project root (1 level above script location)
Set-Location (Get-Item $PSScriptRoot).Parent.FullName

# Run the app with the GraalVM native-image tracing agent
java -agentlib:native-image-agent=config-output-dir=src/main/resources/META-INF/native-image `
     -jar target/ProjectName-0.1.0-SNAPSHOT.jar
