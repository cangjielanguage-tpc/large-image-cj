/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
class BasicFeatures {
    @State
    var model: LargeImageModel = LargeImageModel()
    var swiperController: SwiperController = SwiperController()
    @State
    var index: UInt32 = 0

    func getData(): LargeImageModel {
        model.initMatrix()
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
