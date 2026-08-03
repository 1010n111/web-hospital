<template>
  <div class="app-container">
    <el-table v-loading="loading" :data="list">
      <el-table-column label="ID" prop="id" width="100"/>
      <el-table-column label="用户昵称" prop="nickname"/>
      <el-table-column label="问卷标题" prop="title"/>
      <el-table-column label="问卷题目" prop="itemName"/>
      <el-table-column label="问卷答案" prop="itemAnswer"/>
      <el-table-column label="答题时间" prop="answerDate"/>
    </el-table>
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
  import {list} from "@/api/questionnaire-answer";

  export default {
    name: "QuestionnaireAnswer",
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
        // 查询参数
        queryParams: {
          pageNum: 1,
          pageSize: 10,
        },
        // 表单参数
        dataForm: {
          title: undefined,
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
      }
    }
  };
</script>
