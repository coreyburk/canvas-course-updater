<#
.SYNOPSIS
Creates the two BIT300 lab virtual machines in VirtualBox and attaches their installer ISOs.

.DESCRIPTION
Builds the VMs described in Lab 1.1 (Systems Setup):
  linux-mint-workstation   Linux Mint 27 Cinnamon, 4096 MB RAM, 25 GB disk
  ubuntu-server-target     Ubuntu Server 26.04.1 LTS, 2048 MB RAM, 15 GB disk
Both VMs are attached to the NAT Network "lab-net" with DHCP enabled.

The script does NOT install either operating system and does NOT take snapshots.
Lab 1.1 has students do the install and the clean snapshot by hand.

Each ISO is checked against its published SHA256 value before a VM is built.

Rerunning the script is safe:
  - A VM that already exists is skipped, but its disk and ISO attachments are checked first.
    If an attachment is wrong or missing, the script stops and does not change the VM.
  - If a build fails partway, the script unregisters the half-built VM, deletes its disk,
    and stops with the original error.
  - A disk file left over from an earlier failed build (not attached to any VM) is deleted
    before a new one is created.

.PARAMETER IsoDir
Folder that holds the two ISO files.

.PARAMETER VmRoot
Folder where VirtualBox stores the VM files.

.PARAMETER DryRun
Print the VBoxManage commands without running them. Read-only checks still run.

.PARAMETER SkipHashCheck
Build the VMs even if an ISO fails its SHA256 check. Use only for testing.

.EXAMPLE
.\tools\build-lab-vms.ps1 -DryRun

.EXAMPLE
.\tools\build-lab-vms.ps1
#>
[CmdletBinding()]
param(
    [string]$IsoDir = 'C:\VMs\isos',
    [string]$VmRoot = 'C:\VMs',
    [string]$VBoxManage = 'C:\Program Files\Oracle\VirtualBox\VBoxManage.exe',
    [string]$NatNetwork = 'lab-net',
    [string]$NatCidr = '10.0.2.0/24',
    [switch]$DryRun,
    [switch]$SkipHashCheck
)

$ErrorActionPreference = 'Stop'

$Vms = @(
    [pscustomobject]@{
        Name     = 'linux-mint-workstation'
        Iso      = 'linuxmint-27-cinnamon-64bit.iso'
        Sha256   = 'ec7a7bf20016d2fcc571f3ab677a153086d190c2a956fd15d85e822f48aabbec'
        MemoryMB = 4096
        DiskMB   = 25600
    }
    [pscustomobject]@{
        Name     = 'ubuntu-server-target'
        Iso      = 'ubuntu-26.04.1-live-server-amd64.iso'
        Sha256   = 'cc8a95cde20f6ced61a322420de00f10cc3c90ced545daa46cb9c1a117f1d927'
        MemoryMB = 2048
        DiskMB   = 15360
    }
)

if (-not (Test-Path -LiteralPath $VBoxManage)) {
    throw "VBoxManage not found at '$VBoxManage'. Install VirtualBox or pass -VBoxManage."
}

function Invoke-VBox {
    param([Parameter(Mandatory)][string[]]$VBArgs)
    if ($DryRun) {
        Write-Host "  VBoxManage $($VBArgs -join ' ')"
        return @()
    }
    $output = & $VBoxManage @VBArgs 2>&1
    if ($LASTEXITCODE -ne 0) {
        throw "VBoxManage failed (exit $LASTEXITCODE): $($VBArgs -join ' ')`n$output"
    }
    return $output
}

function Get-ExistingVmNames {
    $lines = & $VBoxManage list vms 2>&1
    foreach ($line in $lines) {
        if ($line -match '^"(.+)"\s+\{') { $matches[1] }
    }
}

function Test-NatNetworkExists {
    param([string]$Name)
    $out = & $VBoxManage natnetwork list 2>&1 | Out-String
    return [bool]($out -match "(?m)^Name:\s+$([regex]::Escape($Name))\s*$")
}

function Test-MediumRegistered {
    param([string]$Path)
    $out = & $VBoxManage list hdds 2>&1 | Out-String
    return [bool]($out -match [regex]::Escape($Path))
}

# Deletes a disk file that no VM uses. Registered media go through closemedium so
# VirtualBox drops its record too; unregistered files are removed directly.
function Remove-OrphanDisk {
    param([string]$Path)
    if (Test-MediumRegistered -Path $Path) {
        Invoke-VBox -VBArgs @('closemedium', 'disk', $Path, '--delete') | Out-Null
    } elseif (Test-Path -LiteralPath $Path) {
        if ($DryRun) {
            Write-Host "  Remove-Item '$Path'"
        } else {
            Remove-Item -LiteralPath $Path -Force
        }
    }
}

# Reads the disk and DVD attachments from showvminfo. Read-only, so it also runs in dry-run.
function Get-VmAttachments {
    param([string]$Name)
    $map = @{}
    $lines = & $VBoxManage showvminfo $Name --machinereadable 2>&1
    foreach ($line in $lines) {
        if ($line -match '^"(SATA-\d+-\d+)"="(.*)"$') { $map[$matches[1]] = $matches[2] }
    }
    return $map
}

function Test-SamePath {
    param([string]$A, [string]$B)
    if ([string]::IsNullOrEmpty($A) -or [string]::IsNullOrEmpty($B)) { return $false }
    return [IO.Path]::GetFullPath($A) -ieq [IO.Path]::GetFullPath($B)
}

# 1. Verify ISOs
foreach ($vm in $Vms) {
    $isoPath = Join-Path $IsoDir $vm.Iso
    if (-not (Test-Path -LiteralPath $isoPath)) {
        throw "ISO not found: $isoPath. Download it first (see the lab's Before You Start list)."
    }
    try {
        $actual = (Get-FileHash -LiteralPath $isoPath -Algorithm SHA256).Hash.ToLowerInvariant()
    } catch {
        if ($DryRun -or $SkipHashCheck) {
            Write-Warning "Could not hash $($vm.Iso): $($_.Exception.Message)"
            continue
        }
        throw
    }
    if ($actual -ne $vm.Sha256) {
        $message = "SHA256 mismatch for $($vm.Iso). Expected $($vm.Sha256), got $actual."
        if ($DryRun -or $SkipHashCheck) { Write-Warning $message } else { throw $message }
    } else {
        Write-Host "ISO OK: $($vm.Iso)"
    }
}

# 2. NAT network
if (Test-NatNetworkExists -Name $NatNetwork) {
    Write-Host "NAT Network '$NatNetwork' already exists."
} else {
    Write-Host "Creating NAT Network '$NatNetwork' ($NatCidr, DHCP on)."
    Invoke-VBox -VBArgs @('natnetwork', 'add', '--netname', $NatNetwork, '--network', $NatCidr, '--enable', '--dhcp', 'on') | Out-Null
}

# 3. VMs
$existing = @(Get-ExistingVmNames)
foreach ($vm in $Vms) {
    $diskPath = Join-Path (Join-Path $VmRoot $vm.Name) "$($vm.Name).vdi"
    $isoPath  = Join-Path $IsoDir $vm.Iso

    if ($existing -contains $vm.Name) {
        $attach = Get-VmAttachments -Name $vm.Name
        $diskOk = Test-SamePath -A $attach['SATA-0-0'] -B $diskPath
        $isoOk  = Test-SamePath -A $attach['SATA-1-0'] -B $isoPath
        if (-not ($diskOk -and $isoOk)) {
            throw "VM '$($vm.Name)' exists but its attachments are wrong. Disk at SATA port 0 should be '$diskPath' (found '$($attach['SATA-0-0'])'). ISO at SATA port 1 should be '$isoPath' (found '$($attach['SATA-1-0'])'). The script does not change existing VMs. Fix it by hand or run: VBoxManage unregistervm $($vm.Name) --delete, then rerun this script."
        }
        Write-Host "VM '$($vm.Name)' already exists with correct attachments. Skipping."
        continue
    }

    # The VM is not registered, so any disk file at this path is a leftover from an earlier failed run.
    Remove-OrphanDisk -Path $diskPath

    $vmDir = Join-Path $VmRoot $vm.Name
    $registered = $false

    if ($DryRun) {
        Write-Host "Would build '$($vm.Name)'."
    } else {
        Write-Host "Building '$($vm.Name)'."
    }

    try {
        Invoke-VBox -VBArgs @('createvm', '--name', $vm.Name, '--ostype', 'Ubuntu_64', '--basefolder', $VmRoot, '--register') | Out-Null
        $registered = $true
        Invoke-VBox -VBArgs @('modifyvm', $vm.Name,
            '--memory', $vm.MemoryMB, '--cpus', '2',
            '--nic1', 'natnetwork', '--nat-network1', $NatNetwork,
            '--boot1', 'dvd', '--boot2', 'disk', '--boot3', 'none', '--boot4', 'none',
            '--clipboard-mode', 'bidirectional') | Out-Null
        Invoke-VBox -VBArgs @('storagectl', $vm.Name, '--name', 'SATA', '--add', 'sata', '--controller', 'IntelAhci', '--portcount', '2', '--bootable', 'on') | Out-Null
        Invoke-VBox -VBArgs @('createmedium', 'disk', '--filename', $diskPath, '--size', $vm.DiskMB, '--format', 'VDI') | Out-Null
        Invoke-VBox -VBArgs @('storageattach', $vm.Name, '--storagectl', 'SATA', '--port', '0', '--device', '0', '--type', 'hdd', '--medium', $diskPath) | Out-Null
        Invoke-VBox -VBArgs @('storageattach', $vm.Name, '--storagectl', 'SATA', '--port', '1', '--device', '0', '--type', 'dvddrive', '--medium', $isoPath) | Out-Null
    } catch {
        $buildError = $_
        if (-not $DryRun) {
            Write-Warning "Build of '$($vm.Name)' failed. Rolling back."
            try {
                if ($registered) {
                    Invoke-VBox -VBArgs @('unregistervm', $vm.Name, '--delete') | Out-Null
                }
            } catch {
                Write-Warning "Could not unregister '$($vm.Name)': $($_.Exception.Message)"
            }
            try {
                Remove-OrphanDisk -Path $diskPath
                if ((Test-Path -LiteralPath $vmDir) -and -not (Get-ChildItem -LiteralPath $vmDir -Force)) {
                    Remove-Item -LiteralPath $vmDir -Force
                }
            } catch {
                Write-Warning "Could not remove leftover files in '$vmDir': $($_.Exception.Message)"
            }
        }
        throw $buildError
    }
    if ($DryRun) {
        Write-Host "  Would build '$($vm.Name)': $($vm.MemoryMB) MB RAM, $([math]::Round($vm.DiskMB/1024)) GB disk, ISO attached."
    } else {
        Write-Host "  Built '$($vm.Name)': $($vm.MemoryMB) MB RAM, $([math]::Round($vm.DiskMB/1024)) GB disk, ISO attached."
    }
}

Write-Host ''
Write-Host 'Done. Next: start each VM and install the OS by following Lab 1.1, Steps 3 and 4.'
if ($DryRun) { Write-Host '(Dry run: no VirtualBox changes were made.)' }
