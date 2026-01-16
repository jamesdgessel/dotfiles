# Block build/run/test commands (enforce no-build-commands.mdc)
$input = $input | ConvertFrom-Json

$blockedCommands = @(
    'npm start', 'npm run', 'npm build',
    'yarn start', 'yarn run', 'yarn build',
    'pnpm start', 'pnpm run', 'pnpm build',
    'docker compose up', 'docker-compose up',
    'docker run',
    'npm test', 'yarn test', 'pnpm test',
    'node ', 'bun run', 'deno run'
)

$command = $input.command.Trim()

foreach ($blocked in $blockedCommands) {
    if ($command -like "*$blocked*") {
        @{
            continue = $false
            permission = "deny"
            userMessage = "Build/run commands blocked. User controls runtime via docker watch."
            agentMessage = "Cannot execute build/run commands. User manages runtime environment."
        } | ConvertTo-Json | Write-Output
        exit 0
    }
}

# Allow command
@{
    continue = $true
    permission = "allow"
} | ConvertTo-Json | Write-Output
exit 0



