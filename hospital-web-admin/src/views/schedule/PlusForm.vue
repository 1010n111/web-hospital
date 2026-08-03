<template>
  <el-dialog title="加号信息" :visible.sync="visible" width="60%">
    <div class="totalNum">总号数：<span>{{this.totalNum}}</span></div>
    <el-table
      :data="list"
      style="width: 100%;"
      stripe
     >
      <el-table-column label="医生" align="center" prop="doctorName"/>
      <el-table-column label="出诊日期" align="center" prop="visitDate"/>
      <el-table-column label="时段" align="center" prop="visitType">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.visitType == 1">上午</el-tag>
          <el-tag v-if="scope.row.visitType == 2" type="success">下午</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="开始时间" align="center" prop="beginTime"/>
      <el-table-column label="结束时间" align="center" prop="endTime"/>
      <el-table-column label="状态" align="center" prop="status">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.status == 0"  type="success">有号</el-tag>
          <el-tag v-if="scope.row.status == 1"  type="info">无号</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="总号数" align="center" prop="totalNum"/>
      <el-table-column label="剩余号数" align="center" prop="remainNum"/>
      <el-table-column label="加号数量" align="center" prop="addNum" width="200">
        <template slot-scope="scope">
          <el-input-number style="width: 130px" v-model="scope.row.addNum" @change="handleChange" :min="0" :max="100"/>
        </template>
      </el-table-column>
    </el-table>

    <span slot="footer" class="dialog-footer">
          <el-button @click="visible = false">取 消</el-button>
          <el-button type="primary" @click="handleScheduePlus">确 定</el-button>
      </span>
  </el-dialog>
</template>

<script>

  import { batchAddNum, getScheduleDetails } from '@/api/schedule'

  export default {
    name: 'PlusForm',
    props: {
      afterSubmit: {
        type: Function,
        default: null
      },
      record: {
        type: [Object, String],
        default: ''
      }
    },
    data() {
      return {
        id: null,
        visible: false,
        totalNum: 0,
        list: []
      }
    },
    created() {

    },
    methods: {
      reset() {
        this.dataForm = {}
      },
      add(scheduleId, totalNum) {
        this.totalNum = totalNum
        this.reset()
        this.getList(scheduleId)
        this.visible = true

      },
      getList(scheduleId) {
        getScheduleDetails(scheduleId).then(resp => {
          this.list = resp.data
        })
      },
      handleScheduePlus() {
        const list = []
        this.list.forEach(item => {
          if (item.addNum && item.addNum > 0) {
            list.push({
              id: item.id,
              addNum: item.addNum
            })
          }
        })
        if (!list || list.length <= 0) {
          this.$message.warning('未进行加号设置~')
          return
        }
        batchAddNum({
          jsonStr: JSON.stringify(list)
        }).then(resp => {
          this.msgSuccess('加号成功')
          this.visible = false
          this.afterSubmit()
        })
      },
      handleChange(currentValue, oldValue) {
        if (!oldValue) {
          oldValue = 0
        }
        this.totalNum = this.totalNum + (currentValue - oldValue)
      }
    }
  }
</script>

<style>
  .totalNum {
    font-size: 20px;
    color: blue;
    text-align: center;
    font-weight: bold;
    margin-top: -50px;
    margin-bottom: 10px;
  }
</style>
