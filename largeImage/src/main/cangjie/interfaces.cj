/*
 * Copyright (c) Huawei Technologies Co., Ltd. 2024-2024. All rights reserved.
 */

package largeImage

import ohos.base.*
import ohos.component.*

public interface OnImageEventListener {
    func onImageLoaded(): Unit

    func onImageLoadError(): Unit
}

public interface OnLongPressListener {
    func onLongPress(event: GestureEvent): Unit
}

public interface OnDoubleTapListener {
    func onDoubleTap(event: GestureEvent): Unit
}

public interface OnSingleTapListener {
    func onSingleTapConfirmed(event: ClickEvent): Unit
}

public interface OnStateChangedListener {
    func onScaleChanged(newScale: Float32): Unit
}

public enum Config {
    | ALPHA_8
    | RGB_565
    | ARGB_8888
    | RGBA_F16
    | HARDWARE

    public operator func ==(that: Config): Bool {
        match ((this, that)) {
            case (ALPHA_8, ALPHA_8) => true
            case (RGB_565, RGB_565) => true
            case (ARGB_8888, ARGB_8888) => true
            case (RGBA_F16, RGBA_F16) => true
            case (HARDWARE, HARDWARE) => true
            case _ => false
        }
    }

    public operator func !=(that: Config): Bool {
        return !(this == that)
    }

    public func toString(): String {
        return match (this) {
            case ALPHA_8 => "ALPHA_8"
            case RGB_565 => "RGB_565"
            case ARGB_8888 => "ARGB_8888"
            case RGBA_F16 => "RGBA_F16"
            case HARDWARE => "HARDWARE"
        }
    }
}
