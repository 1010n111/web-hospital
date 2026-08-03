<template>
	<view>
		<view class="user-set" :id="dicomId" :style="{width:width,height:height}"></view>
	</view>
</template>

<script>
	// 加载相关库文件
	import cornerstone from './dist/cornerstone';
	import cornerstoneMath from './dist/cornerstoneMath.min';
	import cornerstoneTools from './dist/cornerstoneTools';
	import Hammer from './dist/hammer';
	import dicomParser from './dist/dicomParser.min';
	import cornerstoneWADOImageLoader from './dist/cornerstoneWADOImageLoader.bundle.min';
	import cornerstoneWebImageLoader from './dist/cornerstoneWebImageLoader.min';

	export default {
		name: "dcmview",
		props: {
			imgurl: {
				type: String,
				default: ''
			},
			toolType: {
				type: String,
				default: ''
			},
			width: {
				type: String,
				default: '750rpx'
			},
			height: {
				type: String,
				default: '1000rpx'
			},
			dicomId: {
				type: String,
				default: 'dicomImage'
			},
			showTool: {
				type: Boolean,
				default: false
			}
		},
		watch: {
			toolType(newValue, oldValue) {
				console.log('toolType:', newValue)
			}
		},
		data() {
			return {
				measurements: [], // 标注尺寸的数组	
				saveName: 'dicomSnapshoot', // 影像截图
			};
		},
		mounted() {
			this.initViewer()
		},
		destroyed() {
			const element = document.getElementById(`${this.dicomId}`);
			// 删除监听measurement
			element.removeEventListener(
				"cornerstonetoolsmeasurementadded",
				this.onMeasurementAdded
			);
		},
		methods: {
			// dicom更换
			changeDicomUrl() {
				var imageId = "wadouri:" + this.imgurl;
				var element = document.getElementById(`${this.dicomId}`);
				//使用loadAndCacheImage()方法加载并缓存图片，然后使用displayImage()方法显示图片。
				cornerstone.loadAndCacheImage(imageId).then(function(image) {
					cornerstone.displayImage(element, image);
				})
			},
			// 显示dcm图片函数
			initViewer() {
				// 注册并挂载cornerstone及其cornerstoneTools，固定操作
				cornerstoneTools.external.cornerstone = cornerstone;
				cornerstoneTools.external.cornerstoneMath = cornerstoneMath;
				cornerstoneTools.external.Hammer = Hammer;
				cornerstoneWADOImageLoader.external.dicomParser = dicomParser;
				cornerstoneWADOImageLoader.external.cornerstone = cornerstone;
				// imageId就是cornerstone要求的.dcm图片地址,例如：var imageId = "wadouri:http://127.0.0.1:6699/ctdcm1.dcm";
				//此处因作为组件使用，故为地址拼接。(imgurl通过在props中传值)
				var imageId = "wadouri:" + this.imgurl;
				// 初始化cornerstoneTools
				if (this.showTool) {
					cornerstoneTools.init({
						// 当元素被启用时，是否监听鼠标事件
						mouseEnabled: true,
						// 当元素被启用时，是否监听触摸事件
						touchEnabled: true,
					});
				} else {
					cornerstoneTools.init({
						// 当元素被启用时，是否监听鼠标事件
						mouseEnabled: false,
						// 当元素被启用时，是否监听触摸事件
						touchEnabled: false,
					});
				}
				// 获取要用于加载图片的div区域
				var element = document.getElementById(`${this.dicomId}`);
				//激活获取到的用于图片加载的区域
				cornerstone.enable(element);

				// 监听measurement的添加
				element.addEventListener(
					"cornerstonetoolsmeasurementadded",
					this.onMeasurementAdded
				);

				if (this.toolType) {
					// this.enableTool()
					this.handleToos()
				}
				uni.showLoading({
					title: '加载中'
				});
				//使用loadAndCacheImage()方法加载并缓存图片，然后使用displayImage()方法显示图片。
				cornerstone.loadAndCacheImage(imageId).then(function(image) {
					cornerstone.displayImage(element, image);
					uni.hideLoading()
				})
			},
			onMeasurementAdded(e) {
				this.measurements.push(e.detail)
			},
			// 重置dicom图像
			reset() {
				const element = document.getElementById(`${this.dicomId}`)
				cornerstone.reset(element)
				// const image = cornerstone.getImage(element)
				// const defaultViewport = cornerstone.getDefaultViewportForImage(
				// 	element,
				// 	image
				// );
				// let viewport = cornerstone.getViewport(element);
				// viewport.voi.windowWidth = defaultViewport.voi.windowWidth;
				// viewport.voi.windowCenter = defaultViewport.voi.windowCenter;
				// // viewport.scale = 1; // 重置缩放比例
				// viewport.translation = {
				// 	x: 0,
				// 	y: 0
				// }; // 重置平移
				// viewport.rotation = 0; // 重置旋转
				// viewport.hflip = false; // 取消水平翻转
				// viewport.vflip = false; // 取消垂直翻转
				// viewport.invert = false; // 取消反转颜色
				// cornerstone.setViewport(element, viewport);
			},
			// 关闭所有工具
			disableAllTools() {
				cornerstoneTools.setToolPassive("Length");
				cornerstoneTools.setToolPassive("Pan");
				cornerstoneTools.setToolPassive("Magnify");
				cornerstoneTools.setToolPassive("Angle");
				cornerstoneTools.setToolPassive("RectangleRoi");
				cornerstoneTools.setToolPassive("Wwwc");
				cornerstoneTools.setToolPassive("ZoomTouchPinch");
				cornerstoneTools.setToolPassive("Probe");
				cornerstoneTools.setToolPassive("EllipticalRoi");
				cornerstoneTools.setToolPassive("FreehandRoi");
				cornerstoneTools.setToolPassive("Zoom");
				cornerstoneTools.setToolPassive("Rotate");
			},
			// 激活工具
			enableTool() {
				const WwwcTool = cornerstoneTools.WwwcTool;
				const LengthTool = cornerstoneTools.LengthTool;
				const PanTool = cornerstoneTools.PanTool;
				const ZoomTool = cornerstoneTools.ZoomTool;
				const ProbeTool = cornerstoneTools.ProbeTool;
				const EllipticalRoiTool = cornerstoneTools.EllipticalRoiTool;
				const RectangleRoiTool = cornerstoneTools.RectangleRoiTool;
				const FreehandRoiTool = cornerstoneTools.FreehandRoiTool;
				const AngleTool = cornerstoneTools.AngleTool;
				const MagnifyTool = cornerstoneTools.MagnifyTool;
				const RotateTool = cornerstoneTools.RotateTool;

				cornerstoneTools.addTool(WwwcTool);
				cornerstoneTools.addTool(LengthTool);
				cornerstoneTools.addTool(PanTool);
				cornerstoneTools.addTool(ZoomTool);
				cornerstoneTools.addTool(ProbeTool);
				cornerstoneTools.addTool(EllipticalRoiTool);
				cornerstoneTools.addTool(RectangleRoiTool);
				cornerstoneTools.addTool(FreehandRoiTool);
				cornerstoneTools.addTool(AngleTool);
				cornerstoneTools.addTool(MagnifyTool);
				cornerstoneTools.addTool(RotateTool)

			},
			// 清除所有测量
			clearMeasure() {
				const element = document.getElementById(`${this.dicomId}`);
				this.measurements.forEach(measure => {
					cornerstoneTools.clearToolState(element, measure.toolName);
				})
				cornerstone.updateImage(element);
			},
			// 撤销上次测量
			undoMeasure() {
				const element = document.getElementById(`${this.dicomId}`);
				if (this.measurements.length > 0) {
					const last = this.measurements.pop()
					cornerstoneTools.clearToolState(element, last.toolName);
					cornerstone.updateImage(element);
				}
			},
			// 水平翻转
			horizontalFlip() {
				const element = document.getElementById(`${this.dicomId}`)
				const viewport = cornerstone.getViewport(element)
				viewport.hflip = !viewport.hflip
				cornerstone.setViewport(element, viewport)
			},
			// 垂直翻转
			verticalFlip() {
				const element = document.getElementById(`${this.dicomId}`)
				const viewport = cornerstone.getViewport(element)
				viewport.vflip = !viewport.vflip
				cornerstone.setViewport(element, viewport)
			},
			// 保存截图
			saveImage() {
				const element = document.getElementById(`${this.dicomId}`)
				const viewport = cornerstone.getViewport(element)
				const canvas = document.getElementsByClassName("cornerstone-canvas")[0]
				const image = cornerstone.getImage(element)
				const zoom = viewport.scale.toFixed(2);
				const cols = image.width * zoom;
				const rows = image.height * zoom;

				let myCanvas = document.createElement("canvas");
				myCanvas = this.cropCanvas(
					canvas,
					Math.round(canvas.width / 2 - cols / 2),
					Math.round(canvas.height / 2 - rows / 2),
					cols,
					rows
				);

				let a = document.createElement("a");
				a.href = myCanvas.toDataURL(`image/png`);
				a.download = `${this.saveName}.png`;
				document.body.appendChild(a); // Required for this to work in FireFox
				a.click();
			},

			cropCanvas(canvas, x, y, width, height) {
				// create a temp canvas
				const newCanvas = document.createElement("canvas");
				// set its dimensions
				newCanvas.width = width;
				newCanvas.height = height;
				// draw the canvas in the new resized temp canvas
				newCanvas
					.getContext("2d")
					.drawImage(canvas, x, y, width, height, 0, 0, width, height);
				return newCanvas;
			},
			handleToos() {
				switch (this.toolType) {
					case "Wwwc":
						// Wwwc
						const WwwcTool = cornerstoneTools.WwwcTool;
						cornerstoneTools.addTool(WwwcTool);
						cornerstoneTools.setToolActive('Wwwc', {
							mouseButtonMask: 1
						})
						break;
					case "Angle":
						// 角度工具
						const AngleTool = cornerstoneTools.AngleTool;
						cornerstoneTools.addTool(AngleTool)
						cornerstoneTools.setToolActive('Angle', {
							mouseButtonMask: 1
						})
						break;
					case "EllipticalRoi":
						// 椭圆Roi工具
						const EllipticalRoiTool = cornerstoneTools.EllipticalRoiTool;
						cornerstoneTools.addTool(EllipticalRoiTool)
						cornerstoneTools.setToolActive('EllipticalRoi', {
							mouseButtonMask: 1
						})
						break;
					case "RectangleRoi":
						// 矩形Roi工具
						const RectangleRoiTool = cornerstoneTools.RectangleRoiTool;
						cornerstoneTools.addTool(RectangleRoiTool)
						cornerstoneTools.setToolActive('RectangleRoi', {
							mouseButtonMask: 1
						})
						break;
					case "FreehandRoi":
						// FreehandRoi工具
						const FreehandRoiTool = cornerstoneTools.FreehandRoiTool;
						cornerstoneTools.addTool(FreehandRoiTool)
						cornerstoneTools.setToolActive('FreehandRoi', {
							mouseButtonMask: 1
						})
						break;
					case "DragProbe":
						// 拖动探针工具
						const DragProbeTool = cornerstoneTools.DragProbeTool;
						cornerstoneTools.addTool(DragProbeTool)
						cornerstoneTools.setToolActive('DragProbe', {
							mouseButtonMask: 1
						})
						break;
					case "Probe":
						// 探针工具
						const ProbeTool = cornerstoneTools.ProbeTool;
						cornerstoneTools.addTool(ProbeTool)
						cornerstoneTools.setToolActive('Probe', {
							mouseButtonMask: 1
						})
						break;
					case "Length":
						// 长度工具
						const LengthTool = cornerstoneTools.LengthTool;
						cornerstoneTools.addTool(LengthTool)
						cornerstoneTools.setToolActive('Length', {
							mouseButtonMask: 1
						})
						break;
					case "Magnify":
						// 局部放大工具
						const MagnifyTool = cornerstoneTools.MagnifyTool;
						cornerstoneTools.addTool(MagnifyTool)
						cornerstoneTools.setToolActive('Magnify', {
							mouseButtonMask: 1
						})
						break;
					case "ZoomTouchPinch":
						// 手机端放大工具
						const ZoomTouchPinchTool = cornerstoneTools.ZoomTouchPinchTool;
						cornerstoneTools.addTool(ZoomTouchPinchTool)
						cornerstoneTools.setToolActive('ZoomTouchPinch', {
							mouseButtonMask: 1
						})
						break;
					case "Zoom":
						// pc端放大工具
						const ZoomTool = cornerstoneTools.ZoomTool;
						cornerstoneTools.addTool(ZoomTool, {
							// Optional configuration
							configuration: {
								invert: false,
								preventZoomOutsideImage: false,
								minScale: .1,
								maxScale: 20.0,
							}
						})
						cornerstoneTools.setToolActive('Zoom', {
							mouseButtonMask: 1
						})
						break;
					case "Pan":
						// pc端放大工具
						const PanTool = cornerstoneTools.PanTool;
						cornerstoneTools.addTool(PanTool)
						cornerstoneTools.setToolActive('Pan', {
							mouseButtonMask: 1
						})
						break;
					case "Rotate":
						// 旋转工具
						const RotateTool = cornerstoneTools.RotateTool;
						cornerstoneTools.addTool(RotateTool)
						cornerstoneTools.setToolActive('Rotate', {
							mouseButtonMask: 1
						})
						break;
					case "HFlip":
						// 水平翻转工具
						this.horizontalFlip()
						this.disableAllTools()
						break;
					case "VFlip":
						// 垂直翻转工具
						this.verticalFlip()
						this.disableAllTools()
						break;
					case "SaveImage":
						// 保存截图
						this.saveImage()
						this.disableAllTools()
						break;
					case "Reset":
						// 重置
						this.reset()
						this.undoMeasure()
						this.disableAllTools()
						break;
					case "DisableAll":
						// 不使用工具
						this.disableAllTools()
						break;
					case "Clear":
						// 清除标注
						this.clearMeasure()
						this.disableAllTools()
						break;
					default:
						throw new Error("工具参数错误")
						break;
				}
			}
		}
	}
</script>

<style>
	/* 定义图片显示区域div大小 */
	/* #dicomImage {
		width: 750rpx;
		height: 1000rpx;
	} */

	.btn {
		display: flex;
		justify-content: space-between;
		flex-wrap: wrap;
	}

	.user-set {
		background-color: gray;
		border-radius: 10rpx;
		overflow: hidden;
	}
</style>