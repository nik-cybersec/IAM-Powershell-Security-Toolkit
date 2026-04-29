# task_tracker.ps1
$dataFile = "tasks.txt"

# Start the app
function Start-TaskTracker {
    Write-Host "`n=== TASK TRACKER ===`n" -ForegroundColor Cyan
    Main-Loop
}

# Main loop
function Main-Loop {
    do {
        $input = Read-Host "> "
        
        switch -Regex ($input) {
            "^help$" { Show-Help }
            "^list$" { Get-Tasks }
            "^quit$|^q$" { Write-Host "Goodbye!" -ForegroundColor Yellow; break }
            "^add " { 
                $description = $input -replace "^add ", ""
                Add-Task $description
            }
            "^done " {
                $id = [int]($input -replace "^done ", "")
                Complete-Task $id
            }
            "^delete " {
                $id = [int]($input -replace "^delete ", "")
                Remove-Task $id
            }
            default { Write-Host "Unknown command. Type 'help'" -ForegroundColor Red }
        }
    } while ($true)
}

# Add a new task
function Add-Task {
    param([string]$description)
    
    $tasks = Get-TasksFromFile
    $nextId = if ($tasks.Count -eq 0) { 1 } else { ($tasks | Measure-Object -Property Id -Maximum).Maximum + 1 }
    
    $newTask = @{
        Id = $nextId
        Description = $description
        Status = "pending"
    }
    
    $tasks += $newTask
    Save-TasksToFile $tasks
    
    Write-Host "✅ Task $nextId added: $description" -ForegroundColor Green
}

# List all tasks
function Get-Tasks {
    $tasks = Get-TasksFromFile
    
    if ($tasks.Count -eq 0) {
        Write-Host "📭 No tasks yet!" -ForegroundColor Yellow
        return
    }
    
    Write-Host "`nID | Status | Description" -ForegroundColor Cyan
    Write-Host "---|--------|------------" -ForegroundColor Cyan
    
    # Show newest last (reverse order)
    [array]::Reverse($tasks)
    
    foreach ($task in $tasks) {
        $statusMark = if ($task.Status -eq "done") { "[✓]" } else { "[ ]" }
        Write-Host (" {0,-2} | {1,-5} | {2}" -f $task.Id, $statusMark, $task.Description)
    }
    Write-Host ""
}

# Mark task as done
function Complete-Task {
    param([int]$id)
    
    $tasks = Get-TasksFromFile
    $task = $tasks | Where-Object { $_.Id -eq $id }
    
    if ($null -eq $task) {
        Write-Host "❌ Task $id not found" -ForegroundColor Red
        return
    }
    
    $task.Status = "done"
    Save-TasksToFile $tasks
    Write-Host "✅ Task $id marked as done!" -ForegroundColor Green
}

# Delete a task
function Remove-Task {
    param([int]$id)
    
    $tasks = Get-TasksFromFile
    $task = $tasks | Where-Object { $_.Id -eq $id }
    
    if ($null -eq $task) {
        Write-Host "❌ Task $id not found" -ForegroundColor Red
        return
    }
    
    $tasks = $tasks | Where-Object { $_.Id -ne $id }
    Save-TasksToFile $tasks
    Write-Host "🗑️  Task $id deleted: $($task.Description)" -ForegroundColor Yellow
}

# ----- File Helpers -----

function Get-TasksFromFile {
    if (-not (Test-Path $dataFile)) {
        return @()
    }
    
    $content = Get-Content $dataFile -Raw
    if ([string]::IsNullOrWhiteSpace($content)) {
        return @()
    }
    
    # Convert from JSON
    $tasks = $content | ConvertFrom-Json
    return @($tasks)
}

function Save-TasksToFile {
    param($tasks)
    
    $json = $tasks | ConvertTo-Json -Compress
    $json | Out-File $dataFile -Encoding UTF8
}

# Show help
function Show-Help {
    Write-Host @"

Commands:
  add "task description"  - Add a task
  list                    - Show all tasks
  done 3                  - Mark task 3 as done
  delete 5                - Delete task 5
  help                    - Show this help
  quit / q                - Exit

"@ -ForegroundColor Cyan
}

# Export functions so they're available
Start-TaskTracker
