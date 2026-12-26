# Evolution X for OnePlus 12R (aston)

This cnb device tree targets OP5D35L1, project 23861. It is based on [OnePlus12R-development seventeen](https://github.com/OnePlus12R-development/android_device_oneplus_aston/tree/seventeen).

From a clean, synced Evolution X `cnb` checkout with Git LFS enabled, run:

~~~bash
mkdir -p .repo/local_manifests
cat > .repo/local_manifests/aston.xml <<'XML'
<manifest>
  <project path="device/oneplus/aston" name="matp65/android_device_oneplus_aston" remote="github-non-los" revision="refs/heads/cnb" />
</manifest>
XML
repo sync device/oneplus/aston
vendor/lineage/build/tools/roomservice.py lineage_aston true
source build/envsetup.sh
lunch lineage_aston-cp2a-userdebug
m evolution
~~~
