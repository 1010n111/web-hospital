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
          v-hasPermi="['t:questionnaire:save']"
        >新增
        </el-button>
      </el-col>
    </el-row>

    <el-table v-loading="loading" :data="list">
      <el-table-column label="ID" align="center" prop="id" width="100"/>
      <el-table-column label="问卷标题" align="center" prop="title"/>
      <el-table-column label="开始日期" align="center" prop="beginDate"/>
      <el-table-column label="截止日期" align="center" prop="endDate"/>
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
            v-hasPermi="['t:questionnaire:update']"
          >修改
          </el-button>
          <el-button
            size="mini"
            type="text"
            icon="el-icon-delete"
            @click="handleDelete(scope.row)"
            v-hasPermi="['t:questionnaire:remove']"
          >删除
          </el-button>

          <el-button
            size="mini"
            type="text"
            icon="el-icon-magic-stick"
            @click="handleDesign(scope.row)"
            v-hasPermi="['t:questionnaire:update']"
          >问卷设计
          </el-button>
        </template>
      </el-table-column>
    </el-table>


    <QuestionnaireItems ref="questionnaireItems" :afterSubmit="refresh"/>

    <!-- 添加或修改对话框 -->
    <el-dialog :title="title" :visible.sync="open" width="600px" append-to-body>
      <el-form ref="dataForm" :model="dataForm" :rules="rules" label-width="80px">
        <el-form-item label="问卷标题" prop="title">
          <el-input v-model="dataForm.title" placeholder="请输入问卷标题"/>
        </el-form-item>

        <el-form-item label="开始日期" prop="beginDate">

          <el-date-picker
            v-model="dataForm.beginDate"
            value-format="yyyy-MM-dd"
            type="date"
            placeholder="选择日期">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="截止日期" prop="endDate">
          <el-date-picker
            v-model="dataForm.endDate"
            type="date"
            value-format="yyyy-MM-dd"
            placeholder="选择日期">
          </el-date-picker>
        </el-form-item>

        <el-form-item label="状态" prop="status">
          <el-select v-model="dataForm.status" placeholder="请选择状态">
            <el-option v-for="item in statusOptions" :key="item.value" :value="item.value" :label="item.label"/>
          </el-select>
        </el-form-item>


      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button type="primary" @click="submitForm">确 定</el-button>
        <el-button @click="cancel">取 消</el-button>
      </div>
    </el-dialog>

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
  import {list, save, update, deleteById, getById} from "@/api/questionnaire";

  import QuestionnaireItems from './QuestionnaireItems'

  export default {
    name: "questionnaire",
    components:{QuestionnaireItems},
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
        // 表单参数
        dataForm: {
          title: undefined,
        },
        // 表单校验
        rules: {
          title: [
            {required: true, message: "参数不能为空", trigger: "blur"}
          ],
          beginDate: [
            {required: true, message: "参数不能为空", trigger: "blur"}
          ],
          endDate: [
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
            this.list = response.rows;
            this.total = response.total;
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
        this.dataForm = {};
        this.resetForm("dataForm");
      },
      /** 新增按钮操作 */
      handleAdd() {
        this.reset();
        this.open = true;
        this.fileList = []
        this.title = "添加";
      },
      /** 修改按钮操作 */
      handleUpdate(row) {
        this.reset()
        getById(row.id).then(response => {
          this.dataForm = response.data
          this.open = true
          this.title = '修改'
        })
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
      /** 提交按钮 */
      submitForm: function () {
        this.$refs["dataForm"].validate(valid => {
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
        });
      },
      handleDesign(row, column, index) {
        const  id = row['id'];
        this.$refs.questionnaireItems.add(id)
      }
    }
  };
</script>
