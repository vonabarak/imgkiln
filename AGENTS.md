# Imgkiln agent guide

Imgkiln runs image builds in disposable VMs. The VM provides the isolation
needed for a build and is the environment used to diagnose failures.

- Preserve guest state on failure or interruption. Do not unmount filesystems,
  remove temporary files or directories, roll back changes, or otherwise clean
  up the VM in error handlers. Leave the state available for investigation.
  Release process-local locks and restore caller process settings as needed.
- Use only the VM's main mount namespace. Do not create or enter a separate
  mount namespace. Build mounts must be visible from a regular VM login.
- Keep the state used by failed VMs intact across later builds, including any
  shared cache generation they still have mounted.
- Run `make format`, `make check`, and `make test` before handing off changes.
