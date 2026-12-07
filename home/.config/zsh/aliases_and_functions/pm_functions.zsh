function determine_distro() {
  . /etc/os-release

  case " $ID $ID_LIKE " in
      *" debian "*|*" ubuntu "*) distro=debian ;;
      *" arch "*)                distro=arch ;;
      *" solus "*)               distro=solus ;;
      *" suse "*|*" opensuse"*)  distro=opensuse ;;
      *" fedora "*|*" rhel "*)   distro=fedora ;;
      *)                         distro=unknown ;;
  esac

  # debugging
  echo -e "Debugging:\ndistro:\t${distro}"
}

function opensuse_branch_detection() {
  . /etc/os-release

  case "$ID" in
      opensuse-tumbleweed) opensuse_branch=tumbleweed ;;
      opensuse-leap)      opensuse_branch=leap ;;
      *)                  opensuse_branch=unknown ;;
  esac
}



# covers update and upgrade
function assign_pm_vars_update() {
  # idea
  # update
  # upgrade
  # refresh_and_upgrade

  case $distro in

		arch)
      alias app_update="$pmanager -Syu"
      alias app_upgrade="$pmanager -Syu"
      alias app_refresh_and-upgrade="$pmanager -Syyu"
			;;
		debian)
      alias app_update="$pmanager update"
      alias app_upgrade="$pmanager upgrade"
      alias app_refresh_and-upgrade="$pmanager upgrade"
			;;
		fedora)
      alias app_update="$pmanager update"
      alias app_upgrade="$pmanager upgrade"
      alias app_refresh_and-upgrade="$pmanager refresh && $pmanager upgrade"
			;;

		opensuse)
      # come back to later
      opensuse_branch_detection

      [ opensuse_branch == "leap" ] app_update="$pmanager up" && \
        app_upgrade="$pmanager up"
      [ opensuse_branch == "tumbleweed" ] app_update="$pmanager dup" && \
        app_upgrade="$pmanager dup"

      app_refresh_and-upgrade="$pmanager refresh"
      ;;
		solus)
        # todo
        return
			;;

	esac
}

# handles search and install variables
function assign_pm_vars_search_install() {
  case $distro in
		arch) alias app_search="$pmanager -Ss" && alias app_install="$pmanager -S" ;;
		debian | fedora | opensuse | solus)
      alias app_search="$pmanager search" && alias app_install="$pmanager install -y"
      ;;
	esac
}


# meta_function ?
function assign_pm_vars() {
  # this needed?
  determine_distro

  # for the reasons of being the same on debian and ubuntu bases,
  # "debian" will be the label here

  case $distro in
    arch) pmanager="sudo pacman" ;;
    debian) pmanager="sudo apt" ;;
    fedora) pmanager="sudo dnf" ;;
    opensuse) pmanager="sudo zypper" ;;
    solus) pmanager="sudo eopkg" ;;
  esac

  assign_pm_vars_search_install

  assign_pm_vars_update
}

assign_pm_vars
