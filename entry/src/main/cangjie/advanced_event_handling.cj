/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.prompt_action.*

@Entry
@Component
class AdvancedEventHandling {
    @State
    var model: LargeImageModel = LargeImageModel()
    var swiperController: SwiperController = SwiperController()
    @State
    var index: UInt32 = 0

    func getData(): LargeImageModel {
        model.initMatrix()
        model.setImageResource(@r(app.media.sanmartino))
        model.setZoomEnabled(false)
        let onSingleTapListener: CustomOnSingleTapListener = CustomOnSingleTapListener(model)
        model.setSingleTapListener(onSingleTapListener)
        let onLongPressListener: CustomOnLongPressListener = CustomOnLongPressListener(model)
        model.setLongPressListener(onLongPressListener)
        let onDoubleTapListener: CustomOnDoubleTapListener = CustomOnDoubleTapListener(model)
        model.setDoubleTapListener(onDoubleTapListener)
        return model
    }

    func build() {
        Stack(Alignment.Bottom) {
            LargeImage(model: getData())
            Column(5) {
                Swiper(swiperController) {
                    Row(5) {
                        Text(
                            "Some gestures can be overridden with your own GestureDetector without affecting the image view. This allows you to get the coordinates of the event."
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
                        Text("onSingleTapConfirmed has been overridden. Tap the image to see coordinates.")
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
                        Text(
                            "onDoubleTap has been overridden. Tap the image to see coordinates. This overrides the default zoom in behaviour."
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
                        Text("onLongPress has been overridden. Press and hold the image")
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
                        Text(
                            "You can override any event you want, but customising swipe,fling and zoom gestures will stop the view working normally."
                        )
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

class CustomOnSingleTapListener <: OnSingleTapListener {
    var model: LargeImageModel = LargeImageModel()

    init(model: LargeImageModel) {
        this.model = model
    }

    public func onSingleTapConfirmed(event: ClickEvent): Unit {
        PromptAction.showToast(
            message: " Single tap: ${model.viewToSourceX(Float32(event.x))}, ${model.viewToSourceY(Float32(event.y))}",
            duration: 2000
        )
        AppLog.info("LargeImage Width ${model.getLoadedImageWidth()}")
        AppLog.info("LargeImage Height ${model.getLoadedImageHeight()}")
    }
}

class CustomOnLongPressListener <: OnLongPressListener {
    var model: LargeImageModel = LargeImageModel()

    init(model: LargeImageModel) {
        this.model = model
    }

    public func onLongPress(event: GestureEvent): Unit {
        let fingerInfo: ArrayList<FingerInfo> = event.fingerList
        if (fingerInfo.size > 0) {
            PromptAction.showToast(
                message: "Long press ${model.viewToSourceX(Float32(fingerInfo[0].globalX))}, ${model.viewToSourceY(Float32(fingerInfo[0].globalY))}",
                duration: 2000
            )
        }
    }
}

class CustomOnDoubleTapListener <: OnDoubleTapListener {
    var model: LargeImageModel = LargeImageModel()

    init(model: LargeImageModel) {
        this.model = model
    }

    public func onDoubleTap(event: GestureEvent): Unit {
        let fingerInfo: ArrayList<FingerInfo> = event.fingerList
        if (fingerInfo.size > 0) {
            PromptAction.showToast(
                message: "Double tap ${model.viewToSourceX(Float32(fingerInfo[0].globalX))}, ${model.viewToSourceY(Float32(fingerInfo[0].globalY))}",
                duration: 1000
            )
        }
    }
}
