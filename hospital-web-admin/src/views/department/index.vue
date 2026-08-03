<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="科室类型" prop="deptType">
        <el-select v-model="queryParams.deptType" placeholder="科室类型" clearable size="small">
          <el-option
            v-for="dict in deptTypeOptions"
            :key="dict.dictValue"
            :label="dict.dictLabel"
            :value="dict.dictValue"
          />
        </el-select>
      </el-form-item>

      <el-form-item label="状态" prop="status">
        <el-select v-model="queryParams.status" placeholder="科室状态" clearable size="small">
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
          v-hasPermi="['t:department:sync']"
        >同步数据
        </el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="list">
      <el-table-column label="ID" align="center" prop="id" width="100"/>
      <el-table-column label="his科室Id" align="center" prop="hisDeptId" width="300"/>
      <el-table-column label="科室类型" align="center" prop="deptType" :formatter="deptTypeFormat"/>
      <el-table-column label="科室照片" align="center" prop="imageUrl">
        <template slot-scope="scope">
          <img v-if="scope.row.imageUrl" :src="scope.row.imageUrl" class="photo"/>
        </template>
      </el-table-column>
      <el-table-column label="科室名称" align="center" prop="deptName"/>
      <el-table-column label="科室编码" align="center" prop="code"/>
      <el-table-column label="科室电话" align="center" prop="telephone"/>
      <el-table-column label="特色专科" align="center" prop="special">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.special == 1" type="danger">特色专科</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.status == 0" type="success">启用</el-tag>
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
            v-hasPermi="['t:department:update']"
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

    <!-- 修改-->
    <el-dialog :title="title" :visible.sync="open" width="50%">
      <el-form ref="form" :model="form" :rules="rules" label-width="110px">
        <el-form-item label="科室名称" prop="deptName">
          <el-input v-model="form.deptName" placeholder="请输入科室名称"/>
        </el-form-item>

        <el-form-item label="科室类型" prop="deptType">
          <el-select v-model="form.deptType" placeholder="请选择科室类型" clearable>
            <el-option v-for="item in deptTypeOptions" :key="item.dictValue" :value="item.dictValue"
                       :label="item.dictLabel"/>
          </el-select>
        </el-form-item>
        <el-form-item label="科室照片" prop="imageUrl">
          <el-upload
            :show-file-list="false"
            :http-request="uploadSectionFile"
            accept=".png,.jpg"
            class="avatar-uploader"
            action="">
            <img v-if="form.imageUrl" :src="form.imageUrl" class="logo">
            <i v-else class="el-icon-plus logo-uploader-icon"/>
          </el-upload>
        </el-form-item>

        <el-form-item label="服务热线" prop="telephone">
          <el-input v-model="form.telephone" placeholder="请输入医院地址"/>
        </el-form-item>

        <el-form-item label="科室位置" prop="position">
          <el-input v-model="form.position" placeholder="请输入科室位置"/>
        </el-form-item>

        <el-form-item label="是否特色专科" prop="special">
          <el-radio-group v-model="form.special">
            <el-radio :label="0">否</el-radio>
            <el-radio :label="1">是</el-radio>
          </el-radio-group>
        </el-form-item>


        <el-form-item label="科室状态" prop="status">
          <el-select v-model="form.status" placeholder="请选择状态">
            <el-option v-for="item in statusOptions" :key="item.value" :value="item.value" :label="item.label"/>
          </el-select>
        </el-form-item>

        <el-form-item label="科室介绍" prop="introduction">
          <avue-ueditor v-model="form.introduction" placeholder="请输入科室介绍"/>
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
  import { upload } from '@/api/file'
  import { list, update, syncHis } from '@/api/department'

  export default {
    name: 'Department',
    data() {
      return {
        // 遮罩层
        loading: true,
        // 显示搜索条件
        showSearch: true,
        // 总条数
        total: 0,
        showSync:false,
        list: [],
        // 弹出层标题
        title: '',
        // 是否显示弹出层
        open: false,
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
        //科室类型数据
        deptTypeOptions: [],
        // 查询参数
        queryParams: {
          pageNum: 1,
          pageSize: 10,
          deptType: undefined,
          status: undefined

        },
        // 表单参数
        form: {
          id: undefined,
          deptName: undefined,
          deptType: undefined,
          telephone: undefined,
          imageUrl: undefined,
          position: undefined,
          special: undefined,
          status: 0,
          introduction: undefined

        },
        // 表单校验
        rules: {}
      }
    },
    created() {
      this.getList()
      this.getDicts('dept_type').then(response => {
        this.deptTypeOptions = response.data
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
      //状态
      deptTypeFormat(row, column) {
        return this.selectDictLabel(this.deptTypeOptions, row.deptType)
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
          deptType: undefined,
          telephone: undefined,
          imageUrl: undefined,
          position: undefined,
          special: undefined,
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
      handleSyncHis() {
        this.showSync = true
        this.loading = true
        syncHis().then(() => {
          this.msgSuccess('同步His科室成功')
          this.getList()
          this.showSync = false
        })
      },
      /** 修改按钮操作 */
      handleUpdate(row) {
        this.reset()
        Object.assign(this.form, row)
        let deptType = this.form.deptType
        if (deptType) {
          this.form.deptType = deptType + ''
        }
        this.open = true
        this.title = '修改科室'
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
      }
      ,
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
    width: 100px;
    height: 100px;
  }

  .avatar-uploader .el-upload:hover {
    border-color: #409EFF;
  }

  .photo {
    width: 80px;
    height: 80px;
    display: block;
    border-radius: 50%;
  }

  .logo-uploader-icon {
    font-size: 28px;
    color: #8c939d;
    width: 100px;
    height: 100px;
    line-height: 100px;
    text-align: center;
  }

  .logo {
    width: 100px;
    height: 100px;
    display: block;
  }
</style>
