<template>
  <el-dialog title="排班信息" :visible.sync="visible" width="50%">
    <el-form ref="dataForm" :rules="rules" :model="dataForm" label-width="100px">
      <el-row>
        <el-col :span="12">
          <el-form-item label="科室:" prop="deptId">
            <el-input v-model="dataForm.deptName" disabled/>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="医生:" prop="doctorId">
            <el-input v-model="dataForm.doctorName" disabled/>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="时段:" prop="visitType">
            <el-input v-model="dataForm.visitTypeName" disabled/>
          </el-form-item>
        </el-col>

        <el-col :span="12">
          <el-form-item label="日期:" prop="visitDate">
            <el-date-picker
              v-model="dataForm.visitDate"
              type="date"
              placeholder="选择日期" disabled>
            </el-date-picker>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="12">
          <el-form-item label="开始时间:" prop="beginTime">
            <el-time-select v-model="dataForm.beginTime"
                             :picker-options="timeSelectOptions"
                             format="HH:mm"
                             @change="validateEndTime"
                             placeholder="选择时间">
            </el-time-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="结束时间" prop="endTime">
            <el-time-select v-model="dataForm.endTime"
                            :picker-options="timeSelectOptions"
                            placeholder="选择时间">
            </el-time-select>
          </el-form-item>
        </el-col>
      </el-row>

      <el-row>
        <el-col :span="12">
          <el-form-item label="号源总数:" prop="totalNum">
            <el-input-number style="width:217px" v-model="dataForm.totalNum" :min="1" :max="100"></el-input-number>
          </el-form-item>
        </el-col>

        <el-col :span="12">
          <el-form-item label="号源间隔" prop="intervalMin">
            <el-select v-model="dataForm.intervalMin" placeholder="请选择">
              <el-option
                v-for="item in timeInterval"
                :key="item.value"
                :label="item.label"
                :value="item.value">
              </el-option>
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>

      <el-row>
        <el-col :span="12">
          <el-form-item label="是否专家号" prop="special">
            <el-radio-group v-model="dataForm.special">
              <el-radio :label="0">否</el-radio>
              <el-radio :label="1">是</el-radio>
            </el-radio-group>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="挂号类型" prop="regTypeId">
            <el-select v-model="dataForm.regTypeId" placeholder="请选择" disabled>
              <el-option
                v-for="item in typeOptions"
                :key="item.id"
                :label="item.name+'(￥'+item.registerFee+')'"
                :value="item.hisRegTypeId">
              </el-option>
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <span slot="footer" class="dialog-footer">
        <el-button @click="visible = false">取 消</el-button>
        <el-button type="primary" @click="handleSchedueSave">确 定</el-button>
    </span>
  </el-dialog>
</template>

<script>

  import {getRegisterTypeOptions} from '@/api/register-type'
  import {save} from '@/api/schedule'
  import {getScheduleConfig} from '@/api/schedule-config'

  export default {
    name: 'PlanForm',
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
        visible: false,
        //表单校验
        rules: {
          beginTime: [
            {required: true, message: '请选择开始时间', trigger: 'blur'}
          ],
          endTime: [
            {required: true, message: '请选择结束时间', trigger: 'blur'},
            {validator: this.validateTimeRange, trigger: 'change'}
          ],
          special: [
            {required: true, message: "请选择是否专家号", trigger: "blur"}
          ],
          totalNum: [
            {required: true, message: "请输入总号源数量", trigger: "blur"}
          ],
          intervalMin: [
            {required: true, message: "请输入号源间隔时间", trigger: "blur"}
          ],
          regTypeId: [
            {required: true, message: "请选择挂号类型", trigger: "blur"}
          ]

        },

        dataForm: {
          hisDeptId: undefined,
          deptName: undefined,
          doctorId: undefined,
          doctorName: undefined,
          visitDate: undefined,
          visitType: undefined,
          special: 0,
          intervalMin: undefined,
          totalNum: undefined,
          regTypeId: undefined,
          beginTime: undefined,
          endTime: undefined
        },
        typeOptions: [],
        timeSelectOptions: {},
        timeInterval: [
          {
            value: 30,
            label: '30分钟'
          },
          {
            value: 60,
            label: '60分钟'
          },
          {
            value: 90,
            label: '90分钟'
          },
          {
            value: 120,
            label: '120分钟'
          }
        ]

      }
    },
    created() {
      this.getRegisterTypeOptions()
    },
    methods: {
      validateTimeRange(rule, value, callback) {
        if (!this.dataForm.beginTime || !value) {
          callback()
          return
        }
        if (value <= this.dataForm.beginTime) {
          callback(new Error('结束时间必须晚于开始时间'))
          return
        }
        callback()
      },
      validateEndTime() {
        if (this.$refs.dataForm && this.dataForm.endTime) {
          this.$refs.dataForm.validateField('endTime')
        }
      },
      reset() {
        this.dataForm = {
          hisDeptId: undefined,
          deptName: undefined,
          doctorId: undefined,
          doctorName: undefined,
          visitDate: undefined,
          visitType: undefined,
          special: 0,
          intervalMin: undefined,
          totalNum: undefined,
          regTypeId: this.getNormalRegisterTypeId(),
          beginTime: undefined,
          endTime: undefined
        }

      },
      add(row) {

        this.reset()
        Object.assign(this.dataForm, row)
        this.dataForm.regTypeId = this.getNormalRegisterTypeId()

        getScheduleConfig(row.visitType).then(response => {
          Object.assign(this.dataForm, response.data)
          this.dataForm.regTypeId = this.getNormalRegisterTypeId()
        })
        if (row.visitType == 1) {
          this.timeSelectOptions = {
            start: '06:30',
            step: '00:30',
            end: '12:00'
          }
        }
        if (row.visitType == 2) {

          this.timeSelectOptions = {
            start: '12:00',
            step: '00:30',
            end: '18:30'
          }
        }
        if (row.visitType == 3) {

          this.timeSelectOptions = {
            start: '18:30',
            step: '00:30',
            end: '23:30'
          }
        }
        this.visible = true

      },
      getRegisterTypeOptions() {
        getRegisterTypeOptions().then(response => {
          this.typeOptions = response.data
          this.dataForm.regTypeId = this.getNormalRegisterTypeId()
        })
      },
      getNormalRegisterTypeId() {
        const normalType = this.typeOptions.find(item => item.name === '普通')
        return normalType ? normalType.hisRegTypeId : undefined
      },
      handleSchedueSave() {
        this.dataForm.regTypeId = this.getNormalRegisterTypeId()
        this.$refs['dataForm'].validate(valid => {
          if (valid) {
            save(this.dataForm).then(response => {
              this.msgSuccess('新增成功')
              this.visible = false
              this.$parent.refresh()
            })
          }
        })
      }
    }
  }
</script>
