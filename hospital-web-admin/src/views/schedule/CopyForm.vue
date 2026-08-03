<template>
  <el-dialog title="复制排班信息" :visible.sync="visible" width="50%">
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
          <el-form-item label="复制类型" prop="copyType">
            <el-select v-model="dataForm.copyType" placeholder="请选择复制类型" @change="changeCopyType">
              <el-option label="按天" :value="0"/>
              <el-option label="按月" :value="1"/>
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>

      <el-row>
        <el-col :span="24">
          <el-form-item label="复制日期" prop="copyDate">
            <el-select v-model="dataForm.copyDate" multiple placeholder="请选择" style="width: 100%" clearable>
              <el-option

                v-for="item in copyOptions"
                :key="item.value"
                :label="item.label"
                :value="item.value">
              </el-option>
            </el-select>
          </el-form-item>
        </el-col>
      </el-row>
    </el-form>
    <span slot="footer" class="dialog-footer">
        <el-button @click="visible = false">取 消</el-button>
        <el-button type="primary" @click="handleSchedueCopy">确 定</el-button>
    </span>
  </el-dialog>
</template>

<script>

  import {getRegisterTypeOptions} from '@/api/register-type'
  import {copy, getNotScheduleDates, getById} from '@/api/schedule'

  export default {
    name: 'CopyForm',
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
            {required: true, message: '请选择开始时间', trigger: 'blur'}
          ],
          endTime: [
            {required: true, message: '请选择结束时间', trigger: 'blur'}
          ],
          special: [
            {required: true, message: '请选择是否专家号', trigger: 'blur'}
          ],
          totalNum: [
            {required: true, message: '请输入总号源数量', trigger: 'blur'}
          ],
          intervalMin: [
            {required: true, message: '请输入号源间隔时间', trigger: 'blur'}
          ],
          regTypeId: [
            {required: true, message: '请选择挂号类型', trigger: 'blur'}
          ],
          copyType: [
            {required: true, message: '请选择复制类型', trigger: 'blur'}
          ],
          copyDate: [
            {required: true, message: '请选择复制日期', trigger: 'blur'}
          ]

        },
        dataForm: {
          copyType: 0,
          copyDate: []
        },
        cacheOptions: [],
        copyOptions: [],
        copyMonthOptions: [
          {
            value: 1,
            label: '一月'
          }, {
            value: 2,
            label: '二月'
          }, {
            value: 3,
            label: '三月'
          }, {
            value: 4,
            label: '四月'
          }, {
            value: 5,
            label: '五月'
          }, {
            value: 6,
            label: '六月'
          }, {
            value: 7,
            label: '七月'
          }, {
            value: 8,
            label: '八月'
          }, {
            value: 9,
            label: '九月'
          }, {
            value: 10,
            label: '十月'
          }, {
            value: 11,
            label: '十一月'
          }, {
            value: 12,
            label: '十二月'
          }
        ],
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
        this.dataForm = {
          copyType: 0
        }
      },
      add(id) {
        this.reset()

        this.getNotScheduleDates(id)
        this.getById(id)
        this.visible = true

      },
      getById(id) {
        getById(id).then(response => {
          this.dataForm = response.data
        })
      },
      getNotScheduleDates(id) {
        getNotScheduleDates(id).then(response => {
          this.copyOptions = response.data
          this.cacheOptions = this.copyOptions
        })
      },
      getRegisterTypeOptions() {
        getRegisterTypeOptions().then(response => {
          this.typeOptions = response.data
        })
      },
      handleSchedueCopy() {


        this.$refs['dataForm'].validate(valid => {
          if (valid) {
            let loading = this.$loading({
              lock:true,
              text:"提交中，请稍候...",
              background:'rgba(0,0,0,0.5)'
            })

            const id = this.dataForm.id;
            const copyType = this.dataForm.copyType;
            const copyDates = this.dataForm.copyDate.join(",");
            copy({id, copyType,copyDates}).then(response => {
              this.msgSuccess('复制成功')
              loading.close()
              this.visible = false
              this.$parent.refresh()
            })
          }
        })
      },
      changeCopyType(val) {

        if (val == 0) {
          this.copyOptions = this.cacheOptions
        }
        if (val == 1) {
          const  m = new Date().getMonth();
          this.copyOptions = this.copyMonthOptions.filter((item) => item.value > m)
        }
      }
    }
  }
</script>
