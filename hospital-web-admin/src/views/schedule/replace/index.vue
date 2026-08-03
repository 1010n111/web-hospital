<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" :inline="true" v-show="showSearch" label-width="68px">
      <el-form-item label="科室">
        <el-select v-model="queryParams.deptId" placeholder="请选择科室" clearable size="small">
          <el-option
            v-for="dict in deptOptions"
            :key="dict.id"
            :label="dict.deptName"
            :value="dict.id"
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

      <el-form-item>
        <el-button type="primary" icon="el-icon-search" size="mini" @click="handleQuery">搜索</el-button>
        <el-button icon="el-icon-refresh" size="mini" @click="resetQuery">重置</el-button>
      </el-form-item>
    </el-form>

    <el-table v-loading="loading" :data="list">
      <el-table-column label="科室" align="center" prop="deptName" />
      <el-table-column label="医生" align="center" prop="doctorName" />
      <el-table-column label="出诊日期" align="center" prop="visitDate"/>
      <el-table-column label="出诊类型" align="center" prop="visitType">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.visitType == 1">上午</el-tag>
          <el-tag v-if="scope.row.visitType == 2" type="success">下午</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="挂号类型" align="center" prop="regType">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.regType == 0">免费</el-tag>
          <el-tag v-if="scope.row.regType == 1" type="success">收费</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="开始时间" align="center" prop="beginTime" />
      <el-table-column label="结束时间" align="center" prop="endTime" />
      <el-table-column label="总号源" align="center" prop="totalNum" />
      <el-table-column label="剩余号源" align="center" prop="remainNum" />
      <el-table-column label="状态" align="center" prop="status" >
        <template slot-scope="scope">
          <el-tag type="danger">已替诊</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="替诊医生" align="center" prop="rpDoctorName" />
      <el-table-column label="替诊原因"  prop="reason" width="250" :show-overflow-tooltip="true" />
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
import { list } from '@/api/schedule-replace'
import { getOutpatientDepts } from '@/api/department'


export default {
  name: "Replace",
  data() {
    return {
      // 遮罩层
      loading: true,
      // 非单个禁用
      single: true,
      // 显示搜索条件
      showSearch: true,
      // 总条数
      total: 0,
      list: [],
      // 弹出层标题
      title: "",
      deptOptions:[],
      // 查询参数
      queryParams: {
        pageNum: 1,
        pageSize: 10,
        deptId: undefined,
        doctorId: undefined,
      }
    };
  },
  created() {
    this.getList();
    //科室类型
    getOutpatientDepts().then(response => {
      this.deptOptions = response.data;
    });
  },
  methods: {
    /** 查询岗位列表 */
    getList() {
      this.loading = true;
      list(this.queryParams).then(response => {
        this.list = response.rows;
        this.total = response.total;
        this.loading = false;
      });
    },
    /** 搜索按钮操作 */
    handleQuery() {
      this.queryParams.pageNum = 1;
      this.getList();
    },
    /** 重置按钮操作 */
    resetQuery() {
      this.resetForm("queryForm");
      this.handleQuery();
    }
  }
};
</script>
