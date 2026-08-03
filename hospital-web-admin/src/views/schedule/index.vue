<template>
  <div class="app-container">
    <el-header>
      <el-form :model="queryParams" ref="queryForm" :inline="true" label-width="40px">
        <el-row>
          <el-col :span="5">
            <el-form-item label="科室" prop="hisDeptId">
              <el-select v-model="queryParams.hisDeptId" placeholder="请选择科室" clearable size="small"
                         @change="getNewDoctorList">
                <el-option
                  v-for="dict in deptOptions"
                  :key="dict.hisDeptId"
                  :label="dict.deptName"
                  :value="dict.hisDeptId"
                />
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="5">
            <el-form-item label="医生" prop="doctorName">
              <!-- 可以搜索的医生选择框 -->
              <el-select v-model="queryParams.doctorName" filterable clearable placeholder="请选择"  @change="refresh">
                <el-option
                  v-for="item in doctorList"
                  :key="item.hisDoctorId"
                  :label="item.doctorName"
                  :value="item.doctorName">
                </el-option>
              </el-select>
            </el-form-item>
          </el-col>
          <el-col :span="8">
            <div class="grid-content bg-purple-light" style="text-align:center;font-size:30px;color:#409EFF">
              {{showStartDate}}&nbsp;&nbsp;~&nbsp;&nbsp;{{showEndDate}}
            </div>
          </el-col>
          <el-col :span="6">
            <div class="grid-content bg-purple" style="float:right">
              <el-button size="small" type="success" style="margin-right: 10px" @click="handleSyncHisDoctorPlan">同步HIS排班</el-button>
              <el-button-group>
                <el-button type="info" @click="prev">上周</el-button>
                <el-button type="primary" @click="next">下周</el-button>
              </el-button-group>
            </div>
          </el-col>
        </el-row>
      </el-form>

    </el-header>
    <el-table :span-method="arraySpanMethod" v-loading="loading" :data="list" border ref="table" @cell-click="cellClick"
              :header-cell-style="headerCellStyle"
              :cell-style="tableCellStyle">
      <el-table-column label="医生" align="center" prop="doctorName"/>
      <el-table-column label="时段" align="center" prop="visitTypeName"/>
      <el-table-column v-for="(item,index) in tableHead" :label="item.label" :prop="item.visitDate" :key="index"
                       show-overflow-tooltip align="center">
        <template slot-scope="scope">
          <el-popover trigger="click" placement="top">
            <el-button size="mini" @click="handleScheduling(scope.row, scope.column, index)">排班</el-button>
            <el-button size="mini" @click="handleBack(scope.row, scope.column, index)">撤销排班</el-button>
            <el-button size="mini" @click="handleStop(scope.row, scope.column, index)">停诊</el-button>
            <el-button size="mini" @click="handleReplace(scope.row, scope.column, index)">替诊</el-button>
            <el-button size="mini" @click="handleCopy(scope.row, scope.column, index)">复制</el-button>
            <el-button size="mini" @click="handleAddNum(scope.row, scope.column,index)">加号</el-button>
            <div v-if="scope.row['status'+index] == '1'" slot="reference" style="color: red">
              已停诊
            </div>
            <div v-else-if="scope.row['status'+index] == '2'" slot="reference" style="color: green">
              已替诊
              {{ scope.row['remain'+index] }}/{{ scope.row['quantity'+index] }}
            </div>
            <div v-else slot="reference">
              {{ scope.row['remain'+index] }}/{{ scope.row['quantity'+index] }}
            </div>
          </el-popover>
        </template>
      </el-table-column>
    </el-table>

    <!-- 设置排班form-->
    <PlanForm ref="planForm" :afterSubmit="refresh"/>
    <!--复制排班form -->
    <CopyForm ref="copyForm" :afterSubmit="refresh"/>
    <!--停诊form-->
    <StopForm ref="stopForm" :afterSubmit="refresh"/>
    <!--替诊form -->
    <ReplaceForm ref="replaceForm" :afterSubmit="refresh"/>
    <!-- 加号form -->
    <PlusForm ref="plusForm" :afterSubmit="refresh"/>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

  </div>
</template>

<script>

  import {planlist, revoke, syncHisDoctorPlan} from '@/api/schedule'
  import {getOutpatientDepts} from '@/api/department'
  import {getDeptDoctors} from "@/api/doctor"
  import moment from 'moment'
  import PlanForm from './PlanForm'
  import CopyForm from './CopyForm'
  import StopForm from './StopForm'
  import ReplaceForm from './ReplaceForm'
  import PlusForm from './PlusForm'

  export default {
    name: 'Schedule',
    components: {PlusForm, ReplaceForm, CopyForm, PlanForm, StopForm},
    data() {
      return {
        row: '',
        column: '',
        // 遮罩层
        loading: true,
        currentWeekday: undefined,
        startDate: undefined,
        endDate: undefined,
        showStartDate: undefined,// moment().format('YYYY/MM/DD'),
        showEndDate: undefined, //moment().add(6, 'days').format('YYYY/MM/DD'),
        list: [],
        deptOptions: [],
        doctorList:[],
        header: ['星期日 ', '星期一 ', '星期二 ', '星期三 ', '星期四 ', '星期五 ', '星期六 '],
        //动态标题数据
        tableHead: [],
        total: 0,
        // 查询参数
        queryParams: {
          pageNum: 1,
          pageSize: 50,
          startDate: undefined,
          endDate: undefined,
          hisDeptId: undefined,
          doctorName: undefined
        }
      }
    },
    created() {
      this.currentWeekday = moment().format('YYYY-MM-DD')
      this.createWeek()
      this.weekHeaderContent()
      this.getOutpatientDepts()
      this.getList()
    },
    methods: {
      weekHeaderContent() {
        this.startDate = moment(this.currentWeekday).format('YYYYMMDD');
        this.endDate = moment(this.currentWeekday).add(6, 'days').format('YYYYMMDD')
        this.showStartDate = moment(this.currentWeekday).format('YYYY-MM-DD');
        this.showEndDate = moment(this.currentWeekday).add(6, 'days').format('YYYY-MM-DD');
      },
      headerCellStyle(row) {
        let cls = 'background-color:#fff;'
        if (!this.column && row.rowIndex == 0 && row.columnIndex == 2) {
          cls = 'background-color: lightblue;color: #fff;font-weight: 500;'
        }
        if (row.rowIndex == 0 && row.columnIndex > 1 && row.column == this.column) {
          cls = 'background-color: lightblue;color: #fff;font-weight: 500;'
        }
        return cls
      },
      tableCellStyle(row) {
        let cls = 'background-color:#fff;'
        if (row.columnIndex > 1 && this.row === row.row && this.column === row.column) {
          cls = 'background-color:#ccc;'
        }
        return cls
      },
      cellClick(row, column, cell, event) {
        this.row = row
        this.column = column
      },
      getNewDoctorList(){
        //根据科室获取对应的医生列表
        getDeptDoctors(this.queryParams.hisDeptId).then(response => {
          console.log("医生列表=", response.data)
          this.doctorList = response.data;
        })
        this.refresh();
      },
      refresh() {
        this.queryParams.pageNum = 1
        this.getList();
      },
      arraySpanMethod({row, column, rowIndex, columnIndex}) {
        if (columnIndex === 0) {
          if (rowIndex % 2 === 0) {
            return {
              rowspan: 2,
              colspan: 1
            }
          } else {
            return {
              rowspan: 0,
              colspan: 0
            }
          }
        }
      },
      //初始化动态表头
      createWeek() {
        this.tableHead = []
        for (let i = 0; i < 7; i++) {
          let day = moment(this.currentWeekday).add(i, 'd')
          let lab = day.format('MM/DD')
          let lab1 = this.header[day.day()]
          this.tableHead.push({
            label: (lab1 + ' ' + lab),
            prop: 'prop' + i,
            visitDate: day.format('YYYY-MM-DD')
          })
        }
      },
      //查询排班计划表
      getList() {
        this.loading = true
        this.queryParams.beginDate = this.startDate
        planlist(this.queryParams).then(response => {
          this.list = (response.rows || []).filter(item => item.visitType != 3 && item.visitTypeName !== '晚上')
          this.total = response.total || 0;
          this.loading = false
        })
      },
      getOutpatientDepts() {
        getOutpatientDepts().then(response => {
          this.deptOptions = response.data
        })
        this.getNewDoctorList();
      },
      //开始排班
      handleScheduling(row, column, index) {
        if (row[('status' + index)] == 1) {
          this.$message.error('已停诊')
          return
        }
        if (row[('quantity' + index)]) {
          this.$message.warning('已设置排班医生')
          return
        }
        const hisDeptId = this.queryParams.hisDeptId
        const deptObj = this.deptOptions.find(item => item.hisDeptId === hisDeptId)
        row.deptName = deptObj.deptName
        row.visitDate = column.property
        this.$refs.planForm.add(row)

      },
      //撤销排班
      handleBack(row, column, index) {
        const scheduleId = row[('scheduleId' + index)]
        const visitDate = column.property
        const visitTypeName = row.visitTypeName
        if (!scheduleId) {
          this.$message.warning('未设置排班医生')
          return
        }
        if (row[('status' + index)] == 1) {
          this.$message.error('已停诊,不能撤销')
          return
        }
        this.$confirm('是否确认撤销 <strong style="color: red">' + visitDate + visitTypeName + '</strong> 的排班计划?', '警告', {
          dangerouslyUseHTMLString: true,
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(function () {
          return revoke(scheduleId)
        }).then(() => {
          this.refresh()
          this.msgSuccess('撤销成功')
        })

      },
      //复制排班
      handleCopy(row, column, index) {
        const id = row[('scheduleId' + index)]
        if (!id) {
          this.$message.warning('未设置排班医生')
          return
        }
        this.$refs.copyForm.add(id)

      },
      //停诊
      handleStop(row, column, index) {
        const id = row[('scheduleId' + index)]
        if (!id) {
          this.$message.warning('未设置排班医生')
          return
        }
        if (row[('status' + index)] == 1) {
          this.$message.error('已停诊')
          return
        }
        const remain = row['remain' + index]
        const quantity = row['quantity' + index]

        if (remain && quantity && remain !== quantity) {
          this.$message.error('已有挂号,不允许停诊;')
          return
        }
        this.$refs.stopForm.add(id)
      },
      //替诊
      handleReplace(row, column, index) {
        const scheduleId = row[('scheduleId' + index)]
        if (!scheduleId) {
          this.$message.warning('未设置排班医生')
          return
        }
        if (row[('status' + index)] == 1) {
          this.$message.error('已停诊')
          return
        }
        if (row[('status' + index)] == 2) {
          this.$message.error('已替诊')
          return
        }
        const hisDeptId = this.queryParams.hisDeptId
        const doctorId = row.doctorId
        this.$refs.replaceForm.add(hisDeptId, doctorId, scheduleId)
      },
      handleAddNum(row, column, index) {
        const scheduleId = row[('scheduleId' + index)]
        if (!scheduleId) {
          this.$message.warning('未设置排班医生')
          return
        }
        if (row[('status' + index)] === 1) {
          this.$message.error('已停诊')
          return
        }
        const quantity = row['quantity' + index]
        this.$refs.plusForm.add(scheduleId, quantity)
      }
      ,
      handleSyncHisDoctorPlan() {
        this.$confirm('是否确认同步HIS排班？', '警告', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(function () {
          return syncHisDoctorPlan()
        }).then(() => {
          this.msgSuccess('同步HIS排班表成功')
          this.getList()
        })
      },
      //上周按钮
      prev() {
        this.currentWeekday = moment(this.currentWeekday).subtract(7, 'days')
        this.weekHeaderContent()
        this.createWeek()
        this.getList()
      },
      //下周按钮
      next() {
        this.currentWeekday = moment(this.currentWeekday).add(7, 'days')
        this.weekHeaderContent()
        this.createWeek()
        this.getList()
      },
    }
  }
</script>
