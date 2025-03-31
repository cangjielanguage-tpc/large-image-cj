# largeImage4cj 特性文档

## 介绍

largeImage4cj 是一个可以加载与执行缩放（放大和缩小）和滚动操作的图像，图像放大之后可以拖动查看

## 1 largeImage4cj

### 1.1 largeImage4cj

#### 1.1.1 EntryOhos Class API Description

class largeImageModel 图片数据封装类
```cangjie
public class LargeImageModel {

    /*
     * PAN LIMIT INSIDE:表示图片只能在视图范围内平移，图片边界不会超出视图边界
     */
    public let PAN_LIMIT_INSIDE: Float32 = 1.0

    
    /*
     * PAN LIMIT OUTSIDE:允许图片超出视图边界进行平移，用户可以将图片的边缘部分拖出视图
     */
    public let PAN_LIMIT_OUTSIDE: Float32 = 2.0
    
    /*
     * PAN LIMIT CENTER:图片始终以中心为基准进行平移，不会出现图片边缘超出视图中心的情况
     */
    public let PAN_LIMIT_CENTER: Float32 = 3.0
   
    /*
     * 初始化 LargeImageModel 类对象中的 matrix 属性，前置操作。因 @Publish 修饰的属性 matrix 是可被观测的属性，当其值改变时会触发 UI 更新，因此在使用 LargeImageModel 类对象时，为了确保所有属性都被初始化好，此方法需前置调用一次。
     */
    public func initMatrix(): Unit
    
    /*
     * 无参构造器
     */
    public init()

    /*
     * 从 Uri 地址中获取图片资源
     * 
     * 参数 src - 从 Uri 地址中获取图片资源，并封装到 LargeImageModel 类对象中
     * @return 返回 LargeImageModel 类对象
     */
    public func setImageURI(src: String): LargeImageModel

    /*
     * 从 resources 包中获取图片资源
     * 
     * 参数 src - 从 resources 包中获取图片资源，并封装到 LargeImageModel 类对象中
     * @return 返回 LargeImageModel 类对象
     */
    public func setImageResource(src: AppResource): LargeImageModel

    /*
     * 设置图片是否支持缩放，默认值为支持缩放(true)
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setZoomEnabled(zoomEnabled: Bool): LargeImageModel

    /*
     * 设置图片是否支持平移，默认值为支持平移(true)
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setPanEnabled(panEnabled: Bool): LargeImageModel
    
    /*
     * 设置 tile 背景颜色
     *
     * 参数 tileBgColor - 传入颜色值
     * @return 返回 LargeImageModel 类对象
     */
    public func setTileBackgroundColor(tileBgColor: UInt32): LargeImageModel
    
    /*
     * 判断是否支持缩放
     *
     * @return 返回是否支持缩放
     */
    public func canScroll(): Bool

    /*
     * 设置图片最大缩放比例
     *
     * @param maxScale - 传入最大缩放比例值
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setMaxScale(maxScale: Float32): LargeImageModel

    /*
     * 设置图片旋转角度
     *
     * @param degrees - 传入旋转角度值
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setOrientation(degrees: Float32): LargeImageModel

    /*
     * 获取源图像的宽度
     *
     * @return 返回源图像的宽度
     */
    public func getLoadedImageWidth(): Float32

    /*
     * 获取源图像的高度
     *
     * @return 返回源图像的高度
     */
    public func getLoadedImageHeight(): Float32

    /*
     * 设置单击事件监听器
     *
     * @param listener - 传入自定义单击事件监听器
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setSingleTapListener(listener: OnSingleTapListener): LargeImageModel

    /*
     * 设置长按事件监听器
     *
     * @param listener - 传入自定义单击事件监听器
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setLongPressListener(listener: OnLongPressListener): LargeImageModel

    /*
     * 设置双击事件监听器
     *
     * @param listener - 传入自定义单击事件监听器
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setDoubleTapListener(listener: OnDoubleTapListener): LargeImageModel
    
    /*
     * 设置图片状态切换监听器
     *
     * @param onStateChangedListener - 传入自定义状态切换监听器
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setOnStateChangedListener(onStateChangedListener: OnStateChangedListener): LargeImageModel 
    
    /*
     * 设置图片事件监听器
     *
     * @param onImageEventListener - 传入自定义图片事件监听器
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setOnImageEventListener(onImageEventListener: OnImageEventListener): LargeImageModel
    
    /*
     * 设置指定图像相对于视图左上角的偏移位置
     *
     * @param offsetX - X 轴偏移量
     * @param offsetY - Y 轴偏移量
     *
     */
    public func setOffset(offsetX: Float32, offsetY: Float32): Unit
    
    /*
     * 重置缩放比和图片中心点
     *
     */
    public func resetScaleAndCenter(): Unit
    
    /*
     * 根据设备屏幕密度设置图像最大缩放比例
     *
     * @param dpi - 图像在最大缩放级别时的像素密度
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setMinimumDpi(dpi: Float32): LargeImageModel
    
    /*
     * 根据设备屏幕密度设置图像最小缩放比例
     *
     * @param dpi - 图像在最小缩放级别时的像素密度
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setMaximumDpi(dpi: Float32): LargeImageModel
    
    /*
     * 设置限制图片能够被拖动到的范围，通常使用 PAN_LIMIT_INSIDE 值，适用于图像库
     *
     * PAN LIMIT INSIDE:表示图片只能在视图范围内平移，图片边界不会超出视图边界
     * PAN LIMIT OUTSIDE:允许图片超出视图边界进行平移，用户可以将图片的边缘部分拖出视图
     * PAN LIMIT CENTER:图片始终以中心为基准进行平移，不会出现图片边缘超出视图中心的情况
     *
     * @param panLimit - 限制图片能够被拖动到的范围
     *
     * @return 返回 LargeImageModel 类对象
     */
    public func setPanLimit(panLimit: Float32): LargeImageModel
}
```

interface OnSingleTapListener 单击监听器接口
```cangjie
public interface OnSingleTapListener {
    
    /*
     * 单击事件回调方法
     *
     * @param event - 点击事件对象
     *
     */
    func onSingleTapConfirmed(event: ClickEvent): Unit
}
```

interface OnLongPressListener 长按监听器接口
```cangjie

    /*
     * 长按事件回调方法
     *
     * @param event - 手势事件对象
     *
     */
    func onLongPress(event: GestureEvent): Unit
```

interface OnDoubleTapListener 双击监听器接口
```cangjie
public interface OnDoubleTapListener {
    
    /*
     * 双击事件回调方法
     *
     * @param event - 手势事件对象
     *
     */
    func onDoubleTap(event: GestureEvent): Unit
}
```

interface OnStateChangedListener 图片状态切换监听器接口
```cangjie
public interface OnStateChangedListener {
    
    /*
     * 图片状态切换回调方法
     *
     * @param newScale - 新的缩放比例值
     *
     */
    func onScaleChanged(newScale: Float32): Unit
}
```

interface OnImageEventListener 图片事件监听器接口
```cangjie
public interface OnImageEventListener {
    
    /*
     * 图片加载成功后回调方法
     *
     */
    func onImageLoaded(): Unit

    /*
     * 图片加载失败后回调方法
     *
     */
    func onImageLoadError(): Unit
}
```

