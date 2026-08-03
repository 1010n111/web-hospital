<template>
  <div class="app-container">

    <el-form :model="queryParams" ref="queryForm" :inline="true" v-show="showSearch" label-width="50px">
      <el-form-item label="类型" prop="type">
        <el-select v-model="queryParams.type" placeholder="科室类型" clearable size="small">
          <el-option
            v-for="dict in typeOptions"
            :key="dict.value"
            :label="dict.label"
            :value="dict.value"
          />
        </el-select>
      </el-form-item>

      <el-form-item label="标题" prop="title">
        <el-input
          v-model="queryParams.title"
          placeholder="标题"
          clearable
          size="small"
        />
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
          plain
          icon="el-icon-plus"
          size="mini"
          @click="handleAdd"
          v-hasPermi="['t:information:save']"
        >新增
        </el-button>
      </el-col>
    </el-row>


    <el-table v-loading="loading" :data="list" class="tableLimit">
      <el-table-column label="ID" align="center" prop="id" width="50"/>
      <el-table-column label="类型" align="center" prop="type" :formatter="typeFormat"/>
      <el-table-column label="封面" align="center" prop="imageUrl">
        <template slot-scope="scope">
          <img v-if="scope.row.imageUrl" :src="scope.row.imageUrl" class="photo"/>
        </template>
      </el-table-column>
      <el-table-column label="标题" align="center" prop="title"/>
      <el-table-column label="内容" align="center" prop="content" width="220px" :show-overflow-tooltip="true">
        <template slot-scope="scope">
          <div v-html="scope.row.content" show-overflow-tooltip></div>
        </template>
      </el-table-column>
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
            v-hasPermi="['t:information:update']"
          >修改
          </el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['t:information:remove']"
          >删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 添加或修改参数配置对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="dataForm" :model="dataForm" :rules="rules" label-width="80px">

        <el-form-item label="资讯类型" prop="type">
          <el-select v-model="dataForm.type" placeholder="请选择资讯类型">
            <el-option v-for="item in typeOptions" :key="item.value" :value="item.value" :label="item.label"/>
          </el-select>
        </el-form-item>

        <el-form-item label="标题" prop="title">
          <el-input v-model="dataForm.title" placeholder="请输入标题"/>
        </el-form-item>


        <el-form-item label="封面" prop="imageUrl">
          <el-upload
            :show-file-list="false"
            :http-request="uploadSectionFile"
            accept=".png,.jpg"
            class="avatar-uploader"
            action="">
            <img v-if="dataForm.imageUrl" :src="dataForm.imageUrl" class="logoxxx">
            <i v-else class="el-icon-plus logo-uploader-icon"/>
          </el-upload>
        </el-form-item>

        <el-form-item label="状态" prop="status">
          <el-select v-model="dataForm.status" placeholder="请选择状态">
            <el-option v-for="item in statusOptions" :key="item.value" :value="item.value" :label="item.label"/>
          </el-select>
        </el-form-item>


        <el-form-item label="内容" prop="content">
          <avue-ueditor v-model="dataForm.content" :options="options" placeholder="请输入内容"></avue-ueditor>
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
  import {upload} from '@/api/file'
  import {list, save, update, deleteById, getById} from '@/api/information'

  export default {
    name: 'Information',
    data() {
      return {
        options: {
          //普通图片上传
          action:  process.env.VUE_APP_BASE_API+"/common/upload",
          customConfig: {},//wangEditor编辑的配置
          props: {
            home: '',
            res: "data",
            url: "url"
          }
        },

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
        //1-最新文章；2-医院新闻；3-医疗保险；4-健康科普；5-就医指南
        typeOptions: [
          {
            value: 1,
            label: '最新文章'
          },
          {
            value: 2,
            label: '医院新闻'
          },
          {
            value: 3,
            label: '医疗保险'
          },
          {
            value: 4,
            label: '健康科普'
          },
          {
            value: 5,
            label: '就医指南'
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
        // 查询参数
        queryParams: {
          pageNum: 1,
          pageSize: 10,
          type: undefined,
          title: undefined
        },
        previewVisible: false,
        previewImage: undefined,
        // 表单参数
        dataForm: {
          type: undefined,
          title: undefined,
          content: undefined,
          imageUrl: undefined
        },
        // 表单校验
        rules: {
          type: [
            {required: true, message: '类型不能为空', trigger: 'blur'}
          ],
          title: [
            {required: true, message: '标题不能为空', trigger: 'blur'}
          ],
          content: [
            {required: true, message: '内容不能为空', trigger: 'blur'}
          ],
          publishTime: [
            {required: true, message: '发布时间不能为空', trigger: 'blur'}
          ],
          expireTime: [
            {required: true, message: '截止时间不能为空', trigger: 'blur'}
          ],
          status: [
            {required: true, message: '状态不能为空', trigger: 'blur'}
          ]
        }
      }
    },
    created() {
      this.getList()
    }
    ,
    methods: {
      resetQuery() {
        this.resetForm('queryForm')
        this.handleQuery()
      }
      ,
      handleQuery() {
        this.getList();
      }
      ,
      /** 查询参数列表 */
      getList() {
        this.loading = true
        list(this.queryParams).then(response => {
            this.list = response.rows
            this.total = response.total
            this.loading = false
          }
        )
      }
      ,
      // 参数系统内置字典翻译
      typeFormat(row, column) {
        let v2 = this.typeOptions.filter(item => item.value == row.type)
        if (v2 && v2.length > 0) {
          return v2[0].label
        }
        return
      }
      ,
      // 取消按钮
      cancel() {
        this.open = false
        this.reset()
      }
      ,
      // 表单重置
      reset() {
        this.dataForm = {
          id: undefined,
          type: undefined,
          title: undefined,
          content: undefined,
          imageUrl: undefined
        }
        this.resetForm('dataForm')
      }
      ,
      /** 新增按钮操作 */
      handleAdd() {
        this.reset()
        this.open = true
        this.title = '添加'
      }
      ,
      /** 修改按钮操作 */
      handleUpdate(row) {
        this.reset()
        getById(row.id).then(response => {
          this.dataForm = response.data
          this.open = true
          this.title = '修改'
        })
      }
      ,
      /** 提交按钮 */
      submitForm: function () {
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
      }
      ,
      /** 删除按钮操作 */
      handleDelete(row) {
        const id = row.id
        this.$confirm('是否确认删除参数编号为"' + id + '"的数据项?', '警告', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(function () {
          return deleteById(id)
        }).then(() => {
          this.getList()
          this.msgSuccess('删除成功')
        })
      }
      ,
      uploadSectionFile(file) {

        const form = new FormData()
        form.append('file', file.file)
        upload(form).then(response => {
          this.dataForm.imageUrl = response.data.url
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

  .avatar-uploader-icon {
    font-size: 28px;
    color: #8c939d;
    width: 150px;
    height: 150px;
    line-height: 150px;
    text-align: center;
  }

  .photo {
    width: 150px;
    height: 150px;
  }

  .logo-uploader-icon {
    font-size: 28px;
    color: #8c939d;
    width: 150px;
    height: 150px;
    line-height: 150px;
    text-align: center;
  }

  .logoxxx {
    width: 150px;
    height: 150px;
    display: block;
  }
</style>
