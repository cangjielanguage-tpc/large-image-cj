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
     * 设置图片最大缩放比例
     *
     * @param maxScale - 传入缩放比例值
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
}
```