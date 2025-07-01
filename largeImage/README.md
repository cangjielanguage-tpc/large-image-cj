<div align="center">
<h1>largeImage4cj</h1>
</div>

<p align="center">
<img alt="" src="https://img.shields.io/badge/release-v2.0.0-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/build-pass-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjc-v1.1.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/cjcov-90.3-brightgreen" style="display: inline-block;" />
<img alt="" src="https://img.shields.io/badge/project-open-brightgreen" style="display: inline-block;" />
</p>

## 介绍

largeImage4cj 是一个可以加载与执行缩放（放大和缩小）和滚动操作的图像，图像放大之后可以拖动查看

### 特性

1. 加载图像
2. 支持缩放、拖动查看大图

### 源码目录

```shell
├─AppScope
├─doc        # API文档和使用手册存放目录                   
├─entry      # 示例代码文件夹    
├─hvigor  # 构建工具目录              
├─largeImage    # largeImage 库文件夹                   
│  └─src
│      └─main
│          ├─cangjie    # 框架代码目录 
│          └─resources
├─README.md  # largeImage4cj 介绍及使用说明
```

- `AppScope` 全局资源存放目录和应用全局信息配置目录
- `doc` API文档和使用手册存放目录
- `entry` 工程模块 - 编译生成一个HAP
- `entry src` APP代码目录
- `entry src main` APP项目目录
- `entry src main cangjie` 仓颉代码目录
- `entry src main resources` 资源文件目录
- `largeImage` 工程模块 - 编译生成一个har包
- `largeImage src` 模块代码目录
- `largeImage src main` 模块项目目录
- `largeImage src main cangjie` 仓颉代码目录
- `largeImage src main resources` 资源文件目录
- `hvigor` 构建工具目录

### 接口说明

主要类和函数接口说明详见 [API](https://gitcode.com/Cangjie-TPC/large-image-cj/blob/develop/doc/feature_api.md)

## 使用说明

### 编译构建

1. 通过中心仓下载安装
      ```bash
      ohpm install @cangjie-tpc/largeImage
      ```

2. 通过module引入
   1. 克隆下载项目
   2. 将largeImage模块拷贝到应用项目下
   3. 修改自身应用 entry 下的 oh-package.json5 文件，在 dependencies 字段添加 "@cangjie-tpc/largeImage": "file:../largeImage"
      ```json
      {
         "name": "entry",
         "version": "1.0.0",
         "description": "Please describe the basic information.",
         "main": "",
         "author": "",
         "license": "",
        "dependencies": {
            "@cangjie-tpc/largeimage": "file:../largeImage"
        }
      }
      ```
   4. 修改自身应用 entry 下的 cjpm.toml 文件，在 [dependencies] 字段下添加 largeImage = {path = "${cangjie_tpc_largeimage}"}
      ```toml
      [dependencies]
        [dependencies.largeImage]
          path = "${cangjie_tpc_largeimage}"
      ```
   5. 在项目中使用 import largeImage.* 引用largeImage项目
      ```cangjie
      import largeImage.*
      ```
   6. 在测试项目时，若使用的是模拟器环境，请在 entry/build-profile.json5 文件的 "cangjieOptions": {} 添加 "abiFilters": ["x86_64"]，如果是真机环境，请将 ["x86_64"] 修改为 ["arm64-v8a"]

3. 把 largeImage4cj 作为三方库依赖引入
    1. 目标工程把 largeImage4cj 依赖库作为 git submodule 引入
    ```
    > cd $工程根目录
    > mkdir third-party
    > cd third-party
    > git submodule add "https://gitcode.com/Cangjie-TPC/largeimage4cj.git"
    ```
    2. 修改自身应用 entry 下的 cjpm.toml 文件，添加依赖
    ```toml
      [dependencies]
        [dependencies.largeImage]
          path = "${cangjie_tpc_largeimage}"
     ```
    3. 在项目中使用 largeImage 组件
       ```cangjie
       import largeImage.*
       ```

### 功能示例

```cangjie
@Entry
@Component
class BasicFeatures {
    @State
    var model: LargeImageModel = LargeImageModel()
    var swiperController: SwiperController = SwiperController()
    @State
    var index: UInt32 = 0

    func getData(): LargeImageModel {
        model.setImageResource(@r(app.media.sanmartino))
        return model
    }

    func build() {
        Stack(Alignment.Bottom) {
            LargeImage(model: getData())
            Column(5) {
                Swiper(swiperController) {
                    Row(5) {
                        Text(
                            "Use a two finger pinch to zoom in and out. The zoom is centred on the pinch gesture, and you can pan at the same time."
                        )
                            .width(100.percent)
                            .height(60)
                            .layoutWeight(1)
                            .fontColor(0xffffff)
                            .textAlign(TextAlign.Center)
                            .fontSize(16)
                        Image(@r(app.media.next))
                            .width(30)
                            .height(30)
                            .margin(top: 6, left: 10)
                            .onClick({
                                event => index = 1
                            })
                    }
                        .width(100.percent)
                        .height(60)
                        .backgroundColor(0x3d3d3d)
                    Row(5) {
                        Image(@r(app.media.previous))
                            .width(30)
                            .height(30)
                            .margin(top: 6)
                            .onClick({
                                event => index = 0
                            })
                        Text("Double tap and swipe up or down to zoom in or out. The zoom is centred where you tapped.")
                            .width(100.percent)
                            .height(60)
                            .layoutWeight(1)
                            .fontColor(0xffffff)
                            .textAlign(TextAlign.Center)
                            .fontSize(16)
                        Image(@r(app.media.next))
                            .width(30)
                            .height(30)
                            .margin(top: 6, left: 10)
                            .onClick({
                                event => index = 2
                            })
                    }
                        .width(100.percent)
                        .height(60)
                        .backgroundColor(0x3d3d3d)
                    Row(5) {
                        Image(@r(app.media.previous))
                            .width(30)
                            .height(30)
                            .margin(top: 6)
                            .onClick({
                                event => index = 1
                            })
                        Text("Use one finger to drag the image around.")
                            .width(100.percent)
                            .height(60)
                            .layoutWeight(1)
                            .fontColor(0xffffff)
                            .textAlign(TextAlign.Center)
                            .fontSize(16)
                        Image(@r(app.media.next))
                            .width(30)
                            .height(30)
                            .margin(top: 6, left: 10)
                            .onClick({
                                event => index = 3
                            })
                    }
                        .width(100.percent)
                        .height(60)
                        .backgroundColor(0x3d3d3d)

                    Row(5) {
                        Image(@r(app.media.previous))
                            .width(30)
                            .height(30)
                            .margin(top: 6)
                            .onClick({
                                event => index = 2
                            })
                        Text("If you drag quickly and let go, fling momentum keeps the image moving.")
                            .width(100.percent)
                            .height(60)
                            .layoutWeight(1)
                            .fontColor(0xffffff)
                            .textAlign(TextAlign.Center)
                            .fontSize(16)
                        Image(@r(app.media.next))
                            .width(30)
                            .height(30)
                            .margin(top: 6, left: 10)
                            .onClick({
                                event => index = 4
                            })
                    }
                        .width(100.percent)
                        .height(60)
                        .backgroundColor(0x3d3d3d)

                    Row(5) {
                        Image(@r(app.media.previous))
                            .width(30)
                            .height(30)
                            .margin(top: 6)
                            .onClick({
                                event => index = 3
                            })
                        Text("Double tap the image to zoom in to that spot. Double tap again to zoom out.")
                            .width(100.percent)
                            .height(60)
                            .layoutWeight(1)
                            .fontColor(0xffffff)
                            .textAlign(TextAlign.Center)
                            .fontSize(16)
                    }
                        .width(100.percent)
                        .height(60)
                        .backgroundColor(0x3d3d3d)
                }
                    .index(index)
                    .autoPlay(false)
                    .indicator(false)
                    .loop(false)
                    .duration(50)
                    .vertical(false)
                    .itemSpace(0)
                    .onChange({
                        index => AppLog.info(index.toString())
                    })
            }
                .height(60)
                .backgroundColor(0x3d3d3d)
                .align(Alignment.Bottom)
        }
    }
}
```

<p align="left">
<img src="https://raw.gitcode.com/Cangjie-TPC/large-image-cj/blobs/6a8968877850d542337506b856042ab7c69c4e03/basic.png" width="30%" >
</p>

## 约束与限制

在下述版本验证通过：

| 编号 | 依赖构建工具                                       | 版本号       |
|----|----------------------------------------------|-----------|
| 1  | **DevEco Studio**                            | 6.1.1.280 |
| 2  | **cjc**                                      | v1.1.3    |
| 3  | **DevEco Studio-Cangjie Plugin 6.1.1 Beta1** | 6.1.1.280 |
| 4  | **compatibility-sdk-6.1.1.280**              | 6.1.1.280 |

## 开源协议

本项目基于 [Apache License 2.0](https://gitcode.com/Cangjie-TPC/large-image-cj/blob/develop/largeImage/LICENSE) ，请自由的享受和参与开源。

## 参与贡献

欢迎给我们提交PR，欢迎给我们提交Issue，欢迎参与任何形式的贡献。