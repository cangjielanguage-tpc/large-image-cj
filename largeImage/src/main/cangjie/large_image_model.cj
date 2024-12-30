/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package largeImage

import ohos.image.PixelMap
import ohos.resource_manager.*
import ohos.matrix4.*
import ohos.base.*
import ohos.component.*
import ohos.state_macro_manage.*
import ohos.state_manage.*
import ohos.display.getDefaultDisplaySync
import std.math.*

@Observed
public class LargeImageModel {
    /** Don't allow the image to be panned off screen. As much of the image as possible is always displayed, centered in the view when it is smaller. This is the best option for galleries. */
    public let PAN_LIMIT_INSIDE: Float32 = 1.0
    /** Allows the image to be panned until it is just off screen, but no further. The edge of the image will stop when it is flush with the screen edge. */
    public let PAN_LIMIT_OUTSIDE: Float32 = 2.0
    /** Allows the image to be panned until a corner reaches the center of the screen but no further. Useful when you want to pan any spot on the image to the exact center of the screen. */
    public let PAN_LIMIT_CENTER: Float32 = 3.0
    @Publish
    var strSrc: String = ""
    @Publish
    var resourceSrc: ?AppResource = Option<AppResource>.None
    @Publish
    var pixelSrc: ?PixelMap = Option<PixelMap>.None
    @Publish
    var previewImageStr: String = ""
    @Publish
    var previewImageResource: ?AppResource = Option<AppResource>.None
    @Publish
    var previewImagePixelMap: ?PixelMap = Option<PixelMap>.None
    @Publish
    var sWidth: Float32 = 0.0
    @Publish
    var sHeight: Float32 = 0.0
    @Publish
    var componentWidth: Float32 = 0.0
    @Publish
    var componentHeight: Float32 = 0.0
    @Publish
    public var scale: Float32 = 1.0
    @Publish
    public var baseScale: Float32 = 1.0
    @Publish
    public var touchCenterX: Float32 = 0.0
    @Publish
    public var touchCenterY: Float32 = 0.0
    @Publish
    var offsetX: Float32 = 0.0
    @Publish
    var offsetY: Float32 = 0.0
    @Publish
    var startOffsetX: Float32 = 0.0
    @Publish
    var startOffsetY: Float32 = 0.0
    @Publish
    var maxScale: Float32 = 4.0
    @Publish
    var doubleTapZoomScale: Float32 = 1.0
    @Publish
    var minScale: Float32 = 1.0
    @Publish
    var quickScaleEnabled: Bool = false
    @Publish
    var panEnabled: Bool = true
    @Publish
    var zoomEnabled: Bool = true
    @Publish
    var doubleEnabled: Bool = true
    @Publish
    var orientation: Float32 = 0.0
    @Publish
    var tileBgColor: UInt32 = 0x000000
    @Publish
    var readySent: Bool = false
    @Publish
    var doubleTapZoomDuration: Int32 = 0
    @Publish
    var multiple: Float32 = 6.0
    @Publish
    var multiple2: Float32 = 0.6
    @Publish
    var imageLoadedSent: Bool = false
    @Publish
    var isZooming: Bool = false
    @Publish
    var doubleTapListener: ?OnDoubleTapListener = Option<OnDoubleTapListener>.None
    @Publish
    var singleTapListener: ?OnSingleTapListener = Option<OnSingleTapListener>.None
    @Publish
    var longPressListener: ?OnLongPressListener = Option<OnLongPressListener>.None
    @Publish
    var onImageEventListener: ?OnImageEventListener = Option<OnImageEventListener>.None
    @Publish
    var onStateChangedListener: ?OnStateChangedListener = Option<OnStateChangedListener>.None
    @Publish
    var preferredBitmapConfig: Config = Config.ALPHA_8
    @Publish
    var panLimit: Float32 = 1.0
    @Publish
    var scaledDensity: Float32 = 0.0
    @Publish
    var screenDensity: Float32 = 0.0
    @Publish
    var matrix: Matrix4Transit = Matrix4.identity()

    public func initMatrix(): Unit {
        matrix
            .rotate(
                RotateOption(
                    x: 0.0,
                    y: 0.0,
                    z: 1.0,
                    angle: orientation
                )
            )
            .translate(TranslateOption(x: 0.0, y: 0.0))
            .scale(ScaleOption(x: scale, y: scale, centerX: touchCenterX, centerY: touchCenterY))
    }

    public func setImageURI(src: String): LargeImageModel {
        strSrc = src
        getScreen()
        return this
    }

    public func setImageResource(src: AppResource): LargeImageModel {
        resourceSrc = src
        getScreen()
        return this
    }

    private func getScreen(): Unit {
        scaledDensity = getDefaultDisplaySync().scaledDensity
    }

    public func setScale(sca: Float32): LargeImageModel {
        scale = sca
        return this
    }

    public func getScale(): Float32 {
        return scale
    }

    public func setMaxScale(maxScale: Float32): LargeImageModel {
        this.maxScale = maxScale
        return this
    }

    private func setMinScale(minScale: Float32): LargeImageModel {
        this.minScale = minScale
        return this
    }

    public func setQuickScaleEnabled(quickScaleEnabled: Bool): LargeImageModel {
        this.quickScaleEnabled = quickScaleEnabled
        return this
    }

    public func isPanEnabled(): Bool {
        return panEnabled
    }

    public func setPanEnabled(panEnabled: Bool): LargeImageModel {
        this.panEnabled = panEnabled
        return this
    }

    public func isZoomEnabled(): Bool {
        return zoomEnabled
    }

    public func setDoubleZoom(doubleEnabled: Bool): LargeImageModel {
        this.doubleEnabled = doubleEnabled
        return this
    }

    public func setZoomEnabled(zoomEnabled: Bool): LargeImageModel {
        this.zoomEnabled = zoomEnabled
        return this
    }

    public func setTileBackgroundColor(tileBgColor: UInt32): LargeImageModel {
        this.tileBgColor = tileBgColor
        return this
    }

    public func getLoadedImageWidth(): Float32 {
        return sWidth
    }

    public func getLoadedImageHeight(): Float32 {
        return sHeight
    }

    public func canScroll(): Bool {
        if (zoomEnabled && getScale() > 1.0) {
            return true
        } else {
            return false
        }
    }

    public func setOrientation(degrees: Float32): LargeImageModel {
        orientation = degrees
        updateMatrix()
        return this
    }

    public func getOrientation(): Float32 {
        return orientation
    }

    public func setDoubleTapListener(listener: OnDoubleTapListener): LargeImageModel {
        doubleTapListener = listener
        return this
    }

    public func setSingleTapListener(listener: OnSingleTapListener): LargeImageModel {
        singleTapListener = listener
        return this
    }

    public func setLongPressListener(listener: OnLongPressListener): LargeImageModel {
        longPressListener = listener
        return this
    }

    /**
     * Add a listener for pan and zoom events. Extend {@link DefaultOnStateChangedListener} to simplify
     * implementation.
     * @param onStateChangedListener an {@link OnStateChangedListener} instance.
     */
    public func setOnStateChangedListener(onStateChangedListener: OnStateChangedListener): LargeImageModel {
        this.onStateChangedListener = onStateChangedListener
        return this
    }

    public func setOnImageEventListener(onImageEventListener: OnImageEventListener): LargeImageModel {
        this.onImageEventListener = onImageEventListener
        return this
    }

    public func getMaxScale(): Float32 {
        return maxScale
    }

    public func getMinScale(): Float32 {
        return minScale
    }

    public func setDoubleScale(localX: Float64, localY: Float64): Unit {
        var distanceCenterX = componentWidth / 2.0 - Float32(vp2px(localX.vp)
            .getOrThrow()
            .value) + offsetX
        var distanceCenterY = componentHeight / 2.0 - Float32(vp2px(localY.vp)
            .getOrThrow()
            .value) + offsetY
        var distanceX: Float32 = distanceCenterX
        var distanceY: Float32 = distanceCenterY
        scale = getMaxScale()
        if (panLimit == PAN_LIMIT_INSIDE) {
            let currentScale: Float32 = getMaxScale()
            let maxX: Float32 = (componentWidth / multiple) * currentScale * (sHeight / sWidth)
            let maxY: Float32 = maxX * multiple2
            if (distanceX > 0.0 && distanceX > maxX) {
                distanceX = maxX
            }
            if (distanceX < 0.0 && abs(distanceX) > maxX) {
                distanceX = -maxX
            }
            if (distanceY > 0.0 && distanceY > maxY) {
                distanceY = maxY
            }
            if (distanceY < 0.0 && abs(distanceY) > maxY) {
                distanceY = -maxY
            }
        } else if (panLimit == PAN_LIMIT_OUTSIDE) {
            if (distanceX > 0.0 && distanceX > componentWidth * 2.0 / (scale - 1.0)) {
                distanceX = componentWidth * 2.0 / (scale - 1.0)
            }
            if (distanceX < 0.0 && abs(distanceX) > componentWidth * 2.0 / (scale - 1.0)) {
                distanceX = -componentWidth * 2.0 / (scale - 1.0)
            }
            if (distanceY > 0.0 && distanceY > componentHeight / (scale - 1.0)) {
                distanceY = componentHeight / (scale - 1.0)
            }
            if (distanceY < 0.0 && abs(distanceY) > componentHeight / (scale - 1.0)) {
                distanceY = -componentHeight / (scale - 1.0)
            }
        } else {
            if (distanceX > 0.0 && distanceX > (componentWidth + componentWidth / 2.0) / (scale - 1.0)) {
                distanceX = (componentWidth + componentWidth / 2.0) / (scale - 1.0)
            }
            if (distanceX < 0.0 && abs(distanceX) > (componentWidth + componentWidth / 2.0) / (scale - 1.0)) {
                distanceX = -(componentWidth + componentWidth / 2.0) / (scale - 1.0)
            }
            if (distanceY > 0.0 && distanceY > screenDensity * 3.0 / 4.0) {
                distanceY = screenDensity * 3.0 / 4.0
            }
            if (distanceY < 0.0 && abs(distanceY) > screenDensity * 3.0 / 4.0) {
                distanceY = -screenDensity * 3.0 / 4.0
            }
        }
        distanceCenterX = distanceX
        distanceCenterY = distanceY
        touchCenterX = 0.0
        touchCenterY = 0.0
        startOffsetX = distanceCenterX
        startOffsetY = distanceCenterY
        setOffset(distanceCenterX, distanceCenterY)
    }

    public func setOffset(offsetX: Float32, offsetY: Float32): Unit {
        this.offsetX = offsetX
        this.offsetY = offsetY
        updateMatrix()
    }

    public func updateMatrix(): Unit {
        matrix = Matrix4
            .identity()
            .rotate(
                RotateOption(
                    x: 0.0,
                    y: 0.0,
                    z: 1.0,
                    angle: orientation
                )
            )
            .translate(TranslateOption(x: offsetX, y: offsetY))
            .scale(ScaleOption(x: scale, y: scale, centerX: touchCenterX, centerY: touchCenterY))
    }

    public func resetScaleAndCenter(): Unit {
        scale = 1.0
        baseScale = 1.0
        offsetX = 0.0
        offsetY = 0.0
        startOffsetX = 0.0
        startOffsetY = 0.0
        touchCenterX = 0.0
        touchCenterY = 0.0
        orientation = 0.0
        updateMatrix()
    }

    public func viewToSourceX(vx: Float32): Float32 {
        return (vx - offsetX) * scaledDensity / scale
    }

    /**
     * Convert screen to source y coordinate.
     */
    public func viewToSourceY(vy: Float32): Float32 {
        return (vy - offsetY) * scaledDensity / scale
    }

    public func setDoubleTapZoomScale(doubleTapZoomScale: Float32): LargeImageModel {
        this.doubleTapZoomScale = doubleTapZoomScale
        return this
    }

    /**
     * Call to find whether the view is initialised, has dimensions, and will display an image on
     * the next draw. If a preview has been provided, it may be the preview that will be displayed
     * and the full size image may still be loading. If no preview was provided, this is called once
     * the base layer tiles of the full size image are loaded.
     * @return true if the view is ready to display an image and accept touch gestures.
     */
    public func isReady(): Bool {
        return readySent
    }

    public func setPreferredBitmapConfig(preferredBitmapConfig: Config): LargeImageModel {
        this.preferredBitmapConfig = preferredBitmapConfig
        return this
    }

    public func getPreferredBitmapConfig(): Config {
        return preferredBitmapConfig
    }

    /**
     * Set the duration of the double tap zoom animation.
     * @param durationMs Duration in milliseconds.
     */
    public func setDoubleTapZoomDuration(durationMs: Int32): LargeImageModel {
        doubleTapZoomDuration = max(0, durationMs)
        return this
    }

    /**
     * Call to find whether the main image (base layer tiles where relevant) have been loaded. Before
     * this event the view is blank unless a preview was provided.
     * @return true if the main image (not the preview) has been loaded and is ready to display.
     */
    public func isImageLoaded(): Bool {
        return imageLoadedSent
    }

    /**
     * This is a screen density aware alternative to {@link #setMaxScale(float)} it allows you to express the maximum
     * allowed scale in terms of the minimum pixel density. This avoids the problem of 1:1 scale still being
     * too small on a high density screen. A sensible starting point is 160 - the default used by this view.
     * @param dpi Source image pixel density at maximum zoom.
     */
    public func setMinimumDpi(dpi: Float32): LargeImageModel {
        let data = getDefaultDisplaySync()
        let averageDpi: Float32 = (data.xDPI + data.yDPI) / 2.0
        setMaxScale(averageDpi / dpi)
        return this
    }

    /**
     * This is a screen density aware alternative to {@link #setMinScale(float)} it allows you to express the minimum
     * allowed scale in terms of the maximum pixel density.
     * @param dpi Source image pixel density at minimum zoom.
     */
    public func setMaximumDpi(dpi: Float32): LargeImageModel {
        let data = getDefaultDisplaySync()
        let averageDpi: Float32 = (data.xDPI + data.yDPI) / 2.0
        setMinScale(averageDpi / dpi)
        return this
    }

    public func getCenterX(): Float32 {
        return viewToSourceX(componentWidth / 2.0)
    }

    public func getCenterY(): Float32 {
        return viewToSourceY(componentHeight / 2.0)
    }

    public func getState(): ImageViewState {
        if (sWidth > 0.0 && sHeight > 0.0) {
            //noinspection ConstantConditions
            return ImageViewState(getScale(), getCenterX(), getCenterY(), getOrientation())
        }
        return ImageViewState(0.0, 0.0, 0.0, 0.0)
    }

    /**
     * Set the pan limiting style. See static fields. Normally {@link #PAN_LIMIT_INSIDE} is best, for image galleries.
     * @param panLimit a pan limit constant. See static fields.
     */
    public func setPanLimit(panLimit: Float32): LargeImageModel {
        if (panLimit != PAN_LIMIT_INSIDE || panLimit != PAN_LIMIT_OUTSIDE || panLimit != PAN_LIMIT_CENTER) {
            AppLog.error("Invalid pan limit: ${panLimit}")
        }
        this.panLimit = panLimit
        return this
    }
}
