<template>
     <div v-if="numPages>0">
        <!-- <pdf
          ref="pdf"
          v-for="i in numPages" 
          :key="i"  
          :src="url" 
          :page="i"
		  @progress="loadedRatio = $event"
		  @page-loaded="pageLoaded($event)" 
          ></pdf> -->
      </div>
</template>
<script>
	// import pdf from 'vue-pdf'
	
    export default {
		components:{
			// pdf
		},
        data() {
            return {
			  url: '',
			  loadedRatio:0,
			  numPages: 0,
            }
        },
		methods: {
			//Pdf 加载成功提示
		  pageLoaded() {
			uni.hideLoading();
		  },
		  getNumPages() {
			  if(this.url){
				  let loadingTask = pdf.createLoadingTask(this.url)
				  loadingTask.promise.then(pdf => {
					this.numPages = pdf.numPages
				  }).catch(err => {
					console.error('pdf 加载失败', err);
				  })
			  }
		  },
		},
        onLoad(options) {
			uni.showLoading({
			    title: '正在努力的加载中,请耐心等待...'
			});
			
			if(options){
				this.url = options.pdfPath
				this.getNumPages()
			}
          }
    }
</script>