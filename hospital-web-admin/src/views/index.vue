<template>
  <div>
    <basic-container>
      <el-row>
        <el-col :span="24">
            <avue-data-tabs :option="option"></avue-data-tabs>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <div id="regDeptChart" :style="{height: '300px'}"></div>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="7">
            <div id="feeKindChart" :style="{width: '400px', height: '300px'}"></div>
        </el-col>
        <el-col :span="10">
            <div id="outpatientCountChart" :style="{width: '400px', height: '300px'}"></div>
        </el-col>
        <el-col :span="7">
          <div id="scheduleCountChart" :style="{width: '300px', height: '300px'}"></div>
        </el-col>
      </el-row>
    </basic-container>
  </div>
</template>

<script>
  import { today ,regByDept ,amountByKind ,scheduleCountToday ,outpatientCountToday } from '@/api/home'

  export default {
    name: 'wel',
    data() {
      return {
        todayDatas: {},

        regByDept_label: [],
        regByDept_value: [],
        outpatientByDept_label: [],
        outpatientByDept_value: [],

        feeKindDatas: [],

        percent: 0,

      }
    },
    created(){
      this.getTodayInfos();

    },
    mounted(){
      this.getTodayRegByDept();
      this.getFeeByKind();
      this.getOutpatientByDept();
      this.getScheduleInfo();
    },
    computed: {
        option: function(){
          return {
            data: [
                {
                  title: '挂号统计',
                  subtitle: '当日',
                  count: "¥"+this.todayDatas.regAmount,
                  allcount: this.todayDatas.regTotal,
                  text: '挂号数量',
                  color: 'rgb(27, 201, 142)',
                  // click: function (item) {
                  //   alert(JSON.stringify(item));
                  // },
                },
                {
                  title: '门诊缴费统计',
                  subtitle: '当日',
                  count: "¥"+this.todayDatas.outAmount,
                  allcount: this.todayDatas.outTotal,
                  text: '缴费笔数',
                  color: 'rgb(230, 71, 88)',
                  // click: function (item) {
                  //   alert(JSON.stringify(item));
                  // },
                },
                {
                  title: '住院预缴费统计',
                  subtitle: '当日',
                  count: "¥"+this.todayDatas.hosAmount,
                  allcount: this.todayDatas.hosTotal,
                  text: '缴费笔数',
                  color: 'rgb(178, 159, 255)',
                  // click: function (item) {
                  //   alert(JSON.stringify(item));
                  // },
                }
            ]
          }
        }
    },
    methods: {
      getTodayInfos() {
        today().then(response => {
            this.todayDatas = response.data
        }).catch(() => {

        })
      },
      //查询当日各科室的挂号情况
      getTodayRegByDept() {
        let me = this;
        regByDept().then(response => {
            let datas = response.data.data;
            if(datas == undefined || datas == null) return ;
            let size = datas.length;
            for(let i=0 ; i<size ; i++){
              let obj = datas[i];
              me.regByDept_label[i] = obj.deptName;
              me.regByDept_value[i] = obj.total;
            }
            me.drawRegister();
        }).catch(() => {

        })
      },
      //当日各费用收入占比
      getFeeByKind() {
        let me = this;
        amountByKind().then(response => {
            let datas = response.data.data;
            if(datas == undefined || datas == null) return ;
            let size = datas.length;
            for(let i=0 ; i<size ; i++){
              let obj = datas[i];
              //1-门诊缴费；2-住院预缴费；3-挂号缴费；4-体检预约缴费
              let kindName = '其他';
              if(obj.kind === '1'){
                kindName = '门诊';
              }else if(obj.kind === '2'){
                kindName = '住院';
              }else if(obj.kind === '3'){
                kindName = '挂号';
              }else if(obj.kind === '4'){
                kindName = '体检';
              }
              me.feeKindDatas.push({
                name: kindName,
                value: obj.amount
              });
            }
            me.drawFeeKind();
        }).catch(() => {

        })
      },
      //统计当日各科室就诊数量与挂号费用
      getOutpatientByDept() {
        let me = this;
        outpatientCountToday().then(response => {
            let datas = response.data.data;
            let size = datas.length;
            let length = 5;
            if(size < 5){
              length = size;
            }
            for(let i=0 ; i<length ; i++){
              let obj = datas[i];
              me.outpatientByDept_label[i] = obj.deptName;
              me.outpatientByDept_value[i] = obj.total;
            }
            me.drawOutpatientCountChart();
        }).catch(() => {

        })
      },
      //查询当日的号源数量与剩余数量
      getScheduleInfo() {
        let me = this;
        scheduleCountToday().then(response => {
            let datas = response.data.data;
            me.percent = (((datas.total-datas.remain)/datas.total)*100).toFixed(2);
            me.drawScheduleCountChart();
        }).catch(() => {

        })
      },


      drawRegister(){
        let me = this;
        let regDeptChart = this.$echarts.init(document.getElementById('regDeptChart'))// 基于准备好的dom，初始化echarts实例
        regDeptChart.setOption({
            color: ["#3398DB"],
            title: {
              text: '各科室今日挂号分布情况'
            },
            tooltip: {},
            legend: {
                data: ["挂号数量"]
            },
            xAxis: {
                type : 'category',
                data: me.regByDept_label,
                axisLabel: {
                  rotate:-30,
                  interval: 0//横轴信息全部显示
                }
            },
            yAxis: {
              minInterval: 1,
            },
            series: [{
                name: '挂号数量',
                type: 'bar',
                data: me.regByDept_value
            }]
        });
      },
      drawFeeKind(){
        let me = this;
        let feeKindChart = this.$echarts.init(document.getElementById('feeKindChart'))// 基于准备好的dom，初始化echarts实例
        feeKindChart.setOption({
            // title: {
            //   text: '今日收费占比'
            // },
            legend: {
              orient: "vertical",
              left: "top",
              // data: ["Apple", "Grapes", "Pineapples", "Oranges", "Bananas"]
            },
            series: [{
                type: 'pie',
                radius: ["0%", "50%"],
                data: me.feeKindDatas
            }]
        });
      },
      drawOutpatientCountChart(){
        let me = this;
        let outpatientCountChart = this.$echarts.init(document.getElementById('outpatientCountChart'));
        outpatientCountChart.setOption({
            title: {
              text: '今日就诊人数前五科室'
            },
            tooltip: {},
            xAxis: {
              splitLine: {
                show: false
              },

              minInterval: 1,
            },
            yAxis: {
              data: me.outpatientByDept_label,
              inverse: true,
              axisTick: {
                show: false
              },
              axisLine: {
                show: false
              },
              axisLabel: {
                margin: 10,
                color: "#999",
                fontSize: 16
              }
            },
            grid: {
              top: "center",
              height: 200,
              left: 70,
              right: 100
            },
            series: [{
                type: "pictorialBar",

                symbolRepeat: "fixed",
                symbolMargin: "5%",
                symbolClip: true,
                symbolSize: 10,
                symbolBoundingData: 2000,
                data: me.outpatientByDept_value,
                z: 10,
                label: {
                  show: true,
                  position: "insideRight"
                }
            }]
        });
      },
      drawScheduleCountChart(){
        let me = this;
        let scheduleCountChart = this.$echarts.init(document.getElementById('scheduleCountChart'));
        scheduleCountChart.setOption({
            series: [{
                type: 'gauge',
                axisLine: {
                  lineStyle: {
                    color: [[0.2, '#91c7ae'], [0.9, '#63869e'], [1, '#c23531']],
                  }
                },
                detail: {
                  formatter: "{value}%",
                  color:"#409EFF"
                },
                data: [{
                  value: me.percent,
                  name: "已挂号/号源量",
                }]
            }]
        });
      },

    }
  }
</script>

