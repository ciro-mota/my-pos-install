# ------------------------------------------------------------------------------------------------------------- #
# -------------------------------------------------- HEADER --------------------------------------------------- #
## AUTHOR:
### 	Ciro Mota
## NAME:
### 	Makefile.
## DESCRIPTION:
###			Post installation script developed for Fedora.
### 		Based on my use of programs, settings and customizations.
## LICENSE:
###		  GPLv3. <https://github.com/ciro-mota/my-pos-install/blob/main/LICENSE>
## CHANGELOG:
### 		Last Edition 27/11/2026. <https://github.com/ciro-mota/my-pos-install/commits/main>

# ------------------------------------------------------------------------------------------------------------- #
# ------------------------------------------ VARIABLES AND REQUIREMENTS --------------------------------------- #
### Commom variables.
MAKEFLAGS += --no-print-directory
FEDORA_RELEASE = $(shell head /etc/fedora-release | sed 's/.* \([0-9]\+\) .*/\1/')
.SHELLFLAGS = -ec

### Dynamic repos and download links.
url_flathub = https://flathub.org/repo/flathub.flatpakrepo
url_fastfetch = https://github.com/ciro-mota/my-pos-install/raw/main/confs/fastfetch/config.jsonc
url_kitty= https://github.com/ciro-mota/my-pos-install/raw/main/confs/kitty/kitty.conf
url_micro = https://github.com/ciro-mota/my-pos-install/raw/main/confs/micro/settings.json
url_starship = https://github.com/ciro-mota/my-pos-install/raw/main/confs/starship/starship.toml
url_vim = https://github.com/ciro-mota/my-pos-install/raw/main/confs/vim/.vimrc
url_nano = https://github.com/ciro-mota/my-pos-install/raw/main/confs/nano/.nanorc
url_zsh_aliases = https://github.com/ciro-mota/my-pos-install/raw/main/confs/zsh/.zsh_aliases
url_ulauncher = https://github.com/ciro-mota/my-pos-install/raw/main/confs/ulauncher/transparent-adwaita.zip
url_fantasque = https://github.com/ryanoasis/nerd-fonts/raw/master/patched-fonts/FantasqueSansMono/Regular/FantasqueSansMNerdFontMono-Regular.ttf

### Installation and uninstallation packages.
apps_remover = cheese \
	gnome-abrt \
	gnome-boxes \
	gnome-clocks \
	gnome-connections \
	gnome-contacts \
	gnome-maps \
	gnome-software \
	gnome-text-editor \
	gnome-tour \
	libreoffice-* \
	mediawriter \
	nvidia-gpu-firmware \
	PackageKit \
	totem \
	rhythmbox \
	virtualbox-guest-additions-* \
	wine \
	wine-core \
	yelp

apps = adw-gtk3-theme \
	aha \
	android-tools \
	ansible \
	ansible-lint \
	argon2 \
	awscli \
	bat \
	btop \
	cabextract \
	chromium \
	containerd \
	codium \
	cowsay \
	dbus-send \
	distrobox \
	docker-buildkit \
	docker-compose \
	duf \
	fastfetch \
	ffmpegthumbnailer \
	file-roller \
	fortune-mod \
	gedit \
	gimp \
	gnome-tweaks \
	google-noto-emoji-fonts \
	goverlay \
	grepcidr \
	hadolint \
	heroic-games-launcher-bin \
	hplip \
	hp-scan \
	hugo \
	kitty \
	lact \
	libwebp \
	lolcat \
	lsd \
	mangohud \
	nautilus-open-any-terminal \
	nautilus-python \
	micro \
	mozilla-openh264 \
	opentofu \
	p7zip \
	pre-commit \
	qemu-system-x86 \
	transmission \
	ulauncher \
	unrar-free \
	vim-enhanced \
	xorg-x11-font-utils \
	xsane \
	zsh

flatpaks = be.alexandervanhee.gradia \
	cc.arduino.IDE2	\
	com.github.finefindus.eyedropper \
	com.github.GradienceTeam.Gradience \
	com.mattjakeman.ExtensionManager \
	com.valvesoftware.Steam \
	io.github.celluloid_player.Celluloid \
	net.lutris.Lutris \
	org.gtk.Gtk3theme.adw-gtk3-dark \
	org.libreoffice.LibreOffice \
	org.telegram.desktop \
	org.videolan.VLC

code_extensions = alankyshum.vscode-mcp-autostarter \
	anchoreinc.grype-vscode \
	eamodio.gitlens \
	emmanuelbeziat.vscode-great-icons \
	exiasr.hadolint \
	foxundermoon.shell-format \
	github.copilot-chat \
	hashicorp.terraform \
	iamhyc.overleaf-workshop \
	ms-python.black-formatter \
	ms-python.python \
	ms-vscode.cpptools \
	ms-vscode.vscode-serial-monitor \
	ritwickdey.liveserver \
	streetsidesoftware.code-spell-checker \
	streetsidesoftware.code-spell-checker-portuguese-brazilian \
	timonwong.shellcheck \
	upstash.context7-mcp \
	yzhang.markdown-all-in-one \
	zhuangtongfa.material-theme \
	zokugun.cron-tasks \
	zokugun.sync-settings

directory_downloads = $(HOME)/Downloads/apps

# ------------------------------------------------------------------------------------------------------------- #
# ------------------------------------------ APPLYING REQUIREMENTS -------------------------------------------- #
dnf-tweaks:								# Apply Tweaks to dnf.conf
	@echo -e "color=always" | sudo tee -a /etc/dnf/dnf.conf
	@echo -e "clean_requirements_on_remove=True" | sudo tee -a /etc/dnf/dnf.conf
	@echo -e "defaultyes=True" | sudo tee -a /etc/dnf/dnf.conf

app-remover:								# Uninstalling unnecessary packages.
	@sudo dnf remove -y $(apps_remover)

add-rpm-fusion:								# Adding RPM Fusion.
	@sudo dnf install https://download1.rpmfusion.org/free/fedora/rpmfusion-free-release-$(shell rpm -E %fedora).noarch.rpm \
	https://download1.rpmfusion.org/nonfree/fedora/rpmfusion-nonfree-release-$(shell rpm -E %fedora).noarch.rpm -y
	
add-nautilus-open-any-terminal:
	@sudo dnf copr enable monkeygold/nautilus-open-any-terminal

.ONESHELL:
add-vscodium-repo:							# Adding VSCodium repo.
	@sudo rpmkeys --import https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/-/raw/master/pub.gpg
	@printf "[gitlab.com_paulcarroty_vscodium_repo]\nname=download.vscodium.com\nbaseurl=https://download.vscodium.com/rpms/\nenabled=1\ngpgcheck=1\nrepo_gpgcheck=1\ngpgkey=https://gitlab.com/paulcarroty/vscodium-deb-rpm-repo/-/raw/master/pub.gpg\nmetadata_expire=1h\n" | sudo tee -a /etc/yum.repos.d/vscodium.repo

add-heroic-repo:							# Adding Heroic Games repo.
	@sudo dnf copr enable atim/heroic-games-launcher -y

install-lact-repo:							# Install LACT AMD GPU Tool.
	@sudo dnf copr enable ilyaz/LACT -y

add-flathub:								# Adding Flathub repo.
	@flatpak remote-add --if-not-exists flathub $(url_flathub)

update-repos:								# Updating system after adding new repos.
	@sudo dnf clean all
	@sudo dnf5 config-manager setopt fedora.metalink='https://mirrors.fedoraproject.org/metalink?repo=fedora-$releasever&arch=$basearch&country=us'
	@sudo dnf5 config-manager setopt updates.metalink='https://mirrors.fedoraproject.org/metalink?repo=updates-released-f$releasever&arch=$basearch&country=us'
	@sudo sed -r -i 's/^(metalink.*basearch)/\1\&country=US/' /usr/share/dnf5/repos.d/rpmfusion*
	@sudo dnf upgrade --refresh -y

# ------------------------------------------------------------------------------------------------------------- #
# ------------------------------------------------- EXECUTION ------------------------------------------------- #
app-install:								# Install of apps list.
	@sudo dnf install -y $(apps)

add-multimedia:								# Enabling multimedia support and install.
	@sudo dnf update @multimedia --setopt="install_weak_deps=False" --exclude=PackageKit-gstreamer-plugin -y
	@sudo dnf swap ffmpeg-free ffmpeg --allowerasing -y
	
install-amd-mesa:							# Install Mesa AMD components from rpmfusion.
	@sudo dnf install mesa-va-drivers-freeworld -y

install-qemu:								# Installing QEMU/Virt-Manager.
	@sudo dnf install @virtualization -y

install-flatpaks:							# Install of Flatpak apps.
	@sudo flatpak install flathub -y $(flatpaks)

install-codium-ex:							# Configuration and Install of Codium extensions.
	@if [ -d $(HOME)/.config/VSCodium/" ]; then \
		tee -a $(HOME)/.config/VSCodium/product.json << 'EOF'
		{
		"extensionsGallery": {
			"serviceUrl": "https://marketplace.visualstudio.com/_apis/public/gallery",
			"itemUrl": "https://marketplace.visualstudio.com/items",
			"cacheUrl": "https://vscode.blob.core.windows.net/gallery/index",
			"controlUrl": ""
			}
		}
		EOF
	else \
		mkdir -p $(HOME)/.config/VSCodium/
		tee -a $(HOME)/.config/VSCodium/product.json << 'EOF'
		{
		"extensionsGallery": {
			"serviceUrl": "https://marketplace.visualstudio.com/_apis/public/gallery",
			"itemUrl": "https://marketplace.visualstudio.com/items",
			"cacheUrl": "https://vscode.blob.core.windows.net/gallery/index",
			"controlUrl": ""
			}
		}
		EOF
	fi
	
	@for code_ext in $(code_extensions); do \
		codium --install-extension $$code_ext 2> /dev/null; \
	done

install-nvm:								# Install Node Version Manager.
	@curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/refs/heads/master/install.sh | bash
	@nvm install "$(nvm ls-remote | grep "Latest LTS" | sed -E 's/.*v([0-9]+\.[0-9]+\.[0-9]+).*/v\1/' | tail -1)"

# # ------------------------------------------------------------------------------------------------------------- #
# # -------------------------------------------------- POST-INSTALL --------------------------------------------- #
.ONESHELL:
install-ms-fonts:							# Install Microsoft Fonts.
	@sudo tee -a /tmp/msfonts.sh << 'EOF'
	#!/usr/bin/env bash
		(
		set -euo pipefail
		shopt -s nullglob

		workdir=$(mktemp -d)
		trap 'rm -rf -- "$workdir"' EXIT
		fontdir="$HOME/.local/share/fonts/microsoft-core"
		if [ -e "$fontdir" ] || [ -L "$fontdir" ]; then
			printf 'Keep the existing path; back it up before reinstalling: %s\n' "$fontdir"
			exit 1
		fi
		cd "$workdir"

		cat > corefonts.sha256 <<'EOF'
	0524fe42951adc3a7eb870e32f0920313c71f170c859b5f770d82b4ee111e970  andale32.exe
	85297a4d146e9c87ac6f74822734bdee5f4b2a722d7eaa584b7f2cbf76f478f6  arial32.exe
	a425f0ffb6a1a5ede5b979ed6177f4f4f4fdef6ae7c302a7b7720ef332fec0a8  arialb32.exe
	9c6df3feefde26d4e41d4a4fe5db2a89f9123a772594d7f59afd062625cd204e  comic32.exe
	bb511d861655dde879ae552eb86b134d6fae67cb58502e6ff73ec5d9151f3384  courie32.exe
	2c2c7dcda6606ea5cf08918fb7cd3f3359e9e84338dc690013f20cd42e930301  georgi32.exe
	6061ef3b7401d9642f5dfdb5f2b376aa14663f6275e60a51207ad4facf2fccfb  impact32.exe
	db56595ec6ef5d3de5c24994f001f03b2a13e37cee27bc25c58f6f43e8f807ab  times32.exe
	5a690d9bb8510be1b8b4fe49f1f2319651fe51bbe54775ddddd8ef0bd07fdac9  trebuc32.exe
	c1cb61255e363166794e47664e2f21af8e3a26cb6346eb8d2ae2fa85dd5aad96  verdan32.exe
	64595b5abc1080fba8610c5c34fab5863408e806aafe84653ca8575bed17d75a  webdin32.exe
	EOF
		cabinets=(andale32.exe arial32.exe arialb32.exe comic32.exe courie32.exe
				georgi32.exe impact32.exe times32.exe trebuc32.exe verdan32.exe webdin32.exe)
		for cabinet in "${cabinets[@]}"; do
			curl -fL -o "$cabinet" "https://downloads.sourceforge.net/project/corefonts/the%20fonts/final/$cabinet"
		done
		sha256sum -c corefonts.sha256

		extractdir="$workdir/fonts"
		mkdir -m 0755 -- "$extractdir"
		for cabinet in "${cabinets[@]}"; do
			cabdir="$workdir/${cabinet%.exe}"
			mkdir -- "$cabdir"
			cabextract -q -L -d "$cabdir" "$cabinet"
			find "$cabdir" -type f -iname '*.ttf' -exec install -m 0644 -t "$extractdir" -- {} +
		done
		fonts=("$extractdir"/*.ttf)
		if [ "${#fonts[@]}" -ne 30 ]; then
			printf 'Expected 30 classic Core fonts; found %s\n' "${#fonts[@]}"
			exit 1
		fi
		for fontfile in "${fonts[@]}"; do
			fc-scan "$fontfile" >/dev/null
		done

		mkdir -p -- "${fontdir%/*}"
		mkdir -m 0755 -- "$fontdir"
		install -m 0644 -- "${fonts[@]}" "$fontdir"/
		fc-cache -f "$fontdir"
	)
	EOF
	@chmod +x /tmp/msfonts.sh
	@sudo bash /tmp/msfonts.sh

## wiki.archlinux.org/title/improving_performance#Changing_I/O_scheduler
.ONESHELL:
apply-performance:							# Apply performance disk improvements.
	@sudo tee -a /etc/udev/rules.d/60-ioschedulers.rules << 'EOF'
	# Define o escalonador para NVMe
	ACTION=="add|change", KERNEL=="nvme[0-9]*", ATTR{queue/scheduler}="none"

	# Define o escalonador para SSD e eMMC
	ACTION=="add|change", KERNEL=="sd[a-z]|mmcblk[0-9]*", ATTR{queue/rotational}=="0", ATTR{queue/scheduler}="mq-deadline"

	# Define o escalonador para discos rotativos
	ACTION=="add|change", KERNEL=="sd[a-z]", ATTR{queue/rotational}=="1", ATTR{queue/scheduler}="bfq"
	EOF

## wiki.manjaro.org/index.php/Improve_Font_Rendering
## discussion.fedoraproject.org/t/fonts-in-gtk-4-apps-look-different-more-blurry/66778
.ONESHELL:
apply-font-fix:								# Apply font fixes.
	@if [ -d "$(HOME).config/gtk-4.0" ]; then \
		echo -e "gtk-hint-font-metrics=1" | tee -a $(HOME)/.config/gtk-4.0/settings.ini
	else \
		mkdir -p $(HOME)/.config/gtk-4.0
		echo -e "gtk-hint-font-metrics=1" | tee -a $(HOME)/.config/gtk-4.0/settings.ini
	fi

	@if [ -d "$(HOME)/.config/fontconfig" ]; then \
		tee -a $(HOME)/.config/fontconfig/fonts.conf << 'EOF'
		<?xml version="1.0"?>
		<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
		<fontconfig>
		<match target="font">
			<edit name="antialias" mode="assign">
			<bool>true</bool>
			</edit>
			<edit name="hinting" mode="assign">
			<bool>true</bool>
			</edit>
			<edit mode="assign" name="rgba">
			<const>rgb</const>
			</edit>
			<edit mode="assign" name="hintstyle">
			<const>hintslight</const>
			</edit>
			<edit mode="assign" name="lcdfilter">
			<const>lcddefault</const>
			</edit>
		</match>
		</fontconfig>
		EOF
	else \
		mkdir -p $(HOME)/.config/fontconfig;
		tee -a $(HOME)/.config/fontconfig/fonts.conf << 'EOF'
		<?xml version="1.0"?>
		<!DOCTYPE fontconfig SYSTEM "fonts.dtd">
		<fontconfig>
		<match target="font">
			<edit name="antialias" mode="assign">
			<bool>true</bool>
			</edit>
			<edit name="hinting" mode="assign">
			<bool>true</bool>
			</edit>
			<edit mode="assign" name="rgba">
			<const>rgb</const>
			</edit>
			<edit mode="assign" name="hintstyle">
			<const>hintslight</const>
			</edit>
			<edit mode="assign" name="lcdfilter">
			<const>lcddefault</const>
			</edit>
			  <alias>
			    <family>monospace</family>
			    <prefer>
			      <family>FantasqueSansM Nerd Font Mono</family>
			      <family>Noto Color Emoji</family>
			     </prefer>
			  </alias>
		</match>
		</fontconfig>
		EOF
	fi

## wiki.archlinux.org/title/sysctl#Virtual_memory
## wiki.archlinux.org/title/gaming#Game_environments
apply-settings-swap:						# Configuring for use of Swap/ZRAM and Games.
	@echo -e "# Less use of Swap" | sudo tee -a /usr/lib/sysctl.d/50-default.conf
	@echo -e "vm.swappiness=10" | sudo tee -a /usr/lib/sysctl.d/50-default.conf
	@echo -e "vm.vfs_cache_pressure=50" | sudo tee -a /usr/lib/sysctl.d/50-default.conf
	@echo -e "vm.dirty_ratio=6" | sudo tee -a /usr/lib/sysctl.d/50-default.conf
	@echo -e "vm.dirty_background_ratio=6" | sudo tee -a /usr/lib/sysctl.d/50-default.conf
	@sudo sed -i 's/1048576/2147483642/g' /usr/lib/sysctl.d/10-map-count.conf

apply-qemu-settings:						# Apply QEMU Settings.
	@sudo sed -i '/unix_sock_group/s/^#//g' /etc/libvirt/libvirtd.conf
	@sudo sed -i '/unix_sock_rw_perms/s/^#//g' /etc/libvirt/libvirtd.conf
	@sudo usermod -a -G libvirt $(shell whoami)
	@sudo systemctl start libvirtd
	@sudo systemctl enable libvirtd

apply-podman-settings:						# Disabling possibility of selecting other repositories for downloading container images.
	@sudo tee /etc/containers/registries.conf.d/50-search.conf << 'EOF'
	unqualified-search-registries = ["docker.io", "dhi.io"]
	EOF


apply-ansible-settings:						# Apply better output config
	@sudo tee -a /etc/ansible/ansible.cfg << 'EOF'
	[defaults]
	stdout_callback = community.general.yaml
	EOF
	@ansible-galaxy collection install community.docker

disable-services:							# Disabling unnecessary services.
	@sudo systemctl stop abrt-journal-core.service
	@sudo systemctl stop abrt-oops.service
	@sudo systemctl stop abrt-xorg.service
	@sudo systemctl stop abrtd.service
	@sudo systemctl disable abrt-oops.service
	@sudo systemctl disable abrt-journal-core.service
	@sudo systemctl disable abrt-xorg.service
	@sudo systemctl disable abrtd.service

disable-repos:								# Disabling unnecessary repos.
	@sudo dnf config-manager --set-disabled rpmfusion-nonfree-nvidia-driver
	@sudo dnf config-manager --set-disabled google-chrome
	@sudo dnf config-manager --set-disabled copr:copr.fedorainfracloud.org:phracek:PyCharm

new-hostname:								# Set new Hostname.
	@sudo hostnamectl set-hostname "tardis"

## wiki.archlinux.org/title/systemd/Timers
.ONESHELL:
apply-service-timer:						# Apply my service and timer for backups.
	@sudo tee /etc/systemd/user/mybackup.timer <<'EOF'
	[Unit]
	Description=My Job Backup

	[Timer]
	OnCalendar=Fri 15:00
	Persistent=true

	[Install]
	WantedBy=mybackup.target
	EOF
	
	@sudo tee /etc/systemd/user/mybackup.service <<'EOF'
	[Unit]
	Description=My Backup Job Service

	[Service]
	Type=simple
	ExecStart=/usr/local/bin/rsync_backup.sh
	Restart=on-failure

	[Install]
	WantedBy=default.target
	EOF
	
	@systemctl  enable --user mybackup.timer
	@systemctl  enable --user mybackup.service
	
.ONESHELL:
apply-icon-theme-settings:					# Installation of icons, themes, font and basic settings.
	@gsettings set org.gnome.desktop.interface gtk-theme 'adw-gtk3-dark' && gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'

	@icon (){

	wget -cqO- https://git.io/papirus-icon-theme-install | DESTDIR="$(HOME)/.local/share/icons" sh
	wget -cqO- https://git.io/papirus-folders-install | sh
	gsettings set org.gnome.desktop.interface icon-theme 'Papirus'
	papirus-folders -C bluegrey --theme Papirus
	rm $(HOME)/.local/share/icons/ePapirus-Dark -rf
	rm $(HOME)/.local/share/icons/ePapirus -rf
	rm $(HOME)/.local/share/icons/Papirus-Dark -rf
	rm $(HOME)/.local/share/icons/Papirus-Light -rf

	}
	
	@if [ -d "$(HOME)/.local/share/icons" ]; then \
		echo -e "Folder icon already exists.\n"; \
		echo -e "Installing..."; \
		icon; \
	else \
		mkdir -p $(HOME)/.local/share/icons; \
		echo -e "Installing..."; \
		icon; \
	fi

	@if [ -d "$(HOME)/.config/fastfetch" ]; then \
		curl -fsSL $(url_fastfetch) -o $(HOME)/.config/fastfetch/config.jsonc; \
	else \
		mkdir -p "$(HOME)/.config/fastfetch"; \
		curl -fsSL $(url_fastfetch) -o $(HOME)/.config/fastfetch/config.jsonc; \
	fi

	@if [ -d "$HOME"/.config/kitty ]
	then
		wget "$url_kitty" -P "$HOME"/.config/kitty
	else
		mkdir -p "$HOME"/.config/kitty
		wget "$url_kitty" -P "$HOME"/.config/kitty
	fi

	@if [ -d "$(HOME)/.config/micro" ]; then \
		curl -fsSL $(url_micro) -o $(HOME)/.config/micro/settings.json; \
	else \
		mkdir -p "$(HOME)/.config/micro"; \
		curl -fsSL $(url_micro) -o $(HOME)/.config/micro/settings.json; \
	fi

	@if [ -d "$(HOME)/.config/ulauncher/user-themes" ]; then \
		curl -fsSL $(url_ulauncher) -o $(HOME)/.config/ulauncher/user-themes/transparent-adwaita.zip; \
		unzip -qq /tmp/transparent-adwaita.zip; \
	else \
		mkdir -p "$(HOME)/.config/ulauncher/user-themes; \
		curl -fsSL $(url_ulauncher) -o $(HOME)/.config/ulauncher/user-themes/transparent-adwaita.zip; \
		unzip -qq /tmp/transparent-adwaita.zip; \
	fi
	
	@func_font() {

	curl -fsSL https://api.github.com/repos/ryanoasis/nerd-fonts/releases/latest \
	| grep "browser_download_url.*FantasqueSansMono.zip" \
	| cut -d : -f 2,3 \
	| tail -1 \
	| tr -d \" \
	| xargs wget -q -P /tmp/ \
	&& unzip -qq /tmp/FantasqueSansMono.zip

	curl -fsSL https://api.github.com/repos/canonical/Ubuntu-Sans-fonts/releases/latest \
		| grep "browser_download_url.*.zip" \
		| cut -d : -f 2,3 \
		| tail -1 \
		| tr -d \" \
		| xargs wget -O /tmp/ubuntu.zip -q -P /tmp/ \
	&& unzip -qq /tmp/ubuntu.zip

	cp -a /tmp/UbuntuSans-fonts-*/ttf/*.ttf "$HOME"/.local/share/fonts
	cp -a /tmp/FantasqueSansMNerdFont*.ttf "$HOME"/.local/share/fonts
	sudo fc-cache -f -v >/dev/null
	lpf update

	}

	@if [ -d "$HOME"/.local/share/fonts ]
	then
		func_font
	else
		mkdir -p "$HOME"/.local/share/fonts
		func_font
	fi

	@sudo flatpak override --filesystem="xdg-data/themes:ro"
	@sudo flatpak override --filesystem="xdg-data/icons:ro"
	@gsettings set org.gnome.desktop.default-applications.terminal exec terminator
	@gsettings set org.gnome.desktop.wm.preferences button-layout 'appmenu:minimize,maximize,close'
	@gsettings set org.gnome.shell favorite-apps "['org.gnome.Nautilus.desktop', 'firefox.desktop', 'chromium-browser.desktop', 'codium.desktop']"
	@gsettings set org.gnome.desktop.interface font-name 'Ubuntu 11' 
	@gsettings set org.gnome.desktop.interface monospace-font-name 'Ubuntu Mono 13'
	@gsettings set org.gnome.SessionManager logout-prompt false

	@curl -fLo ~/.vim/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim

finish-clenaning:							# Finishing and cleaning.
	@sudo dnf autoremove -y
	@sudo systemctl enable --now lactd
	@sudo rm $(directory_downloads)/ -rf
	@sudo systemctl daemon-reload

apply-requirements:							# Apply requirements section in the system if the distro is correct.
	@if [ $(FEDORA_RELEASE) = 45 ]; then \
		echo ""; \
		echo -e "\e[32;1mCorrect distro. Continuing with the script...\e[m"; \
		echo ""; \
		$(MAKE) dnf-tweaks; \
		$(MAKE) app-remover; \
		$(MAKE) add-rpm-fusion; \
		$(MAKE) add-nautilus-open-any-terminal; \
		$(MAKE) add-vscodium-repo; \
		$(MAKE) add-heroic-repo; \
		$(MAKE) add-flathub; \
		$(MAKE) update-repos; \
	else \
		echo -e "\e[31;1mDistro not approved for use with this script.\e[m"; \
		exit 1; \
	fi
	
apply-execution:							# Apply execution section in the system if the distro is correct.
	@if [ $(FEDORA_RELEASE) = 45 ]; then \
		echo ""; \
		echo -e "\e[32;1mCorrect distro. Continuing with the script...\e[m"; \
		echo ""; \
		$(MAKE) app-install; \
		$(MAKE) add-multimedia; \
		$(MAKE) install-amd-mesa; \
		$(MAKE) install-qemu; \
		$(MAKE) install-flatpaks; \
		$(MAKE) install-codium-ex; \
		$(MAKE) install-lact-repo; \
		$(MAKE) install-nvm; \
	else \
		echo -e "\e[31;1mDistro not approved for use with this script.\e[m"; \
		exit 1; \
	fi
	
apply-post-install:							# Apply post-install section in the system if the distro is correct.
	@if [ $(FEDORA_RELEASE) = 45 ]; then \
		echo ""; \
		echo -e "\e[32;1mCorrect distro. Continuing with the script...\e[m"; \
		echo ""; \
		$(MAKE) install-ms-fonts; \
		$(MAKE) apply-performance; \
		$(MAKE) apply-font-fix; \
		$(MAKE) apply-settings-swap; \
		$(MAKE) apply-qemu-settings; \
		$(MAKE) apply-podman-settings; \
		$(MAKE) apply-ansible-settings; \
		$(MAKE) disable-services; \
		$(MAKE) disable-repos; \
		$(MAKE) new-hostname; \
		$(MAKE) apply-service-timer \
		$(MAKE) apply-icon-theme-settings; \
		$(MAKE) finish-clenaning; \
	else \
		echo -e "\e[31;1mDistro not approved for use with this script.\e[m"; \
		exit 1; \
	fi
	
apply-all:									# Apply all sections in the system if the distro is correct.
	@if [ $(FEDORA_RELEASE) = 45 ]; then \
		echo ""; \
		echo -e "\e[32;1mCorrect distro. Continuing with the script...\e[m"; \
		echo ""; \
		$(MAKE) dnf-tweaks; \
		$(MAKE) app-remover; \
		$(MAKE) add-rpm-fusion; \
		$(MAKE) add-nautilus-open-any-terminal; \
		$(MAKE) add-vscodium-repo; \
		$(MAKE) add-heroic-repo; \
		$(MAKE) add-flathub; \
		$(MAKE) update-repos; \
		$(MAKE) app-install; \
		$(MAKE) add-multimedia; \
		$(MAKE) install-amd-mesa; \
		$(MAKE) install-qemu; \
		$(MAKE) install-flatpaks; \
		$(MAKE) install-codium-ex; \
		$(MAKE) install-lact-repo; \
		$(MAKE) install-nvm; \
		$(MAKE) install-ms-fonts; \
		$(MAKE) apply-performance; \
		$(MAKE) apply-font-fix; \
		$(MAKE) apply-settings-swap; \
		$(MAKE) apply-qemu-settings; \
		$(MAKE) apply-podman-settings; \
		$(MAKE) apply-ansible-settings; \
		$(MAKE) disable-services; \
		$(MAKE) disable-repos; \
		$(MAKE) new-hostname; \
		$(MAKE) apply-service-timer \
		$(MAKE) apply-icon-theme-settings; \
		$(MAKE) finish-clenaning; \
	else \
		echo -e "\e[31;1mDistro not approved for use with this script.\e[m"; \
		exit 1; \
	fi

help:										# Show list of available commands and your descriptions.
	@grep -E '^[a-zA-Z0-9 -]+:.*#'  Makefile | sort | while read -r l; do printf "\033[1;32m$$(echo $$l | cut -f 1 -d':')\033[00m:$$(echo $$l | cut -f 2- -d'#')\n"; done
