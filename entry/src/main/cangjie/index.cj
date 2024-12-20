/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package ohos_app_cangjie_entry

import ohos.state_macro_manage.*

@Entry
@Component
class Index {
    func build() {
        Flex(FlexParams(direction: FlexDirection.Column)) {
            Text('Basic features')
                .width(100.percent)
                .height(60)
                .fontColor(0xffffff)
                .fontSize(30)
                .textAlign(TextAlign.Center)
                .margin(top: 10)
                .onClick({
                    event => Router.push(url: "BasicFeatures")
                })
            Text('Image display')
                .width(100.percent)
                .height(60)
                .fontColor(0xffffff)
                .fontSize(30)
                .textAlign(TextAlign.Center)
                .onClick({
                    event => Router.push(url: "ImageDisplay")
                })
            Text('Event handling')
                .width(100.percent)
                .height(60)
                .fontColor(0xffffff)
                .fontSize(30)
                .textAlign(TextAlign.Center)
                .onClick({
                    event => Router.push(url: "EventHandling")
                })
            Text('Advanced event handling')
                .width(100.percent)
                .height(60)
                .fontColor(0xffffff)
                .fontSize(30)
                .textAlign(TextAlign.Center)
                .onClick({
                    event => Router.push(url: "AdvancedEventHandling")
                })
            Text('Configuration')
                .width(100.percent)
                .height(60)
                .fontColor(0xffffff)
                .fontSize(30)
                .textAlign(TextAlign.Center)
                .onClick({
                    event => Router.push(url: "Configuration")
                })
        }.backgroundColor(0x000000)
    }
}
