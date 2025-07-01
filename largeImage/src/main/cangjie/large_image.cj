package largeImage

import ohos.base.*
import ohos.component.*
import ohos.state_macro_manage.*
import ohos.state_manage.*
import kit.UIKit.*
import std.collection.ArrayList
import std.math.*
import ohos.resource_manager.__GenerateResource__

@Component
public class LargeImage {
    @State
    var model: LargeImageModel = LargeImageModel()
    @State
    var currentScale: Float32 = 0.0

    func handleImageComplete(event: CJImageComplete): Unit {
        model.sWidth = Float32(event.width)
        model.sHeight = Float32(event.height)
        model.componentWidth = Float32(event.componentWidth)
        model.componentHeight = Float32(event.componentHeight)
        model.readySent = true
        model.imageLoadedSent = true
        if (let Some(v) <- model.onImageEventListener) {
            v.onImageLoaded()
        }
    }

    func handleImageError(error: CJImageError) {
        model.readySent = false
        if (let Some(v) <- model.onImageEventListener) {
            v.onImageLoadError()
        }
    }

    func handlePan(event: GestureEvent, isEnd: Bool) {
        var distanceX: Float32 = model.startOffsetX + Float32(event.offsetX)
        var distanceY: Float32 = model.startOffsetY + Float32(event.offsetY)
        if (model.panLimit == PanLimit.PAN_LIMIT_INSIDE) {
            var currentScale: Float32 = if (event.scale == 1.0) {
                model.getMaxScale()
            } else {
                model.baseScale * Float32(event.scale)
            }
            let maxX: Float32 = (model.componentWidth / model.multiple) * currentScale * (model.sHeight / model.sWidth)
            let maxY: Float32 = maxX * model.multiple2
            if (distanceX > 0.0 && distanceX > maxX) { distanceX = maxX }
            if (distanceX < 0.0 && abs(distanceX) > maxX) { distanceX = -maxX }
            if (distanceY > 0.0 && distanceY > maxY) { distanceY = maxY }
            if (distanceY < 0.0 && abs(distanceY) > maxY) { distanceY = -maxY }
        } else if (model.panLimit == PanLimit.PAN_LIMIT_OUTSIDE) {
            let maxX: Float32 = model.componentWidth * 2.0 / (model.scale - 1.0)
            let maxY: Float32 = model.componentHeight / (model.scale - 1.0)
            if (distanceX > 0.0 && distanceX > maxX) { distanceX = maxX }
            if (distanceX < 0.0 && abs(distanceX) > maxX) { distanceX = -maxX }
            if (distanceY > 0.0 && distanceY > maxY) { distanceY = maxY }
            if (distanceY < 0.0 && abs(distanceY) > maxY) { distanceY = -maxY }
        } else {
            let maxX: Float32 = (model.componentWidth + model.componentWidth / 2.0) / (model.scale - 1.0)
            let maxY: Float32 = model.screenDensity * 3.0 / 4.0
            if (distanceX > 0.0 && distanceX > maxX) { distanceX = maxX }
            if (distanceX < 0.0 && abs(distanceX) > maxX) { distanceX = -maxX }
            if (distanceY > 0.0 && distanceY > maxY) { distanceY = maxY }
            if (distanceY < 0.0 && abs(distanceY) > maxY) { distanceY = -maxY }
        }
        if (isEnd) {
            // 手势结束时更新起始偏移
            model.startOffsetX = distanceX
            model.startOffsetY = distanceY
        } else {
            // 手势更新时更新实时偏移
            model.offsetX = distanceX
            model.offsetY = distanceY
            model.updateMatrix()
        }
    }

    public func zoomTo(scale: Float32, durationMs: Int32): Unit {
        if (scale > model.getMaxScale()) {
            currentScale = model.getMaxScale()
        } else if (scale < model.getMinScale()) {
            currentScale = model.getMinScale()
        } else {
            currentScale = scale
        }
        animateTo(
            AnimateParam(
                duration: durationMs,
                tempo: 0.5,
                curve: Curve.EaseInOut,
                delay: 0,
                iterations: 1,
                playMode: PlayMode.Normal,
                onFinish: {
                    =>
                }
            ),
            {
                =>
                model.scale = currentScale
                model.updateMatrix()
            }
        )
    }

    protected override func aboutToAppear(): Unit {
        model.matrix.rotate(RotateOption(x: 0.0, y: 0.0, z: 1.0, angle: model.orientation))
                    .translate(TranslateOption(x: 0.0, y: 0.0))
                    .scale(ScaleOption(x: model.scale, y: model.scale, centerX: model.touchCenterX, centerY: model.touchCenterY))
    }

    func build() {
        Flex(FlexParams(direction: FlexDirection.Column, alignItems: ItemAlign.Center, justifyContent: FlexAlign.Center)
        ) {
            if (!model
                .strSrc
                .isEmpty()) {
                Image(model.strSrc)
                    .alt(model.previewImageStr)
                    .objectFit(ImageFit.Contain)
                    .transform(model.matrix)
                    .onComplete(
                        {
                            event => handleImageComplete(event)
                        }
                    )
                    .onError(
                        {
                            error => handleImageError(error)
                        }
                    )
            } else if (let Some(v) <- model.resourceSrc) {
                if (let Some(j) <- model.previewImageResource) {
                    Image(v)
                        .alt(j)
                        .objectFit(ImageFit.Contain)
                        .transform(model.matrix)
                        .onComplete(
                            {
                                event => handleImageComplete(event)
                            }
                        )
                        .onError(
                            {
                                error => handleImageError(error)
                            }
                        )
                } else {
                    Image(v)
                        .objectFit(ImageFit.Contain)
                        .transform(model.matrix)
                        .onComplete(
                            {
                                event => handleImageComplete(event)
                            }
                        )
                        .onError(
                            {
                                error => handleImageError(error)
                            }
                        )
                }
            } else if (let Some(j) <- model.pixelSrc) {
                if (let Some(p) <- model.previewImagePixelMap) {
                    Image(j)
                        .alt(p)
                        .objectFit(ImageFit.Contain)
                        .transform(model.matrix)
                        .onComplete(
                            {
                                event => handleImageComplete(event)
                            }
                        )
                        .onError(
                            {
                                error => handleImageError(error)
                            }
                        )
                } else {
                    Image(j)
                        .objectFit(ImageFit.Contain)
                        .transform(model.matrix)
                        .onComplete(
                            {
                                event => handleImageComplete(event)
                            }
                        )
                        .onError(
                            {
                                error => handleImageError(error)
                            }
                        )
                }
            } else {
                Image(@r(app.media.fail))
                    .width(100.percent)
                    .height(100.percent)
                    .objectFit(ImageFit.Contain)
            }
        }
            .priorityGesture(
                TapGesture(count: 2, fingers: 1).onAction(
                    {
                        event => if (model.zoomEnabled) {
                            if (model.scale != model.getMinScale()) {
                                model.scale = model.getMinScale()
                                model.resetScaleAndCenter()
                                model.isZooming = false
                            } else {
                                model.isZooming = true
                                if (model.quickScaleEnabled) {
                                    zoomTo(model.maxScale, model.doubleTapZoomDuration)
                                } else {
                                    let fingerInfo: ArrayList<FingerInfo> = event.fingerList
                                    if (fingerInfo.size > 0) {
                                        var imageIndex = -1
                                        for (i in 0..fingerInfo.size) {
                                            imageIndex = i
                                            break
                                        }
                                        if (imageIndex != -1) {
                                            model.setDoubleScale(fingerInfo[imageIndex].localX,
                                                fingerInfo[imageIndex].localY)
                                        }
                                    }
                                }
                            }
                            if (let Some(v) <- model.onStateChangedListener) {
                                v.onScaleChanged(model.scale)
                            }
                        } else {
                            if (let Some(v) <- model.doubleTapListener) {
                                v.onDoubleTap(event)
                            }
                        }
                    }))
            .gesture(
                GestureGroup(
                    GestureMode.Parallel,
                    [
                        LongPressGesture(repeat: true)
                            .onAction({
                                event => if (let Some(v) <- model.longPressListener) {
                                    v.onLongPress(event)
                                }
                            })
                            .onActionEnd({event =>}),
                        PanGesture()
                            .onActionStart({event =>})
                            .onActionUpdate(
                                {
                                    event => if (model.canScroll() && model.panEnabled) {
                                        handlePan(event, false)
                                    }
                                })
                            .onActionEnd(
                                {
                                    event =>
                                        handlePan(event, true)
                                }
                            ),
                        PinchGesture(fingers: 2)
                            .onActionStart({
                                event => model.baseScale = model.scale
                            })
                            .onActionUpdate(
                                {
                                    event =>
                                    if (!model.zoomEnabled) {
                                        return
                                    }
                                    if (model.quickScaleEnabled) {
                                        zoomTo(Float32(event.scale), 0)
                                    } else {
                                        let currentScale: Float32 = model.baseScale * Float32(event.scale)
                                        if (currentScale > model.getMaxScale()) {
                                            model.scale = model.getMaxScale()
                                        } else if (currentScale < model.getMinScale()) {
                                            model.scale = model.getMinScale()
                                        } else {
                                            model.scale = currentScale
                                        }
                                        model.updateMatrix()
                                    }
                                    model.isZooming = model.canScroll()
                                }
                            )
                            .onActionEnd(
                                {
                                    event =>
                                    model.baseScale = model.scale
                                    if (let Some(v) <- model.onStateChangedListener) {
                                        v.onScaleChanged(model.scale)
                                    }
                                }
                            )
                    ]
                ).onCancel({
                    => AppLog.info('Parallel gesture canceled')
                }))
            .onClick({
                event => if (let Some(v) <- model.singleTapListener) {
                    v.onSingleTapConfirmed(event)
                }
            })
            .backgroundColor(model.tileBgColor)
    }
}