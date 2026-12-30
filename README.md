---
date created: 2026-12-24, 20:35:31
---

![GitHub Downloads (specific asset, latest release)](https://img.shields.io/github/downloads/CePeU/Animated-Doors/latest/AnimatedDoors_1.0.10.zip)

![Total Module Downloads (All Versions)](https://img.shields.io/github/downloads/CePeU/Animated-Doors/AnimatedDoors.zip?label=Total%20Module%20Downloads&color=blue&displayAssetName=false)

![Latest Module Downloads](https://img.shields.io/github/downloads/CePeU/Animated-Doors/latest/AnimatedDoors.zip?displayAssetName=false&label=Latest%20Module%20Version%20Downloads&color=green)

# Animated Doors

## How to install

Animated Doors is a Dungeondraft mod for marking objects and portals as animated doors, configuring their movement, and previewing them. It exports door artwork and animation settings in Universal VTT (`.dd2vtt`) files format for use with a compatible importer. See the [user guide](https://cepeu.github.io/Animated-Doors/) for details and export options.

To install, download `AnimatedDoors.zip` from the [latest release](https://github.com/CePeU/Animated-Doors/releases/latest) and extract its folder into your Dungeondraft mods directory. You can rename the extracted folder to `AnimatedDoors`; the manifest should be directly inside it, for example `mods/AnimatedDoors/mod.ddmod`. Enable the mod in Dungeondraft and reopen your map.

For the best experience, also install the Dungeondraft mods [_Lib](https://github.com/CreepyCre/_Lib) and [Unofficial Patch](https://github.com/Moulkator/UnofficialPatch). Both are optional, but recommended for their interface integration and the abilty to set module specific settings.

To import animated doors into Foundry VTT, use the [v14 importer](https://github.com/CePeU/FVTT-UVTT-Animated-Doors-importer-v14) for Foundry v14 or the [v13 importer](https://github.com/CePeU/FVTT-UVTT-Animated-Doors-importer-v13-AI) for Foundry v13. Install only the version matching your Foundry installation. You do not need either module just to use the mod in Dungeondraft or export ordinary map images.

## Foundry integration and Foundry installation

***The Foundry modules require manual installation.***

This can be done in two ways:

### For Foundry v13

The Foundry v13 importer has been finalized and reworked by AI because the old Universal Battlemap importer is no longer updated for that version as it seems. Also levels have been an enhancement by the levels module from TheRipper93 so things are a bit different than in the v14 module. I have no time to keep and enhance a
legacy module as my coding skills are not up to that level without me putting a lot of effort into it.
The Foundry v14 importer has been enhanced by me to allow it to be incorporated it into the main module if so
desired and also to keep that module non AI if so desired.

#### Install for Foundry v13 from repository

Use this link (copy and paste) as your manifest installation link in the Foundry Module installation window (down at the bottom of that window)

https://github.com/CePeU/FVTT-UVTT-Animated-Doors-importer-v13-AI/releases/latest/download/module.json

Click install and it should install the module

#### Install manually for Foundry v13

Download the lates zip file from the release page:

https://github.com/CePeU/FVTT-UVTT-Animated-Doors-importer-v13-AI/releases/latest/download/dd-import-ad-v13-ai.zip

Extract it and copy it to your modules folder. Make sure the files are saved in your modules folder in a subfolder named 
**dd-import-ad-v13-ai**

It should look like this in your file system in your Foundry folder:

Data\modules    
  |-- dd-import-ad-v13-ai (==> all files in this folder)


#### General install steps
Enable **Levels** and **Wall Height** modules from TTheRipper93 when importing multiple floors.
Enable AI Universal Battlemap import module. Restart Foundry or use F5 to reload all modules.

Foundry's [module installation guide](https://foundryvtt.com/article/modules/) also explains the folder layout and module setup.

### For Foundry v14

The Foundry v14 importer module was forked by me from the Universal Battle Map importer and enhanced
without AI coding tools (googling and writing the code myself).

#### Install for Foundry v14 from repository

Use this link (copy and paste) as your manifest installation link in the Foundry Module installation window (down at the bottom of that window)

https://github.com/CePeU/FVTT-UVTT-Animated-Doors-importer-v14/releases/latest/download/module.json

Click install and it should install the module

#### Install manually for Foundry v14

Download the lates zip file from the release page:

https://github.com/CePeU/FVTT-UVTT-Animated-Doors-importer-v14/releases/latest/download/dd-import-ad-v14.zip

Extract it and copy it to your modules folder. Make sure the files are saved in your modules folder in a subfolder named 
**dd-import-ad-v14**

It should look like this in your file system in your Foundry folder:

Data\modules    
  |-- dd-import-ad-v14 (==> all files in this folder)


#### General install steps
Enable AD Universal Battlemap import module. Restart Foundry or use F5 to reload all modules.

Foundry's [module installation guide](https://foundryvtt.com/article/modules/) also explains the folder layout and module setup.

### 

This mod and the Foundry modules have been been tested diligently by me but, only one person has tested it so far in depth. It may still need further testing. Feedback from other users is welcome.

If you find a bug or need help, [open an issue](https://github.com/CePeU/Animated-Doors/issues) or contact me in the [Dungeondraft Discord](https://discord.com/invite/6Ak9sZQ) as **CePeU (`cepeu1`)**.

## Credits

Foundry modules are based on the MIT-licensed Universal Battlemap Importer by Moo Man, m42e, jacquie:
[Universal Battlemap Importer](https://github.com/moo-man/FVTT-DD-Import/)

Forked, enhanced and adapted by CePeU for Animated Doors imports from Dungeondraft.    
[v14 importer](https://github.com/CePeU/FVTT-UVTT-Animated-Doors-importer-v14) non AI    
[v13 importer](https://github.com/CePeU/FVTT-UVTT-Animated-Doors-importer-v13-AI) AI enhanced    

