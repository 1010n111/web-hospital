<template>
  <el-dialog title="停诊信息" :visible.sync="visible" width="50%">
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
            <el-select v-model="dataForm.visitType" placeholder="请选择" disabled>
              <el-option
                v-for="item in visitTypeOptions"
                :key="item.value"
                :label="item.label"
                :value="item.value">
              </el-option>
            </el-select>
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
                            placeholder="选择时间"
                            disabled
            >
            </el-time-select>
          </el-form-item>
        </el-col>
        <el-col :span="12">
          <el-form-item label="结束时间" prop="endTime">
            <el-time-select v-model="dataForm.endTime"
                            :picker-options="timeSelectOptions"
                            placeholder="选择时间"
                            disabled
            >
            </el-time-select>
          </el-form-item>
        </el-col>
      </el-row>

      <el-row>
        <el-col :span="12">
          <el-form-item label="号源总数:" prop="totalNum">
            <el-input-number style="width:217px" v-model="dataForm.totalNum" :min="1" :max="100" disabled/>
          </el-form-item>
        </el-col>

        <el-col :span="12">
          <el-form-item label="号源间隔" prop="intervalMin">
            <el-select v-model="dataForm.intervalMin" placeholder="请选择" disabled>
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
            <el-radio-group v-model="dataForm.special" disabled>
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
                :key="item.hisRegTypeId"
                :label="item.name+'(￥'+item.registerFee+')'"
                :value="item.hisRegTypeId">
              </el-option>
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
      <el-row>
        <el-col :span="24">
          <el-form-item label="停诊原因" prop="reason">
            <el-input
              type="textarea"
              :rows="4"
              placeholder="请输入停诊原因"
              v-model="dataForm.reason">
            </el-input>
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <span slot="footer" class="dialog-footer">
        <el-button @click="visible = false">取 消</el-button>
        <el-button type="primary" @click="handleSchedueStop">确 定</el-button>
    </span>
  </el-dialog>
</template>

<script>

  import { getRegisterTypeOptions } from '@/api/register-type'
  import { stop, getById } from '@/api/schedule'

  export default {
    name: 'StopForm',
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
        //表单校验
        rules: {
          beginTime: [
            { required: true, message: '请选择开始时间', trigger: 'blur' }
          ],
          endTime: [
            { required: true, message: '请选择结束时间', trigger: 'blur' }
          ],
          special: [
            { required: true, message: '请选择是否专家号', trigger: 'blur' }
          ],
          totalNum: [
            { required: true, message: '请输入总号源数量', trigger: 'blur' }
          ],
          intervalMin: [
            { required: true, message: '请输入号源间隔时间', trigger: 'blur' }
          ],
          regTypeId: [
            { required: true, message: '请选择挂号类型', trigger: 'blur' }
          ],
          reason: [
            { required: true, message: '请输入停诊原因', trigger: 'blur' }
          ]

        },
        dataForm: {
          reason: undefined
        },
        copyOptions: [],
        typeOptions: [],
        timeSelectOptions: {},
        visitTypeOptions: [
          {
            value: 1,
            label: '上午'
          },
          {
            value: 2,
            label: '下午'
          },
          {
            value: 3,
            label: '晚上'
          }
        ],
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
      reset() {
        this.dataForm = {}
      },
      add(id) {
        this.reset()
        this.getById(id)
        this.visible = true

      },
      getById(id) {
        getById(id).then(response => {
          this.dataForm = response.data
        })
      },
      getRegisterTypeOptions() {
        getRegisterTypeOptions().then(response => {
          this.typeOptions = response.data
        })
      },
      handleSchedueStop() {
        this.$refs['dataForm'].validate(valid => {
          if (valid) {
            const id = this.dataForm.id
            const reason = this.dataForm.reason
            stop({ id, reason }).then(response => {
              this.msgSuccess('停诊成功')
              this.visible = false
              this.afterSubmit()
            })
          }
        })
      }
    }
  }
</script>
