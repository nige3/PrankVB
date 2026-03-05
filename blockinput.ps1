# Enable input blocking
$code = @'
[DllImport("user32.dll")]
public static extern bool BlockInput(bool fBlockIt);
'@
$userInput = Add-Type -MemberDefinition $code -Name Blocker -Namespace UserInput -PassThru
$userInput::BlockInput($true)  # Blocks input
Start-Sleep -Seconds 10       # Duration
$userInput::BlockInput($false) # Restores input   