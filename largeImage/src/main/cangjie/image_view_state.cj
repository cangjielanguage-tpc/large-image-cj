/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package largeImage

public class ImageViewState {
    private var scale: Float32
    private var centerX: Float32
    private var centerY: Float32
    private var orientation: Float32

    init(scale: Float32, centerX: Float32, centerY: Float32, orientation: Float32) {
        this.scale = scale
        this.centerX = centerX
        this.centerY = centerY
        this.orientation = orientation
    }

    public func getScale(): Float32 {
        return scale
    }

    public func getCenterX(): Float32 {
        return centerX
    }

    public func getCenterY(): Float32 {
        return centerY
    }

    public func getOrientation(): Float32 {
        return orientation
    }
}
