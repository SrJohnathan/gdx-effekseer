# LibGDX + Effekseer



Dedicated library for using Effekseer particle tools in libGDX

![Alt text](https://thumbs.gfycat.com/ThickDistinctDunnart-size_restricted.gif?raw=true "Title")


### outras libs
LibGDX Water (in development) https://github.com/SrJohnathan/libgdx-water



https://effekseer.github.io/en/

https://libgdx.badlogicgames.com/

### Supported platforms

Android,
Windows and
Linux



sourceCompatibility = 1.8

### Building from source

Requirements:

- JDK 17+ to run Gradle 9 (the published jars still target Java 8)
- [SWIG](https://www.swig.org/) 4.x (only to regenerate the JNI bindings)
- CMake 3.16+ and a C++17 compiler (Visual Studio 2022 on Windows; on Debian/Ubuntu: `sudo apt install build-essential cmake libgl-dev default-jdk-headless`)
- Android NDK r27+ (only for the Android natives; with the Android CLI: `android sdk install ndk/27.3.13750724`)

```bash
# The Effekseer C++ core is a git submodule
git submodule update --init cpp/Effekseer

# 1. Regenerate Java/JNI bindings from the Effekseer headers
#    (only needed when jni/*.i or the Effekseer submodule changes)
./gradlew runSwig

# 2. Build the desktop native library
#    Windows: cmake-build/cpp/Release/src.dll
#    Linux:   cmake-linux/cpp/libsrc.so
./gradlew buildLibs

# 3. Build the Android native libraries
#    arm64-v8a, armeabi-v7a, x86 and x86_64 -> cpp/libs/<abi>/libefk.so
#    (then packaged into gdx-effekseer-android/src/main/resources/<abi>/libefk.so)
./cpp/Build-android.sh    # or cpp\Build-android.bat on Windows
# or: ./gradlew buildAndroidLibs

# 4. Package and test the Java libraries
./gradlew clean build
```

Useful Gradle properties:

- `-PswigExe=/path/to/swig` (or the `SWIG` environment variable) selects a specific SWIG binary.
- `-PcmakeGenerator="Visual Studio 17 2022"` and `-PcmakeArch=x64` override the Windows CMake generator.

### Publishing with JitPack

JitPack builds the library directly from GitHub tags/releases. Push a tag (for example `2.3.0`) and create a GitHub Release; JitPack will build and serve it at `https://jitpack.io/#SrJohnathan/gdx-effekseer`.

JitPack runs the commands from `jitpack.yml` (`./gradlew build publishToMavenLocal -x test` with `openjdk17`). To verify locally:

```bash
./gradlew clean build publishToMavenLocal
```

The native binaries are committed in the module resources (`gdx-effekseer-desktop/src/main/resources` and `gdx-effekseer-android/src/main/resources`), so the JitPack build does not need SWIG, CMake or the Android NDK.

### Using with JitPack

Add the JitPack repository to your project (`build.gradle` or `settings.gradle`):

```groovy
repositories {
    mavenCentral()
    maven { url 'https://jitpack.io' }
}
```

### Core

[![JitPack](https://jitpack.io/v/SrJohnathan/gdx-effekseer.svg)](https://jitpack.io/#SrJohnathan/gdx-effekseer)

```groovy
api 'com.github.SrJohnathan.gdx-effekseer:gdx-effekseer:2.3.0'
```

### Desktop

```groovy
api 'com.github.SrJohnathan.gdx-effekseer:gdx-effekseer-desktop:2.3.0'
```

### Android

```groovy
natives 'com.github.SrJohnathan.gdx-effekseer:gdx-effekseer-android:2.3.0'
```

build.gradle :android

```groovy
task copyEffekseerNatives {
    doFirst {
        configurations.natives.copy().files.each { jar ->
                                                        // 2.3.0
            if (jar.name.endsWith("gdx-effekseer-android-2.3.0.jar")){

                zipTree(jar).files.each {file  ->
                    if( file.path.contains("arm64-v8a") ){
                        copy {
                            from file.path
                            into "${projectDir}/libs/arm64-v8a"
                            include "*.so"
                        }
                    }

                    if( file.path.contains("armeabi-v7a") ){
                        copy {
                            from file.path
                            into "${projectDir}/libs/armeabi-v7a"
                            include "*.so"
                        }
                    }
                    if( file.path.contains("x86") ){
                        copy {
                            from file.path
                            into "${projectDir}/libs/x86"
                            include "*.so"
                        }
                    }
                }
            }

        }
    }
}
```
run copyEffekseerNatives


### Starting

#### 3D Effects  perspectiveCamera

```java
// Effekseer start
EffekseerGdx.init()
        
AssetManager assetManager = new AssetManager(fileHandleResolver);

ModelBatch modelBatch = new ModelBatch();
RenderContext renderContext = modelBatch.getRenderContext();

// set Loader
assetManager.setLoader(EffekseerParticleSubAssetLoader.Result.class, null, new EffekseerParticleSubAssetLoader(fileHandleResolver));
assetManager.setLoader(EffekseerParticleAssetLoader.Result.class, null, new EffekseerParticleAssetLoader(fileHandleResolver));
    
PerspectiveCamera  perspectiveCamera = new PerspectiveCamera(67, 1280f, 720);

// Create a new manager for the particles
if (Gdx.app.type == Application.ApplicationType.Android) {
    manager = EffekseerManager(perspectiveCamera, EffekseerCore.TypeOpenGL.OPEN_GLES2, 600);
    --OR--
    manager = EffekseerManager(perspectiveCamera, EffekseerCore.TypeOpenGL.OPEN_GLES2, 600, renderContext);
}
else {
    manager = EffekseerManager(perspectiveCamera, EffekseerCore.TypeOpenGL.OPEN_GL2, 1000);
    --OR--
    manager = EffekseerManager(perspectiveCamera, EffekseerCore.TypeOpenGL.OPEN_GL2, 1000, renderContext);
}
// create a new particle
effekseer = new EffekseerParticle(manager);
effekseer.setMagnification(20f);
try {
    effekseer.syncLoad(assetManager, "data/tu.efk");
} catch (Exception e) {
    e.printStackTrace();
}

effekseer.play();
```

### Loading Effects
```java
effekseer = new EffekseerParticle(manager);

// Ideally use an AssetManager that implements DirectAssetAdder for faster loading such as the provided class: AssetManagerWithDirectAssetAdder
AssetManager assetManager = new AssetManagerWithDirectAssetAdder(fileHandleResolver);
-- OR --
AssetManager assetManager = new AssetManager(fileHandleResolver);

// Register the following asset loaders for the asset manager instance once before any loading is executed
assetManager.setLoader(EffekseerParticleSubAssetLoader.Result.class, null, new EffekseerParticleSubAssetLoader(fileHandleResolver));
assetManager.setLoader(EffekseerParticleAssetLoader.Result.class, null, new EffekseerParticleAssetLoader(fileHandleResolver));

// Pass in an instance of EffekseerIsMipMapEnabledDecider to override if an effect texture should use mimaps. By default all textures use mipmaps. 
new EffekseerParticleSubAssetLoader(fileHandleResolver, new EffekseerIsMipMapEnabledDecider() {
    @Override
    public void isMipMapEnabledForTextureFile() {
        ...
    }
});


// For immediate loading
effekseer.syncLoad(assetManager, "data/tu.efk", false);
// For asynchronous loading
effekseer.asyncLoad(assetManager, "data/tu.efk", false, new LoadedListener() {
    @Override
    public void onEffectLoaded() {
        ...
    }
});
```

#### Render function

``` java
@Override
public void render() {

    ...

    manager.draw(Gdx.graphics.getDeltaTime());
    --OR--
    manager.update(Gdx.graphics.getDeltaTime());
    
    // Can call this draw as many times as needed. For example one draw for post-processing and then the normal draw.
    manager.drawAfterUpdate();
} 
```

#### Dispose function

```java  
@Override
public void dispose() {
    // Dispose a single effect
    effekseerParticle.dispose();
    
    // Dispose entire manager
    manager.dispose();
} 
```

#### 2D Effects  orthographicCamera
```java
  OrthographicCamera  orthographicCamera = new OrthographicCamera(1280f,720f);
  EffekseerManager  manager = new EffekseerManager(orthographicCamera);
```

### Animation functions

```java
effekseer = new EffekseerParticle(manager);


try {
    effekseer.syncLoad("data/ring.efk",true);
} catch (Exception e) {
    e.printStackTrace();
}

effekseer.play();

// Following is a subset of the methods in EffekseerParticle

effekseer.play();
effekseer.pause();
effekseer.resume();
effekseer.stop();
effekseer.setOnAnimationComplete();

effekseer.setTranslation();
effekseer.translate();
effekseer.setRotation();
effekseer.roatate();
effekseer.setScale();
effekseer.scale();
effekseer.getTransform(); // For direct access for transformation

effekseer.getNodeCount();
effekseer.getRootNode();


        
```

```
// The following are the supported node classes for accessing/modification.

EffekseerNode // The base node class for all node classes below
EffekseerNodeRoot // The root node of an effect
EffekseerNodeSprite
EffekseerNodeRibbon
EffekseerNodeTrack
EffekseerNodeRing
EffekseerNodeModel
```

[![paypal](https://www.paypalobjects.com/en_US/i/btn/btn_donateCC_LG.gif)](https://www.paypal.com/cgi-bin/webscr?cmd=_s-xclick&hosted_button_id=ZESRVEEVLLCY6)

### Contributors:
* Antonio Johnathan       https://github.com/SrJohnathan
* Durswd                 https://github.com/durswd
* niraj-rayalla          https://github.com/niraj-rayalla

[![License](https://img.shields.io/badge/License-Apache%202.0-blue.svg)](https://opensource.org/licenses/Apache-2.0)
