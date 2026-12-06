# ==============================================================================
# Supermodel UI - Lanceur PowerShell Portable pour Sega Model 3 (avec Contrôles)
# ==============================================================================

# --- DÉTECTION AUTOMATIQUE DU DOSSIER PORTABLE ---
if ($MyInvocation.MyCommand.CommandType -eq "ExternalScript") {
    $CurrentDir = Split-Path -Parent $MyInvocation.MyCommand.Definition
} else {
    $CurrentDir = [System.AppDomain]::CurrentDomain.BaseDirectory.TrimEnd('\')
}

$script:emupath = Join-Path $CurrentDir "Supermodel.exe"
$script:rompath = Join-Path $CurrentDir "ROMs"
# ------------------------------------------------

Add-Type -AssemblyName System.Windows.Forms | Out-Null
Add-Type -AssemblyName System.Drawing | Out-Null

# Symbole ® sécurisé pour éviter les problèmes d'encodage lors de la compilation
$RegSymbol = [char]0x00AE

# Liste officielle des jeux Sega Model 3 reconnus par Supermodel (40 titres)
$SegaModel3Games = [ordered]@{
    "bass"      = "Sega Bass Fishing"
    "daytona2"  = "Daytona USA 2: Battle on the Edge"
    "dayto2pe"  = "Daytona USA 2: Power Edition"
    "dirtdvls"  = "Dirt Devils"
    "eca"       = "Emergency Call Ambulance"
    "fvipers2"  = "Fighting Vipers 2"
    "getbass"   = "Get Bass"
    "harley"    = "Harley-Davidson & L.A. Riders"
    "lamachin"  = "L.A. Machineguns"
    "lemans24"  = "Le Mans 24"
    "lostwsga"  = "The Lost World: Jurassic Park"
    "magtruck"  = "Magical Truck Adventure"
    "oceanhun"  = "The Ocean Hunter"
    "scud"      = "Scud Race (Twin/Deluxe)"
    "scuda"     = "Scud Race (Australia)"
    "scudplus"  = "Scud Race Plus"
    "skichamp"  = "Ski Champ"
    "spikeout"  = "Spikeout: Digital Battle Online"
    "spikeofe"  = "Spikeout: Final Edition"
    "srally2"   = "Sega Rally 2"
    "srally2x"  = "Sega Rally 2 DX"
    "swtrilgy"  = "Star Wars Trilogy Arcade"
    "vf3"       = "Virtua Fighter 3"
    "vf3a"      = "Virtua Fighter 3 (Revision A)"
    "vf3tb"     = "Virtua Fighter 3 Team Battle"
    "von2"      = "Virtual On: Oratorio Tangram"
    "von254g"   = "Virtual On: Oratorio Tangram (v5.4g)"
    "vs2"       = "Virtua Striker 2"
    "vs215"     = "Virtua Striker 2 (Step 1.5)"
    "vs298"     = "Virtua Striker 2 '98"
    "vs299"     = "Virtua Striker 2 '99"
    "vs2v991"   = "Virtua Striker 2 '99.1"
    "vs299a"    = "Virtua Striker 2 '99 (Revision A)"
    "vs299b"    = "Virtua Striker 2 '99 (Revision B)"
    "lostwsgp"  = "The Lost World (Location Test)"
    "swtrilga"  = "Star Wars Trilogy Arcade (Revision A)"
    "daytona2a" = "Daytona USA 2 (Revision A)"
    "harleya"   = "Harley-Davidson & L.A. Riders (Revision A)"
    "scudj"     = "Scud Race (Japan)"
    "vf3c"      = "Virtua Fighter 3 (Revision C)"
}

# Création de la fenêtre principale
$form = New-Object System.Windows.Forms.Form
$form.Text = "Supermodel UI$RegSymbol (Portable Edition)"
$form.Size = New-Object System.Drawing.Size(580, 560)
$form.StartPosition = "CenterScreen"
$form.FormBorderStyle = "FixedDialog"
$form.MaximizeBox = $false
$form.Font = New-Object System.Drawing.Font("Verdana", 9)

# --- BARRE DE MENUS ---
$menuStrip = New-Object System.Windows.Forms.MenuStrip

$mFile = New-Object System.Windows.Forms.ToolStripMenuItem("&File")
$mSelectEmu = New-Object System.Windows.Forms.ToolStripMenuItem("Select &Supermodel.exe...")
$mSelectRoms = New-Object System.Windows.Forms.ToolStripMenuItem("&Select ROMs Folder...")
$mExit = New-Object System.Windows.Forms.ToolStripMenuItem("&Exit")
$mExit.Add_Click({ $form.Close() })
$mFile.DropDownItems.AddRange(@($mSelectEmu, $mSelectRoms, (New-Object System.Windows.Forms.ToolStripSeparator), $mExit))

$mTools = New-Object System.Windows.Forms.ToolStripMenuItem("&Tools")
$mUIColor = New-Object System.Windows.Forms.ToolStripMenuItem("&UI Color")
$mBlack = New-Object System.Windows.Forms.ToolStripMenuItem("&Black")
$mWhite = New-Object System.Windows.Forms.ToolStripMenuItem("&White")
$mWindows = New-Object System.Windows.Forms.ToolStripMenuItem("&Windows Default")
$mUIColor.DropDownItems.AddRange(@($mBlack, $mWhite, $mWindows))

$mConfigInputsMenu = New-Object System.Windows.Forms.ToolStripMenuItem("&Configure Controls...")
$mEditIniMenu = New-Object System.Windows.Forms.ToolStripMenuItem("&Edit Supermodel.ini...")
$mClearNVRAM = New-Object System.Windows.Forms.ToolStripMenuItem("&Clear NVRAMs")
$mTools.DropDownItems.AddRange(@($mUIColor, (New-Object System.Windows.Forms.ToolStripSeparator), $mConfigInputsMenu, $mEditIniMenu, (New-Object System.Windows.Forms.ToolStripSeparator), $mClearNVRAM))

$mHelp = New-Object System.Windows.Forms.ToolStripMenuItem("&Help")
$mAbout = New-Object System.Windows.Forms.ToolStripMenuItem("&About...")
$mAbout.Add_Click({
    [void][System.Windows.Forms.MessageBox]::Show(
        "Supermodel UI$RegSymbol - Portable Edition`n`nÉmulateur : $script:emupath`nROMs : $script:rompath",
        "About Supermodel UI",
        [System.Windows.Forms.MessageBoxButtons]::OK,
        [System.Windows.Forms.MessageBoxIcon]::Information
    )
})
$mHelp.DropDownItems.Add($mAbout)

$menuStrip.Items.AddRange(@($mFile, $mTools, $mHelp))
$form.MainMenuStrip = $menuStrip
$form.Controls.Add($menuStrip)

# --- CONTRÔLES DE L'INTERFACE ---
$lblTitle = New-Object System.Windows.Forms.Label
$lblTitle.Text = "SUPERMODEL UI$RegSymbol"
$lblTitle.Font = New-Object System.Drawing.Font("Verdana", 14, [System.Drawing.FontStyle]::Bold)
$lblTitle.Location = New-Object System.Drawing.Point(20, 35)
$lblTitle.AutoSize = $true
$form.Controls.Add($lblTitle)

$lblRomPath = New-Object System.Windows.Forms.Label
$lblRomPath.Text = "ROMs :"
$lblRomPath.Location = New-Object System.Drawing.Point(20, 73)
$lblRomPath.AutoSize = $true
$form.Controls.Add($lblRomPath)

$txtRomPath = New-Object System.Windows.Forms.TextBox
$txtRomPath.Text = $script:rompath
$txtRomPath.Location = New-Object System.Drawing.Point(75, 70)
$txtRomPath.Size = New-Object System.Drawing.Size(390, 22)
$txtRomPath.ReadOnly = $true
$form.Controls.Add($txtRomPath)

$btnBrowseRoms = New-Object System.Windows.Forms.Button
$btnBrowseRoms.Text = "Parcourir..."
$btnBrowseRoms.Location = New-Object System.Drawing.Point(470, 68)
$btnBrowseRoms.Size = New-Object System.Drawing.Size(80, 25)
$form.Controls.Add($btnBrowseRoms)

$optAvailable = New-Object System.Windows.Forms.RadioButton
$optAvailable.Text = "Only available"
$optAvailable.Location = New-Object System.Drawing.Point(20, 108)
$optAvailable.AutoSize = $true
$optAvailable.Checked = $true
$form.Controls.Add($optAvailable)

$optAll = New-Object System.Windows.Forms.RadioButton
$optAll.Text = "All games"
$optAll.Location = New-Object System.Drawing.Point(150, 108)
$optAll.AutoSize = $true
$form.Controls.Add($optAll)

$lstGames = New-Object System.Windows.Forms.ListBox
$lstGames.Location = New-Object System.Drawing.Point(20, 140)
$lstGames.Size = New-Object System.Drawing.Size(340, 330)
$form.Controls.Add($lstGames)

$lblInfo = New-Object System.Windows.Forms.Label
$lblInfo.Location = New-Object System.Drawing.Point(20, 480)
$lblInfo.Size = New-Object System.Drawing.Size(340, 20)
$form.Controls.Add($lblInfo)

# Panneau Options Graphiques / Système
$grpOptions = New-Object System.Windows.Forms.GroupBox
$grpOptions.Text = "Launch Options"
$grpOptions.Location = New-Object System.Drawing.Point(375, 140)
$grpOptions.Size = New-Object System.Drawing.Size(175, 140)
$form.Controls.Add($grpOptions)

$chkFullscreen = New-Object System.Windows.Forms.CheckBox
$chkFullscreen.Text = "Fullscreen"
$chkFullscreen.Location = New-Object System.Drawing.Point(12, 22)
$chkFullscreen.AutoSize = $true
$grpOptions.Controls.Add($chkFullscreen)

$chkWidescreen = New-Object System.Windows.Forms.CheckBox
$chkWidescreen.Text = "Widescreen (16:9)"
$chkWidescreen.Location = New-Object System.Drawing.Point(12, 48)
$chkWidescreen.AutoSize = $true
$grpOptions.Controls.Add($chkWidescreen)

$chkMultiThread = New-Object System.Windows.Forms.CheckBox
$chkMultiThread.Text = "Multi-threading"
$chkMultiThread.Location = New-Object System.Drawing.Point(12, 74)
$chkMultiThread.Checked = $true
$chkMultiThread.AutoSize = $true
$grpOptions.Controls.Add($chkMultiThread)

$chkNew3D = New-Object System.Windows.Forms.CheckBox
$chkNew3D.Text = "New 3D Engine"
$chkNew3D.Location = New-Object System.Drawing.Point(12, 100)
$chkNew3D.Checked = $true
$chkNew3D.AutoSize = $true
$grpOptions.Controls.Add($chkNew3D)

# Panneau Contrôles & Manettes (&& pour afficher le caractère &)
$grpControls = New-Object System.Windows.Forms.GroupBox
$grpControls.Text = "Controls && Input"
$grpControls.Location = New-Object System.Drawing.Point(375, 288)
$grpControls.Size = New-Object System.Drawing.Size(175, 125)
$form.Controls.Add($grpControls)

$lblInputSys = New-Object System.Windows.Forms.Label
$lblInputSys.Text = "Input System :"
$lblInputSys.Location = New-Object System.Drawing.Point(12, 22)
$lblInputSys.AutoSize = $true
$grpControls.Controls.Add($lblInputSys)

$cmbInputSys = New-Object System.Windows.Forms.ComboBox
$cmbInputSys.Location = New-Object System.Drawing.Point(12, 40)
$cmbInputSys.Size = New-Object System.Drawing.Size(150, 22)
$cmbInputSys.DropDownStyle = "DropDownList"
$cmbInputSys.Items.AddRange(@("Default (ini)", "xinput", "dinput", "rawinput"))
$cmbInputSys.SelectedIndex = 0
$grpControls.Controls.Add($cmbInputSys)

$btnConfigControls = New-Object System.Windows.Forms.Button
$btnConfigControls.Text = "Configure Controls..."
$btnConfigControls.Location = New-Object System.Drawing.Point(12, 68)
$btnConfigControls.Size = New-Object System.Drawing.Size(150, 24)
$grpControls.Controls.Add($btnConfigControls)

$btnEditIni = New-Object System.Windows.Forms.Button
$btnEditIni.Text = "Edit Supermodel.ini"
$btnEditIni.Location = New-Object System.Drawing.Point(12, 95)
$btnEditIni.Size = New-Object System.Drawing.Size(150, 24)
$grpControls.Controls.Add($btnEditIni)

# Bouton PLAY!
$cmdPlay = New-Object System.Windows.Forms.Button
$cmdPlay.Text = "PLAY!"
$cmdPlay.Font = New-Object System.Drawing.Font("Verdana", 12, [System.Drawing.FontStyle]::Bold)
$cmdPlay.Location = New-Object System.Drawing.Point(375, 420)
$cmdPlay.Size = New-Object System.Drawing.Size(175, 50)
$form.Controls.Add($cmdPlay)

# --- LOGIQUE FONCTIONNELLE ---
$UpdateGameList = {
    $lstGames.Items.Clear()
    $count = 0

    if (Test-Path $script:rompath) {
        foreach ($rom in $SegaModel3Games.Keys) {
            $zipFile = Join-Path $script:rompath "$rom.zip"
            $exists = Test-Path $zipFile

            if ($optAll.Checked -or ($optAvailable.Checked -and $exists)) {
                $displayText = "$($SegaModel3Games[$rom]) [$rom]"
                [void]$lstGames.Items.Add($displayText)
                $count++
            }
        }
    } elseif ($optAll.Checked) {
        foreach ($rom in $SegaModel3Games.Keys) {
            [void]$lstGames.Items.Add("$($SegaModel3Games[$rom]) [$rom]")
            $count++
        }
    }

    $lblInfo.Text = "$count games listed"
    if ($lstGames.Items.Count -gt 0) {
        $lstGames.SelectedIndex = 0
    }
}

$SelectEmuFile = {
    $fileDialog = New-Object System.Windows.Forms.OpenFileDialog
    $fileDialog.Filter = "Exécutable Supermodel (*.exe)|*.exe"
    $fileDialog.Title = "Sélectionnez Supermodel.exe"
    if ($fileDialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        $script:emupath = $fileDialog.FileName
    }
}

$SelectRomsFolder = {
    $folderBrowser = New-Object System.Windows.Forms.FolderBrowserDialog
    $folderBrowser.Description = "Sélectionnez le dossier contenant vos ROMs Sega Model 3 (.zip)"
    if (Test-Path $script:rompath) {
        $folderBrowser.SelectedPath = $script:rompath
    }

    if ($folderBrowser.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
        $script:rompath = $folderBrowser.SelectedPath
        $txtRomPath.Text = $script:rompath
        & $UpdateGameList | Out-Null
    }
}

# Assistant de configuration des contrôles (-config-inputs)
$ConfigureControls = {
    if (-not (Test-Path $script:emupath)) {
        [void][System.Windows.Forms.MessageBox]::Show("Supermodel.exe introuvable :`n$script:emupath", "Erreur", "OK", "Error")
        return
    }

    $emuDir = Split-Path $script:emupath -Parent
    $configDir = Join-Path $emuDir "Config"
    if (-not (Test-Path $configDir)) {
        New-Item -ItemType Directory -Path $configDir -Force | Out-Null
    }

    $inputArg = ""
    if ($cmbInputSys.SelectedIndex -gt 0) {
        $inputArg = "-input-system=$($cmbInputSys.SelectedItem)"
    }

    $msg = "L'assistant de configuration des contrôles va s'ouvrir dans une fenêtre console.`n`n" +
           "Commandes dans la console :`n" +
           "- Flèches Haut / Bas : Choisir l'action à configurer`n" +
           "- Entrée : Assigner une touche ou un bouton de manette`n" +
           "- Q : Sauvegarder dans Config\Supermodel.ini et quitter`n" +
           "- Échap : Quitter sans sauvegarder"

    [void][System.Windows.Forms.MessageBox]::Show($msg, "Configuration des contrôles", "OK", "Information")

    $cmdArgs = "/k `"cd /d `"$emuDir`" && `"$script:emupath`" -config-inputs $inputArg`""
    Start-Process -FilePath "cmd.exe" -ArgumentList $cmdArgs -WorkingDirectory $emuDir
}

# Édition manuelle de Supermodel.ini
$EditSupermodelIni = {
    $emuDir = Split-Path $script:emupath -Parent
    $iniPath = Join-Path $emuDir "Config\Supermodel.ini"
    if (Test-Path $iniPath) {
        Start-Process -FilePath "notepad.exe" -ArgumentList "`"$iniPath`""
    } else {
        [void][System.Windows.Forms.MessageBox]::Show(
            "Fichier introuvable :`n$iniPath`n`nVérifiez que le dossier 'Config' est bien présent à côté de Supermodel.exe.",
            "Supermodel.ini introuvable", "OK", "Warning"
        )
    }
}

$LaunchGame = {
    if ($lstGames.SelectedIndex -lt 0) { return }

    if (-not (Test-Path $script:emupath)) {
        [void][System.Windows.Forms.MessageBox]::Show(
            "Exécutable introuvable :`n$script:emupath`n`nPlacez cet exécutable dans le même dossier que Supermodel.exe ou sélectionnez-le via File > Select Supermodel.exe...",
            "Erreur", "OK", "Error"
        )
        return
    }

    $selectedText = $lstGames.SelectedItem.ToString()
    if ($selectedText -match '\[([^\]]+)\]$') {
        $romName = $Matches[1]
        $romFullPath = Join-Path $script:rompath "$romName.zip"

        if (-not (Test-Path $romFullPath)) {
            [void][System.Windows.Forms.MessageBox]::Show("Fichier ROM introuvable :`n$romFullPath", "ROM manquante", "OK", "Warning")
            return
        }

        $argsList = @("`"$romFullPath`"")
        if ($chkFullscreen.Checked)      { $argsList += "-fullscreen" }
        if ($chkWidescreen.Checked)      { $argsList += "-wide-screen" }
        if (-not $chkMultiThread.Checked){ $argsList += "-no-threads" }
        if ($chkNew3D.Checked)           { $argsList += "-new3d" } else { $argsList += "-legacy3d" }
        if ($cmbInputSys.SelectedIndex -gt 0) {
            $argsList += "-input-system=$($cmbInputSys.SelectedItem)"
        }

        $emuDir = Split-Path $script:emupath -Parent
        Start-Process -FilePath $script:emupath -ArgumentList $argsList -WorkingDirectory $emuDir
    }
}

# Nettoyage NVRAM
$mClearNVRAM.Add_Click({
    $emuDir = Split-Path $script:emupath -Parent
    $nvramDir = Join-Path $emuDir "NVRAM"
    if (Test-Path $nvramDir) {
        $confirm = [System.Windows.Forms.MessageBox]::Show("Supprimer tous les fichiers de sauvegarde NVRAM ?", "Clear NVRAMs", "YesNo", "Question")
        if ($confirm -eq "Yes") {
            Remove-Item "$nvramDir\*" -Force -Recurse
            [void][System.Windows.Forms.MessageBox]::Show("NVRAM nettoyée avec succès.", "Terminé", "OK", "Information")
        }
    } else {
        [void][System.Windows.Forms.MessageBox]::Show("Dossier NVRAM introuvable dans :`n$emuDir", "Information", "OK", "Warning")
    }
})

# Gestion des thèmes UI Color
$SetTheme = {
    param($bg, $fg, $listBg)
    $form.BackColor = $bg
    $form.ForeColor = $fg
    $lstGames.BackColor = $listBg
    $lstGames.ForeColor = $fg
    $grpOptions.ForeColor = $fg
    $grpControls.ForeColor = $fg
    $txtRomPath.BackColor = $listBg
    $txtRomPath.ForeColor = $fg
}

$mBlack.Add_Click({ & $SetTheme ([System.Drawing.Color]::FromArgb(30, 30, 30)) ([System.Drawing.Color]::White) ([System.Drawing.Color]::FromArgb(45, 45, 45)) })
$mWhite.Add_Click({ & $SetTheme ([System.Drawing.Color]::White) ([System.Drawing.Color]::Black) ([System.Drawing.Color]::WhiteSmoke) })
$mWindows.Add_Click({ & $SetTheme ([System.Drawing.SystemColors]::Control) ([System.Drawing.SystemColors]::ControlText) ([System.Drawing.SystemColors]::Window) })

# Événements
$mSelectEmu.Add_Click($SelectEmuFile)
$btnBrowseRoms.Add_Click($SelectRomsFolder)
$mSelectRoms.Add_Click($SelectRomsFolder)
$optAvailable.Add_CheckedChanged($UpdateGameList)
$optAll.Add_CheckedChanged($UpdateGameList)
$btnConfigControls.Add_Click($ConfigureControls)
$mConfigInputsMenu.Add_Click($ConfigureControls)
$btnEditIni.Add_Click($EditSupermodelIni)
$mEditIniMenu.Add_Click($EditSupermodelIni)
$cmdPlay.Add_Click($LaunchGame)
$lstGames.Add_DoubleClick($LaunchGame)

# Initialisation et lancement silencieux
& $UpdateGameList | Out-Null
[void]$form.ShowDialog()
