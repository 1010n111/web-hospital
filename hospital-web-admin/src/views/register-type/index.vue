<template>
  <div class="app-container">
    <el-row :gutter="10" class="mb8">
      <el-col :span="1.5">
        <el-button
          type="primary"
          icon="el-icon-refresh"
          size="mini"
          @click="handleSyncHis"
          v-hasPermi="['t:register-type:sync']"
        >同步数据</el-button>
      </el-col>
      <right-toolbar :showSearch.sync="showSearch" @queryTable="getList"></right-toolbar>
    </el-row>

    <el-table v-loading="loading" :data="list">
      <el-table-column label="ID" align="center" prop="id" width="50" />
      <el-table-column label="HisId" align="center" prop="hisRegTypeId" width="300" />
      <el-table-column label="挂号名称" align="center" prop="name" />
      <el-table-column label="挂号编码" align="center" prop="typeCode" />
      <el-table-column label="挂号费(元)" align="center" prop="registerFee" />
      <el-table-column label="诊察费(元)" align="center" prop="checkFee" />
      <el-table-column label="状态" align="center" prop="status" :formatter="statusFormat" />
    </el-table>
  </div>
</template>

<script>
import { list, syncHis } from "@/api/register-type";

export default {
  name: "RegisterType",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 非单个禁用
      single: true,
      // 非多个禁用
      multiple: true,
      // 显示搜索条件
      showSearch: true,
      list: [],
      // 弹出层标题
      title: "",
      // 是否显示弹出层
      open: false,
      // 状态数据字典
      statusOptions: [],
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
      },
    };
  },
  created() {
    this.getList();
  },
  methods: {
    /** 查询岗位列表 */
    getList() {
      this.loading = true;
      list(this.queryParams).then(response => {
        this.list = response.data;
        this.loading = false;
      });
    },
    // 岗位状态字典翻译
    statusFormat(row, column) {
      if(row.status == 0){
        return '启用'
      }
      if(row.status == 1){
        return  '禁用'
      }
    },
    handleSyncHis() {
      syncHis().then(() => {
        this.msgSuccess('同步His挂号类型成功')
        this.getList()
      })
    }

  }
};
</script>
