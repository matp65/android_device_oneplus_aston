# AviumUI 17.2 for OnePlus 12R (aston)

This `AviumUI-17.2` tree targets OP5D35L1, project 23861. It uses [avium-17.2](https://github.com/AviumUI/android_manifests/tree/avium-17.2), the QPR2 kernel and HALs from `cnb-q2`, and the product `avium_aston`.

## Build

Start with a fresh checkout on an x86-64 Linux build host. The [kit](https://cnb.cool/oneclickvirt/android_local_manifests/-/tree/AviumUI-17.2) supplies the complete project list and stages the OplusParts and slider changes for AviumUI's LosHalShim during compilation.

```bash
git clone -b AviumUI-17.2 https://cnb.cool/oneclickvirt/android_local_manifests "$HOME/avium-17.2-manifests"
cd "$HOME/avium-17.2-manifests"
./build.sh aston
```

After sync, run `./build.sh aston --build-only` to rebuild. For a manual checkout with the same kit, apply its patch once from the Android source root before lunch.

```bash
git apply "$HOME/avium-17.2-manifests/patches/avium-17.2.patch"
source build/envsetup.sh
lunch avium_aston-cp4a-userdebug
m -j8 bacon
```

The default build is unofficial Vanilla. Find the OTA in `out/target/product/aston/AviumUI-17.2.*-aston-*.zip`. Only use firmware and OTAs intended for OP5D35L1.
