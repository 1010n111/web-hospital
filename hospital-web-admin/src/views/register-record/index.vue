<template>
  <div class="app-container">
    <el-form
      :model="queryParams"
      ref="queryForm"
      :inline="true"
      v-show="showSearch"
      label-width="80px"
    >
      <el-form-item label="科室" prop="hisDeptId">
        <el-select
          v-model="queryParams.hisDeptId"
          placeholder="请选择科室"
          filterable
          clearable
          size="small"
          @change="getNewDoctorList"
        >
          <el-option
            v-for="dict in deptOptions"
            :key="dict.hisDeptId"
            :label="dict.deptName"
            :value="dict.hisDeptId"
          />
        </el-select>
      </el-form-item>

      <el-form-item label="医生" prop="doctorName">
        <!-- 可以搜索的医生选择框 -->
        <el-select
          v-model="queryParams.doctorName"
          filterable
          clearable
          placeholder="请选择"
          @change="handleQuery"
        >
          <el-option
            v-for="item in doctorList"
            :key="item.hisDoctorId"
            :label="item.doctorName"
            :value="item.doctorName"
          >
          </el-option>
        </el-select>
      </el-form-item>

      <el-form-item label="就诊人">
        <el-input
          v-model="queryParams.patientName"
          placeholder="就诊人"
          clearable
          size="small"
        />
      </el-form-item>

      <!-- 新增状态字典和同步状态字典 -->

      <el-form-item label="状态">
        <el-select v-model="queryParams.status" placeholder="请选择" clearable size="small">
          <el-option
            v-for="dict in typeOptions"
            :key="dict.dictValue"
            :label="dict.dictLabel"
            :value="dict.dictValue"
          />
        </el-select>
      </el-form-item>

      <el-form-item label="同步状态">
        <el-select v-model="queryParams.syncStatus" placeholder="请选择" clearable size="small">
          <el-option
            v-for="dict in SyncTypeOptions"
            :key="dict.dictValue"
            :label="dict.dictLabel"
            :value="dict.dictValue"
          />
        </el-select>
      </el-form-item>

      <el-form-item>
        <el-button
          type="primary"
          icon="el-icon-search"
          size="mini"
          @click="handleQuery"
          >搜索</el-button
        >
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery"
          >重置</el-button
        >
      </el-form-item>
    </el-form>

    <el-table v-loading="loading" :data="list">
      <el-table-column label="ID" align="center" prop="id" width="50" />
      <el-table-column label="科室" align="center" prop="deptName" width="80" />
      <el-table-column label="医生" align="center" prop="doctorName" />
      <el-table-column label="就诊人" align="center" prop="patientName" />
      <el-table-column
        label="挂号时间"
        align="center"
        prop="regDate"
        width="180"
      />
      <el-table-column label="挂号类型" align="center" prop="regTypeName" />
      <el-table-column label="挂号费用" align="center" prop="regFee" />
      <el-table-column
        label="就诊日期"
        align="center"
        prop="visitDate"
        width="220"
      >
        <template slot-scope="scope">
          {{ scope.row.visitDate }} {{ scope.row.beginTime }}~{{
            scope.row.endTime
          }}
        </template>
      </el-table-column>
      <el-table-column
        label="状态"
        align="center"
        prop="status"
        :formatter="statusFormat"
      />
      <el-table-column label="同步状态" align="center" prop="syncStatus">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.syncStatus == 1">待同步</el-tag>
          <el-tag v-if="scope.row.syncStatus == 2" type="success"
            >同步成功</el-tag
          >
          <el-tag v-if="scope.row.syncStatus == 3" type="danger"
            >同步失败</el-tag
          >
        </template>
      </el-table-column>
    </el-table>

    <pagination
      v-show="total > 0"
      :total="total"
      :page.sync="queryParams.pageNum"
      :limit.sync="queryParams.pageSize"
      @pagination="getList"
    />
  </div>
</template>

<script>
import { list } from "@/api/register-record";
import { getOutpatientDepts } from "@/api/department";
import { getDeptDoctors } from "@/api/doctor";

export default {
  name: "RegisterRecord",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      list: [],
      // 0：未支付 1：已支付 2：已就诊 3：已取消 4：已过期
      statusMaps: {
        0: "支付中",
        1: "已支付",
        2: "已就诊",
        3: "已取消",
      },
      //0：未支付 1：已支付 2：已就诊 3：已取消 4：已过期
      statusOptions: [
        {
          value: 0,
          label: "启用",
        },
        {
          value: 1,
          label: "禁用",
        },
      ],
      deptOptions: [],
      doctorList: [],
      typeOptions: [],
      SyncTypeOptions: [],
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        hisDeptId: undefined,
        deptName: undefined,
        doctorName: undefined,
        patientName: undefined,
      },
    };
  },
  created() {
    this.getList();
    this.getOutpatientDepts();
    //请求状态和同步状态两个字典
    this.getDictList();
  },
  methods: {
    statusFormat(row) {
      return this.statusMaps[row.status];
    },
    getList() {
      this.loading = true;
      list(this.queryParams).then((response) => {
        this.list = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    getOutpatientDepts() {
      getOutpatientDepts().then((response) => {
        this.deptOptions = response.data;
      });
      this.getNewDoctorList();
    },
    getNewDoctorList(hisDeptId) {
      const deptObj = this.deptOptions.find(item => item.hisDeptId === hisDeptId);
      this.queryParams.deptName = deptObj ? deptObj.deptName : undefined;
      //根据科室获取对应的医生列表
      getDeptDoctors(this.queryParams.hisDeptId).then((response) => {
        console.log("医生列表=", response.data);
        this.doctorList = response.data;
      });
      this.handleQuery();
    },
    getDictList(){
      this.getDicts("diag_status").then(response => {
        this.typeOptions = response.data;
      });
      this.getDicts("sync_status").then(response => {
        this.SyncTypeOptions = response.data;
      });
    },
    reset() {
      this.queryParams = {
        pageNum: 1,
        pageSize: 10,
        hisDeptId: undefined,
        deptName: undefined,
        doctorName: undefined,
        patientName: undefined,
      };
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.reset();
      this.resetForm("queryForm");
      this.handleQuery();
    },
  },
};
</script>
