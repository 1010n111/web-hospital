<template>
  <div class="app-container">
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['t:schedule:config:save']"
        >新增
        </el-button>
      </el-col>
    </el-row>

    <el-table v-loading="loading" :data="list">
      <el-table-column label="编号" align="center" prop="id"/>
      <el-table-column label="时间段" align="center" prop="visitType">
        <template slot-scope="scope">
          <span v-if="scope.row.visitType ==1">上午</span>
          <span v-if="scope.row.visitType ==2">下午</span>
          <span v-if="scope.row.visitType ==3">晚上</span>
        </template>
      </el-table-column>
      <el-table-column label="开始时间" align="center" prop="beginTime"/>
      <el-table-column label="结束时间" align="center" prop="endTime"/>
      <el-table-column label="总号源" align="center" prop="totalNum"/>
      <el-table-column label="号源间隔(分钟)" align="center" prop="intervalMin"/>
      <el-table-column label="状态" align="center" prop="status" width="180">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.status==0" type="success">启用</el-tag>
          <el-tag v-if="scope.row.status==1" type="danger">禁用</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['t:schedule:config:update']"
          >修改
          </el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['t:schedule:config:remove']"
          >删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 添加或修改参数配置对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="dataForm" :model="dataForm" :rules="rules" label-width="80px">
        <el-row :gutter="20">
          <el-col :xs="24" :sm="12">
            <el-form-item label="时间段" prop="visitType">
              <el-select style="width: 100%" v-model="dataForm.visitType" placeholder="请选择时间段" @change="handleVisitTypeChange">
                <el-option v-for="item in visitTypeOptions" :key="item.value" :value="item.value" :label="item.label"/>
              </el-select>
            </el-form-item>
          </el-col>

          <el-col :xs="24" :sm="12">
            <el-form-item label="状态" prop="status">
              <el-select style="width: 100%" v-model="dataForm.status" placeholder="请选择状态">
                <el-option v-for="item in statusOptions" :key="item.value" :value="item.value" :label="item.label"/>
              </el-select>
            </el-form-item>
          </el-col>

          <el-col :xs="24" :sm="12">
            <el-form-item label="开始时间" prop="beginTime">
              <el-time-select
                style="width: 100%"
                ref="beginTime"
                v-model="dataForm.beginTime"
                format="HH:mm"
                value-format="HH:mm"
                @change="validateEndTime"
                :picker-options="beginTimePickerOptions"
                placeholder="选择时间"
                >
              </el-time-select>
            </el-form-item>
          </el-col>

          <el-col :xs="24" :sm="12">
            <el-form-item label="结束时间" prop="endTime">
              <el-time-select
                style="width: 100%"
                v-model="dataForm.endTime"
                format="HH:mm"
                value-format="HH:mm"
                :picker-options="endTimePickerOptions"
                placeholder="选择结束时间">
              </el-time-select>
            </el-form-item>
          </el-col>

          <el-col :xs="24" :sm="12">
            <el-form-item label="总号源" prop="totalNum">
              <el-input-number style="width: 100%" v-model="dataForm.totalNum" placeholder="请输入总号源"/>
            </el-form-item>
          </el-col>

          <el-col :xs="24" :sm="12">
            <el-form-item label="号源间隔" prop="intervalMin">
              <el-select style="width: 100%" v-model="dataForm.intervalMin" placeholder="请选择">
                <el-option
                  v-for="item in intervalMinOptions"
                  :key="item.value"
                  :label="item.label"
                  :value="item.value">
                </el-option>
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
  import {deleteById, getById, list, save, update} from "@/api/schedule-config";

  export default {
    name: "ScheduleConfig",
    data() {
      return {
        // 遮罩层
        loading: true,
        // 总条数
        total: 0,
        // 参数表格数据
        list: [],
        // 弹出层标题
        title: "",
        // 是否显示弹出层
        open: false,
        intervalMinOptions: [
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
        ],
        visitTypeOptions: [
          {
            value: 1,
            label: '上午'
          },

          {
            value: 2,
            label: '下午'
          }
          // ,
          // {
          //   value: 3,
          //   label: '晚上'
          // }
        ],
        scheduleTimeRanges: {
          '1': {
            start: '08:00',
            end: '12:00'
          },
          '2': {
            start: '14:00',
            end: '17:30'
          },
          '3': {
            start: '18:30',
            end: '23:30'
          }
        },
        statusOptions: [
          {
            value: 0,
            label: '启用'
          },
          {
            value: 1,
            label: '禁用'
          }

        ],
        // 查询参数
        queryParams: {
          pageNum: 1,
          pageSize: 10,
        },
        startTime: '',
        endTime: '',
        // 表单参数
        dataForm: {
          visitType: undefined,
          beginTime: undefined,
          endTime: undefined,
          intervalMin: undefined,
          status: undefined,
        },
        // 表单校验
        rules: {
          visitType: [
            {required: true, message: "参数不能为空", trigger: "change"}
          ],
          beginTime: [
            {required: true, message: "参数不能为空", trigger: "change"}
          ],
          endTime: [
            {required: true, message: "参数不能为空", trigger: "change"},
            {validator: this.validateTimeRange, trigger: "change"}
          ],
          totalNum: [
            {required: true, message: "参数不能为空", trigger: "blur"}
          ],
          intervalMin: [
            {required: true, message: "参数不能为空", trigger: "blur"}
          ],
          status: [
            {required: true, message: "参数不能为空", trigger: "blur"}
          ]
        }
      };
    },
    computed: {
      currentScheduleRange() {
        return this.getVisitTypeRange(this.dataForm.visitType) || this.getVisitTypeRange(1);
      },
      beginTimePickerOptions() {
        return {
          start: this.currentScheduleRange.start,
          step: '00:30',
          end: this.currentScheduleRange.end
        };
      },
      endTimePickerOptions() {
        const options = {
          start: this.currentScheduleRange.start,
          step: '00:30',
          end: this.currentScheduleRange.end
        };
        if (this.dataForm.beginTime) {
          options.minTime = this.dataForm.beginTime;
        }
        return options;
      }
    },
    created() {
      this.getList();
    },
    methods: {
      getVisitTypeRange(visitType) {
        return this.scheduleTimeRanges[String(visitType)];
      },
      handleVisitTypeChange(visitType) {
        const range = this.getVisitTypeRange(visitType);
        if (!range) {
          this.dataForm.beginTime = undefined;
          this.dataForm.endTime = undefined;
          return;
        }
        this.dataForm.beginTime = range.start;
        this.dataForm.endTime = range.end;
        this.validateEndTime();
      },
      parseTimeToMinutes(time) {
        if (!time) {
          return NaN;
        }
        const match = /^(\d{1,2}):(\d{2})$/.exec(time);
        if (!match) {
          return NaN;
        }
        const hours = Number(match[1]);
        const minutes = Number(match[2]);
        if (hours < 0 || hours > 23 || minutes < 0 || minutes > 59) {
          return NaN;
        }
        return hours * 60 + minutes;
      },
      validateTimeRange(rule, value, callback) {
        const beginMinutes = this.parseTimeToMinutes(this.dataForm.beginTime);
        const endMinutes = this.parseTimeToMinutes(value);
        if (Number.isNaN(beginMinutes) || Number.isNaN(endMinutes)) {
          callback();
          return;
        }
        if (endMinutes <= beginMinutes) {
          callback(new Error('结束时间必须晚于开始时间'));
          return;
        }
        callback();
      },
      validateEndTime() {
        if (this.$refs.dataForm && this.dataForm.endTime) {
          this.$refs.dataForm.validateField('endTime');
        }
      },
      /** 查询参数列表 */
      getList() {
        this.loading = true;
        list(this.queryParams).then(response => {
            this.list = response.data;
            this.loading = false;
          }
        );
      },
      // 取消按钮
      cancel() {
        this.open = false;
        this.reset();
      },
      // 表单重置
      reset() {
        this.dataForm = {
          id: undefined,
          visitType: undefined,
          beginTime: undefined,
          endTime: undefined,
          totalNum: undefined,
          intervalMin: undefined,
          status: undefined,
        };
        this.$nextTick(() => {
          if (this.$refs.dataForm) {
            this.$refs.dataForm.clearValidate();
          }
        });
        this.open = false;
      },
      /** 新增按钮操作 */
      handleAdd() {
        this.reset();
        this.open = true;
        this.title = "添加";
      },
      /** 修改按钮操作 */
      handleUpdate(row) {
        this.reset();
        Object.assign(this.dataForm, row);
        ['visitType', 'status', 'intervalMin'].forEach(field => {
          if (this.dataForm[field] !== undefined && this.dataForm[field] !== null && this.dataForm[field] !== '') {
            this.dataForm[field] = Number(this.dataForm[field])
          }
        })
        this.open = true;
        this.title = "修改";
      },
      /** 提交按钮 */
      submitForm: function () {
        this.$refs["dataForm"].validate(valid => {
          if (valid) {
            const beginMinutes = this.parseTimeToMinutes(this.dataForm.beginTime);
            const endMinutes = this.parseTimeToMinutes(this.dataForm.endTime);
            if (!Number.isNaN(beginMinutes) && !Number.isNaN(endMinutes) && endMinutes <= beginMinutes) {
              this.msgError("结束时间必须晚于开始时间");
              return;
            }
            if (this.dataForm.id != undefined) {
              update(this.dataForm).then(response => {
                this.msgSuccess("修改成功");
                this.open = false;
                this.getList();
              });
            } else {
              save(this.dataForm).then(response => {
                this.msgSuccess("新增成功");
                this.open = false;
                this.getList();
              });
            }
          }
        });
      },
      /** 删除按钮操作 */
      handleDelete(row) {
        const id = row.id;
        this.$confirm('是否确认删除参数编号为"' + id + '"的数据项?', "警告", {
          confirmButtonText: "确定",
          cancelButtonText: "取消",
          type: "warning"
        }).then(function () {
          return deleteById(id);
        }).then(() => {
          this.getList();
          this.msgSuccess("删除成功");
        })
      }
    }
  };
</script>
