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
          v-hasPermi="['t:hospital:notice:save']"
        >新增
        </el-button>
      </el-col>
    </el-row>

    <el-table v-loading="loading" :data="list" class="tableLimit">
      <el-table-column label="ID" align="center" prop="id"/>
      <el-table-column label="标题" align="center" prop="title"/>
      <el-table-column label="内容" align="center" prop="content"  width="220px"  :show-overflow-tooltip="true">
        <template slot-scope="scope">
          <div v-html="scope.row.content" show-overflow-tooltip></div>
        </template>
      </el-table-column>
      <el-table-column label="发布状态" align="center" prop="publishStatus">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.publishStatus == 0" type="success">未发布</el-tag>
          <el-tag v-if="scope.row.publishStatus == 1" type="danger">已发布</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="发布时间" align="center" prop="publishTime"/>
      <el-table-column label="截止日期" align="center" prop="expireTime"/>
      <el-table-column label="状态" align="center" prop="status" width="180">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.status == 0" type="success">有效</el-tag>
          <el-tag v-if="scope.row.status == 1" type="danger">禁用</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['t:hospital:notice:update']"
          >修改
          </el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['t:hospital:notice:remove']"
          >删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 添加或修改参数配置对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="dataForm" :model="dataForm" :rules="rules" label-width="80px">
        <el-form-item label="标题" prop="title">
          <el-input v-model="dataForm.title" placeholder="请输入公告标题"/>
        </el-form-item>

        <el-form-item label="发布时间" prop="publishTime">
          <el-date-picker
            v-model="dataForm.publishTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="发布时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="发布状态" prop="publishStatus">
          <el-select v-model="dataForm.publishStatus" placeholder="请选择状态">
            <el-option :value="0" label="未发布"/>
            <el-option :value="1" label="已发布"/>
          </el-select>
        </el-form-item>

        <el-form-item label="截止时间" prop="expireTime">
          <el-date-picker
            v-model="dataForm.expireTime"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="发布时间">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="公告状态" prop="publishStatus">
          <el-select v-model="dataForm.status" placeholder="请选择状态">
            <el-option :value="0" label="有效"/>
            <el-option :value="1" label="禁用"/>
          </el-select>
        </el-form-item>

        <el-form-item label="公告内容" prop="content">
          <avue-ueditor v-model="dataForm.content" placeholder="请输入公告内容"/>
        </el-form-item>

      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>
  </div>
</template>

<script>
  import { list, save, update, deleteById, getById } from '@/api/hospital-notice'

  export default {
    name: 'HospitalNotice',
    data() {
      return {
        // 遮罩层
        loading: true,
        // 导出遮罩层
        exportLoading: false,
        // 选中数组
        ids: [],
        // 非单个禁用
        single: true,
        // 非多个禁用
        multiple: true,
        // 显示搜索条件
        showSearch: true,
        // 总条数
        total: 0,
        // 参数表格数据
        list: [],
        // 弹出层标题
        title: '',
        // 是否显示弹出层
        open: false,
        levelOptions: [
          {
            value: 3,
            label: '三级'
          },
          {
            value: 2,
            label: '二级'
          },
          {
            value: 1,
            label: '一级'
          }

        ],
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
        //父级医院
        parentHospitalOptions: [],
        // 类型数据字典
        typeOptions: [],
        // 日期范围
        dateRange: [],
        // 查询参数
        queryParams: {
          pageNum: 1,
          pageSize: 10
        },
        previewVisible: false,
        previewImage: undefined,
        fileList: [],
        // 表单参数
        dataForm: {
          logo: undefined
        },
        // 表单校验
        rules: {
          title: [
            { required: true, message: '公告标题不能为空', trigger: 'blur' }
          ],
          content: [
            { required: true, message: '公告内容不能为空', trigger: 'blur' }
          ],
          publishStatus: [
            { required: true, message: '发布状态不能为空', trigger: 'blur' }
          ],
          publishTime: [
            { required: true, message: '发布时间不能为空', trigger: 'blur' }
          ],
          expireTime: [
            { required: true, message: '截止时间不能为空', trigger: 'blur' }
          ],
          status: [
            { required: true, message: '状态不能为空', trigger: 'blur' }
          ]
        }
      }
    },
    created() {
      this.getList()
    },
    methods: {
      /** 查询参数列表 */
      getList() {
        this.loading = true
        list(this.queryParams).then(response => {
            this.list = response.rows
            this.total  =response.total
            this.loading = false
          }
        )
      },
      // 参数系统内置字典翻译
      typeFormat(row, column) {
        return this.selectDictLabel(this.typeOptions, row.configType)
      },
      // 取消按钮
      cancel() {
        this.open = false
        this.reset()
      },
      // 表单重置
      reset() {
        this.dataForm = {
          logo: undefined
        }
        this.resetForm('dataForm')
      },
      /** 新增按钮操作 */
      handleAdd() {
        this.reset()
        this.open = true
        this.fileList = []
        this.title = '添加'
      },
      // 多选框选中数据
      handleSelectionChange(selection) {
        this.ids = selection.map(item => item.configId)
        this.single = selection.length != 1
        this.multiple = !selection.length
      },
      /** 修改按钮操作 */
      handleUpdate(row) {
        console.log(row)
        this.reset()
        this.fileList = []
        const id = row.id
        getById(id).then(response => {
          this.dataForm = response.data
          this.open = true
          this.title = '修改'
        })
      },
      /** 提交按钮 */
      submitForm: function() {
        this.$refs['dataForm'].validate(valid => {
          if (valid) {
            if (this.dataForm.id != undefined) {
              update(this.dataForm).then(response => {
                this.msgSuccess('修改成功')
                this.open = false
                this.getList()
              })
            } else {
              save(this.dataForm).then(response => {
                this.msgSuccess('新增成功')
                this.open = false
                this.getList()
              })
            }
          }
        })
      },
      /** 删除按钮操作 */
      handleDelete(row) {
        const id = row.id
        this.$confirm('是否确认删除参数编号为"' + id + '"的数据项?', '警告', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(function() {
          return deleteById(id)
        }).then(() => {
          this.getList()
          this.msgSuccess('删除成功')
        })
      },
      /** 清理缓存按钮操作 */
      handleClearCache() {
        clearCache().then(response => {
          this.msgSuccess('清理成功')
        })
      }
    }
  }
</script>
<style>

  .tableLimit tr td .cell {
    overflow: hidden;
    text-overflow: ellipsis;
    display: -webkit-box;
    -webkit-line-clamp: 1; /*可以显示的行数，超出部分用...表示 */
    -webkit-box-orient: vertical;
  }
</style>
