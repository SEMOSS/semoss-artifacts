. /opt/semoss-artifacts/artifacts/scripts/propValue.sh

if [ -z "${CHROOT_ENABLE}" ];
then echo "No defined chroot enabled"
else
put_prop /opt/semosshome/RDF_Map.prop CHROOT_ENABLE "$CHROOT_ENABLE"
fi

if [ -z "${CHROOT_DIR}" ];
then echo "No defined chroot dir"
else
put_prop /opt/semosshome/RDF_Map.prop CHROOT_DIR "$CHROOT_DIR"
fi

if [ -z "${CHROOT_SYMLINK_PATHS}" ];
then echo "No defined chroot symlink paths"
else
put_prop /opt/semosshome/RDF_Map.prop CHROOT_SYMLINK_PATHS "$CHROOT_SYMLINK_PATHS"
fi

if [ -z "${SANDBOX_MODE}" ] && [ -n "${CHROOT_SANDBOX_MODE}" ];
then SANDBOX_MODE="$CHROOT_SANDBOX_MODE"
fi

if [ -z "${SANDBOX_MODE}" ];
then echo "No defined sandbox mode"
else
put_prop /opt/semosshome/RDF_Map.prop SANDBOX_MODE "$SANDBOX_MODE"
fi

if [ -z "${SANDBOX_PATH}" ];
then echo "No defined sandbox path"
else
put_prop /opt/semosshome/RDF_Map.prop SANDBOX_PATH "$SANDBOX_PATH"
fi

# SANDBOX_IO_DIR is the old name of NAMESPACE_IO_DIR (namespace sandbox only); still accepted
if [ -z "${NAMESPACE_IO_DIR}" ] && [ -n "${SANDBOX_IO_DIR}" ];
then
echo "SANDBOX_IO_DIR is deprecated, use NAMESPACE_IO_DIR"
NAMESPACE_IO_DIR="$SANDBOX_IO_DIR"
fi

if [ -z "${NAMESPACE_IO_DIR}" ];
then echo "No defined namespace io dir"
else
put_prop /opt/semosshome/RDF_Map.prop NAMESPACE_IO_DIR "$NAMESPACE_IO_DIR"
fi

if [ -z "${NAMESPACE_ALLOW_NETWORK}" ];
then echo "No defined namespace allow network flag"
else
put_prop /opt/semosshome/RDF_Map.prop NAMESPACE_ALLOW_NETWORK "$NAMESPACE_ALLOW_NETWORK"
fi

if [ -z "${SANDBOX_ENV_ALLOWLIST}" ];
then echo "No defined sandbox env allowlist"
else
put_prop /opt/semosshome/RDF_Map.prop SANDBOX_ENV_ALLOWLIST "$SANDBOX_ENV_ALLOWLIST"
fi

if [ -z "${NAMESPACE_SCRUB_ENV}" ];
then echo "No defined namespace scrub env flag"
else
put_prop /opt/semosshome/RDF_Map.prop NAMESPACE_SCRUB_ENV "$NAMESPACE_SCRUB_ENV"
fi

if [ -z "${NAMESPACE_EXEC_FALLBACK}" ];
then echo "No defined namespace exec fallback"
else
put_prop /opt/semosshome/RDF_Map.prop NAMESPACE_EXEC_FALLBACK "$NAMESPACE_EXEC_FALLBACK"
fi

if [ -z "${PROJECT_REACTOR_SHARED_PACKAGES}" ];
then echo "No defined project reactor shared packages"
else
put_prop /opt/semosshome/RDF_Map.prop PROJECT_REACTOR_SHARED_PACKAGES "$PROJECT_REACTOR_SHARED_PACKAGES"
fi
