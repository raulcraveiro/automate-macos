#!/bin/sh

CURRDIR="pwd"
BREWINSTALLED="which brew"
XCODEINSTALLED="which xcode-select"

# Instalar o XCode
if [[ ${XCODEINSTALLED} == "" ]]; then
  echo "Instalando o Xcode..."
  xcode-select --install
fi

# Instalar o Homebrew
if [[ ${BREWINSTALLED} == "" ]]; then
  echo "Instalando o homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  #Adicionando o Homebrew no PATH para Apple Silicon
  echo "eval '$(/opt/homebrew/bin/brew shellenv)'" >> ~/.zprofile
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

#Instalar o MAS para instalar softwares da Mac App Store
brew install mas

#Instalar todos os aplicativos GUI
brew install --cask 1password
brew install --cask discord
brew install --cask firefox
brew install --cask brave-browser
brew install --cask iina
brew install --cask obsidian
brew install --cask obs
brew install --cask localsend
brew install --cask raycast
brew install --cask slack
brew install --cask utm
brew install --cask affinity
brew install --cask calibre
brew install --cask chatgpt
brew install --cask codex
brew install --cask docker-desktop
brew install --cask free-download-manager
brew install --cask gamehub
brew install --cask logi-options+
brew install --cask tinymediamanager
brew install --cask vorssaint
brew install --cask zed


#Instalar todos os aplicativos CLI
brew install ffmpeg
brew install yt-dlp
brew install mole
brew install node
brew install mattbirchler/tap/quicksubs

#Instalar todos os aplicativos da Mac App Store
mas install 409201541   # Pages 
mas install 409183694   # Keynote  
mas install 409203825   # Numbers   
mas install 1278508951  # Trello
mas install 639968404   # Parcel
mas install 310633997   # WhatsApp Messenger
mas install 6822055565  # Captioner
mas install 1136220934  # Infuse
mas install 1529448980  # Reeder

#Instalar todas as fontes
brew install font-inter
brew install font-ubuntu
brew install font-lato
brew install font-ubuntu-condensed
brew install font-libre-baskerville
brew install font-ubuntu-mono
brew install font-merriweather
brew install font-work-sans
brew install font-merriweather-sans
brew install font-montserrat
brew install font-noto-sans
brew install font-noto-serif
brew install font-nunito
brew install font-nunito-sans
brew install font-bebas-neue
brew install font-dm-serif-display
brew install font-open-sans
brew install font-fira-code
brew install font-oswald
brew install font-fira-mono
brew install font-playfair-display
brew install font-fira-sans
brew install font-poppins
brew install font-fira-sans-condensed
brew install font-raleway
brew install font-fira-sans-extra-condensed
brew install font-roboto
brew install font-ibm-plex-mono
brew install font-roboto-mono
brew install font-ibm-plex-sans
brew install font-roboto-serif
brew install font-ibm-plex-sans-condensed
brew install font-rubik
brew install font-ibm-plex-serif
brew install font-source-code-pro

## Softwares que não tem como ser instalados via script
#macOS: Davinci Resolve

#Limpar o que restou das instalações
brew autoremove
brew cleanup

#Remover o botão de play maldito no Finder
defaults write com.apple.finder QLInlinePreviewMinimumSupportedSize -int 99999
killall Finder

#Remover o popup de acentuação ao segurar uma tecla
defaults write -g ApplePressAndHoldEnabled -bool false
