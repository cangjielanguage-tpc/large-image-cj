/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*
import ohos.prompt_action.*

@Entry
@Component
class EventHandling {
    @State
    var model: LargeImageModel = LargeImageModel()
    var swiperController: SwiperController = SwiperController()
    @State
    var index: UInt32 = 0

    func getData(): LargeImageModel {
        model.initMatrix()
        model.setImageResource(@r(app.media.sanmartino))
        let onSingleTapListener: CustomOnSingleTapListener2 = CustomOnSingleTapListener2()
        model.setSingleTapListener(onSingleTapListener)
        let onLongPressListener: CustomOnLongPressListener2 = CustomOnLongPressListener2()
        model.setLongPressListener(onLongPressListener)
        return model
    }

    func build() {
        Stack(Alignment.Bottom) {
            LargeImage(model: getData())
            Column(5) {
                Swiper(swiperController) {
                    Row(5) {
                        Text("Touch handling by the image view doesn\'t prevent normal events from working.")
                            .width(100.percent)
                            .height(60)
                            .layoutWeight(1)
                            .fontColor(0xffffff)
                            .fontSize(14)
                            .margin(left: 10)
                        Image(@r(app.media.next))
                            .width(30)
                            .height(30)
                            .margin(top: 6, left: 10, right: 10)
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
                        Text("This view has an OnClickListener. Tap once to activate the click.")
                            .width(260)
                            .height(60)
                            .fontColor(0xffffff)
                            .fontSize(14)
                            .margin(top: 6, left: 10, right: 10)
                        Image(@r(app.media.next))
                            .width(30)
                            .height(30)
                            .margin(top: 6, left: 10, right: 10)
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
                        Text("This view has an OnLongClickListener. Press and hold to activate it.")
                            .width(325)
                            .height(60)
                            .layoutWeight(1)
                            .fontColor(0xffffff)
                            .fontSize(14)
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

class CustomOnSingleTapListener2 <: OnSingleTapListener {
    public func onSingleTapConfirmed(event: ClickEvent): Unit {
        PromptAction.showToast(
            message: "clicked",
            duration: 2000
        )
    }
}

class CustomOnLongPressListener2 <: OnLongPressListener {
    public func onLongPress(event: GestureEvent): Unit {
        sleep(Duration.second / 600)
        PromptAction.showToast(
            message: "Long clicked",
            duration: 1000
        )
    }
}
