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
          v-hasPermi="['t:hospital:save']"
        >新增
        </el-button>
      </el-col>
    </el-row>

    <el-table v-loading="loading" :data="list">
      <el-table-column label="ID" align="center" prop="id"/>
      <el-table-column label="LOGO" align="center" prop="logo">
        <template slot-scope="scope">
          <img v-if="scope.row.logo" :src="scope.row.logo" class="avatar"/>
        </template>
      </el-table-column>
      <el-table-column label="医院名称" align="center" prop="name" :show-overflow-tooltip="true"/>
      <el-table-column label="医院短名称" align="center" prop="shortName" :show-overflow-tooltip="true"/>
      <el-table-column label="医院编码" align="center" prop="code"/>
      <el-table-column label="医院等级" align="center" prop="level">
        <template slot-scope="scope">
          {{scope.row.level}}级
        </template>
      </el-table-column>
      <el-table-column label="联系电话" align="center" prop="telephone" :show-overflow-tooltip="true"/>
      <el-table-column label="状态" align="center" prop="status" width="180">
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
            v-hasPermi="['t:hospital:update']"
          >修改
          </el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['t:hospital:remove']"
          >删除
          </el-button>
        </template>
      </el-table-column>
    </el-table>

    <!-- 添加或修改参数配置对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="800px" append-to-body>
      <el-form ref="dataForm" :model="dataForm" :rules="rules" label-width="80px">
        <el-row>
          <el-col :span="12">
            <el-form-item label="医院名称" prop="name">
              <el-input v-model="dataForm.name" placeholder="请输入医院名称"/>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="医院简称" prop="shortName">
              <el-input v-model="dataForm.shortName" placeholder="请输入医院简称"/>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="12">
            <el-form-item label="医院编码" prop="name">
              <el-input v-model="dataForm.code" placeholder="请输入医院编码"/>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="医院等级" prop="level">
              <el-select v-model="dataForm.level" placeholder="请选择医院等级">
                <el-option v-for="item in levelOptions" :key="item.value" :value="item.value" :label="item.label"/>
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>


        <el-row>
          <el-col :span="12">
            <el-form-item label="医院电话" prop="telephone">
              <el-input v-model="dataForm.telephone" placeholder="请输入医院电话"/>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="24">
            <el-form-item label="医院地址" prop="address">
              <el-input v-model="dataForm.address" placeholder="请输入医院地址"/>
            </el-form-item>
          </el-col>
        </el-row>

        <el-row>
          <el-col :span="12">
            <el-form-item label="医院经度">
              <el-input-number v-model="dataForm.longitude" :precision="6" placeholder="请输入医院经度"/>
            </el-form-item>
          </el-col>
          <el-col :span="12">
            <el-form-item label="医院纬度">
              <el-input-number v-model="dataForm.latitude" :precision="6" placeholder="请输入医院纬度"/>
            </el-form-item>
          </el-col>
        </el-row>


        <el-row>
          <el-col :span="12">
            <el-form-item label="状态" prop="status">
              <el-select v-model="dataForm.status" placeholder="请选择状态">
                <el-option v-for="item in statusOptions" :key="item.value" :value="item.value" :label="item.label"/>
              </el-select>
            </el-form-item>
          </el-col>
        </el-row>


        <el-row>
          <el-col :span="24">
            <el-form-item label="医院logo" prop="cover">
              <el-upload
                :show-file-list="false"
                :http-request="uploadSectionFile"
                accept=".png,.jpg"
                class="avatar-uploader"
                action="">
                <img v-if="dataForm.logo" :src="dataForm.logo" class="logo">
                <i v-else class="el-icon-plus logo-uploader-icon"/>
              </el-upload>
            </el-form-item>
          </el-col>


        </el-row>


        <el-row>

          <el-col :span="24">
            <el-form-item label="展示图片" prop="cover">
              <el-upload
                listType="picture-card"
                :http-request="uploadSectionMultiFile"
                class="avatar-uploader"
                multiple
                :limit="3"
                accept=".png,.jpg"
                :on-exceed="handleExceed"
                :file-list="fileList"
                action="">
                <i class="el-icon-plus avatar-uploader-icon"/>
                <div class="el-upload__tip" slot="tip">只能上传3张jpg/png文件，且不超过500kb,图片格式要求为750*250像素</div>
              </el-upload>
            </el-form-item>
          </el-col>


        </el-row>

        <el-row>
          <el-col :span="24">
            <el-form-item label="医院介绍" prop="introduction">
              <el-input :rows="8" v-model="dataForm.introduction" type="textarea" placeholder="请输入医院介绍"/>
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
  import {upload} from "@/api/file";
  import {list, save, update, deleteById, getById} from "@/api/hospital";

  export default {
    name: "Hospital",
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
        title: "",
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
          pageSize: 10,
          beginDate: undefined,
          endDate: undefined
        },
        previewVisible: false,
        previewImage: undefined,
        fileList: [],
        // 表单参数
        dataForm: {
          logo: undefined,
        },
        // 表单校验
        rules: {
          name: [
            {required: true, message: "参数不能为空", trigger: "blur"}
          ],
          shortName: [
            {required: true, message: "参数不能为空", trigger: "blur"}
          ],
          code: [
            {required: true, message: "参数不能为空", trigger: "blur"}
          ],
          level: [
            {required: true, message: "参数不能为空", trigger: "blur"}
          ],
          status: [
            {required: true, message: "参数不能为空", trigger: "blur"}
          ]
        }
      };
    },
    created() {
      this.getList();
    },
    methods: {
      /** 查询参数列表 */
      getList() {
        this.loading = true;
        list(this.queryParams).then(response => {
            this.list = response.data;
            this.loading = false;
          }
        );
      },
      // 参数系统内置字典翻译
      typeFormat(row, column) {
        return this.selectDictLabel(this.typeOptions, row.configType);
      },
      // 取消按钮
      cancel() {
        this.open = false;
        this.reset();
      },
      // 表单重置
      reset() {
        this.dataForm = {
          logo: undefined
        };
        this.resetForm("dataForm");
      },
      /** 新增按钮操作 */
      handleAdd() {
        this.reset();
        this.open = true;
        this.fileList = []
        this.title = "添加";
      },
      // 多选框选中数据
      handleSelectionChange(selection) {
        this.ids = selection.map(item => item.configId)
        this.single = selection.length != 1
        this.multiple = !selection.length
      },
      /** 修改按钮操作 */
      handleUpdate(row) {
        this.reset();
        this.fileList = []
        if (row.images) {
          row.images.split(',').forEach(item => {
            this.fileList.push({
              uid: item,
              name: 'file',
              status: 'done',
              url: item,
              response: {
                thumbUrl: item,
                url: item
              }

            })
          })
        }
        const id = row.id;
        getById(id).then(response => {
          this.dataForm = response.data;
          this.open = true;
          this.title = "修改";
        });
      },
      /** 提交按钮 */
      submitForm: function () {
        this.$refs["dataForm"].validate(valid => {
          if (valid) {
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
      },
      /** 清理缓存按钮操作 */
      handleClearCache() {
        clearCache().then(response => {
          this.msgSuccess("清理成功");
        });
      },
      handleExceed(files, fileList) {
        this.$message.warning(`当前限制选择 3 个文件，本次选择了 ${files.length} 个文件，共选择了 ${files.length + fileList.length} 个文件`);
      },
      uploadSectionFile(file) {

        const form = new FormData()
        form.append('file', file.file)
        upload(form).then(response => {
          this.dataForm.logo = response.data.url
        })
      },
      uploadSectionMultiFile(file) {

        const form = new FormData()
        form.append('file', file.file)
        upload(form).then(response => {
          this.fileList.push(response.data)
        })
        console.log(this.fileList)

      }
    }
  };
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

  .avatar-uploader-icon {
    font-size: 28px;
    color: #8c939d;
    width: 150px;
    height: 150px;
    line-height: 150px;
    text-align: center;
  }

  .avatar {
    width: 80px;
    height: 80px;
  }

  .logo-uploader-icon {
    font-size: 28px;
    color: #8c939d;
    width: 80px;
    height: 80px;
    line-height: 80px;
    text-align: center;
  }

  .logo {
    width: 80px;
    height: 80px;
    display: block;

  }
</style>
