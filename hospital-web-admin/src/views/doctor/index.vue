<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="科室" prop="hisDeptId">
        <el-select v-model="queryParams.hisDeptId" placeholder="请选择科室" filterable clearable size="small">
          <el-option
            v-for="dict in deptOptions"
            :key="dict.dictValue"
            :label="dict.dictLabel"
            :value="dict.dictValue"
          />
        </el-select>
      </el-form-item>

      <el-form-item label="医生姓名" prop="doctorName">
        <el-input
          v-model="queryParams.doctorName"
          placeholder="请输入医生姓名"
          clearable
          size="small"
          @keyup.enter.native="handleQuery"
        />
      </el-form-item>
      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="医生状态" clearable size="small">
          <el-option
            v-for="dict in statusOptions"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>
      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          icon="el-icon-refresh"
          size="mini"
          :disabled="showSync"
          @click="handleSyncHis"
          v-hasPermi="['t:doctor:sync']"
        >同步数据
        </el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="list">
      <el-table-column label="ID" align="center" prop="id" width="80"/>
      <el-table-column label="his医生Id" align="center" prop="hisDoctorId" width="300"/>
      <el-table-column label="科室" align="center" prop="deptName"/>
      <el-table-column label="头像" align="center" prop="imageUrl">
        <template slot-scope="scope">
          <img v-if="scope.row.imageUrl" :src="scope.row.imageUrl" class="photo"/>
        </template>
      </el-table-column>
      <el-table-column label="姓名" align="center" prop="doctorName"/>
      <el-table-column label="编码" align="center" prop="doctorNumber"/>
      <el-table-column label="性别" align="center" prop="sex">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.sex == 0" type="success">男</el-tag>
          <el-tag v-if="scope.row.sex == 1" type="danger">女</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="职称" align="center" prop="professionalTitle"/>
      <el-table-column label="从业时间" align="center" prop="workDate"/>
      <el-table-column label="毕业学校" align="center" prop="school"/>
      <el-table-column label="特色专家" align="center" prop="school">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.special == 1" type="danger">特色专家</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status">
        <template slot-scope="scope">
          <el-switch
            v-model="scope.row.status"
            :active-value="0"
            :inactive-value="1"
            @change="handleStatusChange(scope.row)"
          ></el-switch>
        </template>
      </el-table-column>
      <el-table-column label="操作" align="center" class-name="small-padding fixed-width">
        <template slot-scope="scope">
          <el-button
            size="mini"
            type="text"
            icon="el-icon-edit"
            @click="handleUpdate(scope.row)"
            v-hasPermi="['t:doctor:update']"
          >修改
          </el-button>
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total>0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />

    <!-- 添加或修改岗位对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="form" :model="form" :rules="rules" label-width="100px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="科室" prop="deptName">
              <el-input v-model="form.deptName" placeholder="请输入科室名称" disabled/>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="12">
            <el-form-item label="医生照片" prop="imageUrl">
              <el-upload
                :show-file-list="false"
                :http-request="uploadSectionFile"
                accept=".png,.jpg"
                class="avatar-uploader"
                action="">
                <img v-if="form.imageUrl" :src="form.imageUrl" class="doctor-avatar">
                <i v-else class="el-icon-plus logo-uploader-icon"/>
              </el-upload>
            </el-form-item>
          </el-col>
        </el-row>
        <el-row>
          <el-col :span="12">
            <el-form-item label="姓名" prop="doctorName">
              <el-input v-model="form.doctorName" placeholder="请输入姓名"/>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="性别" prop="sex">
              <el-radio-group v-model="form.sex">
                <el-radio :label="0">男</el-radio>
                <el-radio :label="1">女</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="12">
            <el-form-item label="职称" prop="professionalTitle">
              <el-input v-model="form.professionalTitle" placeholder="请输入职称"/>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="特长" prop="speciality">
              <el-input v-model="form.speciality" placeholder="请输入医生特长"/>
            </el-form-item>
          </el-col>
        </el-row>


        <el-row>
          <el-col :span="12">
            <el-form-item label="毕业学校" prop="school">
              <el-input v-model="form.school" placeholder="请输入毕业学校"/>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="从业时间" prop="workDate">
              <el-date-picker
                v-model="form.workDate"
                type="date"
                placeholder="选择日期">
              </el-date-picker>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="12">
            <el-form-item label="是否特色专家" prop="special">
              <el-radio-group v-model="form.special">
                <el-radio :label="0">否</el-radio>
                <el-radio :label="1">是</el-radio>
              </el-radio-group>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="科室状态" prop="status">
              <el-select v-model="form.status" placeholder="请选择状态">
                <el-option v-for="item in statusOptions" :key="item.value" :value="item.value" :label="item.label"/>
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="24">
            <el-form-item label="专家介绍" prop="introduction">
              <avue-ueditor v-model="form.introduction" placeholder="请输入专家介绍"/>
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
  import { upload } from '@/api/file'
  import { list, changeStatus, getDeptOptions, syncHis, update } from '@/api/doctor'

  export default {
    name: 'Doctor',
    data() {
      return {
        // 遮罩层
        loading: true,
        showSync:false,
        // 显示搜索条件
        showSearch: true,
        // 总条数
        total: 0,
        list: [],
        // 弹出层标题
        title: '',
        // 是否显示弹出层
        open: false,
        deptOptions: [],
        // 状态数据字典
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
          hisDeptId: undefined,
          doctorName: undefined,
          status: undefined
        },
        // 表单参数
        form: {
          id: undefined,
          deptName: undefined,
          sex: undefined,
          imageUrl: undefined,
          special: undefined,
          speciality: undefined,
          workDate: undefined,
          school: undefined,
          professionalTitle: undefined,
          status: 0,
          introduction: undefined
        },
        // 表单校验
        rules: {
          doctorName: [
            { required: true, message: '姓名不能为空', trigger: 'blur' }
          ],
          sex: [
            { required: true, message: '性别不能为空', trigger: 'blur' }
          ],
          speciality: [
            { required: true, message: '特长不能为空', trigger: 'blur' }
          ],
          professionalTitle: [
            { required: true, message: '职称不能为空', trigger: 'blur' }
          ],
          workDate: [
            { required: true, message: '从业时间不能为空', trigger: 'blur' }
          ],
          school: [
            { required: true, message: '毕业学校不能为空', trigger: 'blur' }
          ],
          status: [
            { required: true, message: '状态不能为空', trigger: 'blur' }
          ]
        }
      }
    },
    created() {
      this.getList()
      //科室类型
      getDeptOptions().then(response => {
        this.deptOptions = response.data
      })

    },
    methods: {
      /** 查询岗位列表 */
      getList() {
        this.loading = true
        list(this.queryParams).then(response => {
          this.list = response.rows
          this.total = response.total
          this.loading = false
        })
      },
      // 取消按钮
      cancel() {
        this.open = false
        this.reset()
      },
      // 表单重置
      reset() {
        this.form = {
          id: undefined,
          deptName: undefined,
          sex: undefined,
          imageUrl: undefined,
          special: undefined,
          speciality: undefined,
          workDate: undefined,
          school: undefined,
          professionalTitle: undefined,
          status: 0,
          introduction: undefined
        }
        this.resetForm('form')
      },
      /** 搜索按钮操作 */
      handleQuery() {
        this.queryParams.pageNum = 1
        this.getList()
      },
      /** 重置按钮操作 */
      resetQuery() {
        this.resetForm('queryForm')
        this.handleQuery()
      },
      /** 修改按钮操作 */
      handleUpdate(row) {
        this.reset()
        Object.assign(this.form, row)
        this.open = true
        this.title = '修改医生'

      },
      /** 提交按钮 */
      submitForm: function() {
        this.$refs['form'].validate(valid => {
          if (valid) {
            update(this.form).then(resp => {
              this.msgSuccess('修改成功')
              this.open = false
              this.getList()
            })
          }
        })
      },
      /** 更改状态 */
      handleStatusChange(row) {
        let text = row.status === 0 ? '启用' : '停用'
        this.$confirm('确认要' + text + ' "' + row.doctorName + '" 医生吗?', '警告', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(function() {
          return changeStatus(row.id, row.status)
        }).then(() => {
          this.msgSuccess(text + '成功')
        }).catch(function() {
          row.status = row.status === 0 ? 1 : 0
        })
      },
      handleSyncHis() {
        this.showSync = true
        this.loading = true
        syncHis().then(() => {
          this.msgSuccess('同步His医生成功')
          this.getList()
          this.showSync = false
        })
      },
      uploadSectionFile(file) {
        const th = this
        const form = new FormData()
        form.append('file', file.file)
        upload(form).then(response => {
          th.form.imageUrl = response.data.url
        })
      }
    }
  }
</script>

<style>
  .avatar-uploader .el-upload {
    border: 1px dashed #d9d9d9;
    border-radius: 6px;
    cursor: pointer;
    position: relative;
    overflow: hidden;
  }

  .avatar-uploader .el-upload:hover {
    border-color: #409EFF;
  }

  .logo-uploader-icon {
    font-size: 28px;
    color: #8c939d;
    width: 100px;
    height: 100px;
    line-height: 100px;
    text-align: center;
  }

  .doctor-avatar {
    width: 100px;
    height: 100px;
    display: block;
  }

  .photo {
    width: 80px;
    height: 80px;
    display: block;
    border-radius: 50%;

  }
</style>
