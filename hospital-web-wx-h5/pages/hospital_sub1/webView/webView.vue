<template>
	<web-view :webview-styles="webviewStyles" src="http://123.7.77.129:8001/#/verification"></web-view>
</template>

<script>
	export default {
		data() {
			return {
				webviewStyles: {
					progress: {
						color: '#FF3333'
					}
				}
			}
		},
		methods: {

		}
	}
</script>

<style>

</style>