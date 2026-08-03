<template>
  <div class="app-container">
    <el-form :model="queryParams" ref="queryForm" :inline="true" v-show="showSearch" label-width="68px">

      <el-form-item label="用户昵称" prop="nickname">
        <el-input
          v-model="queryParams.nickname"
          placeholder="请输入用户昵称"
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
      <el-table-column label="ID" align="center" prop="id" width="50"/>
      <el-table-column label="openid" align="center" prop="openid" width="300"/>
      <el-table-column label="头像" align="center" prop="avatar" width="150">
        <template slot-scope="scope">
          <img v-if="scope.row.avatar" :src="scope.row.avatar" class="photo"/>
        </template>
      </el-table-column>
      <el-table-column label="昵称" align="center" prop="nickname"/>
      <el-table-column label="性别" align="center" prop="sex">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.sex == 0" type="success">男</el-tag>
          <el-tag v-if="scope.row.sex == 1" type="danger">女</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="注册时间" align="center" prop="registerTime" width="220"/>
      <el-table-column label="注册来源" align="center" prop="source">
        <template slot-scope="scope">
          <el-tag>{{sourceMaps[scope.row.source]}} </el-tag>
        </template>
      </el-table-column>
      <el-table-column label="状态" align="center" prop="status">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.status == 0" type="success">有效</el-tag>
          <el-tag v-if="scope.row.status ==1" type="danger">禁用</el-tag>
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
  </div>
</template>

<script>
  import { list } from '@/api/user'

  export default {
    name: 'User',
    data() {
      return {
        // 遮罩层
        loading: true,
        // 显示搜索条件
        showSearch: true,
        // 总条数
        total: 0,
        list: [],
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
        //公众号 2：微信小程序 3：支付小程序 4：Android  5：iOS'
        sourceMaps:{
          1:'公众号',
          2:'微信小程序',
          3:'支付宝小程序',
          4:'Android',
          4:'iOS',
        },
        // 查询参数
        queryParams: {
          pageNum: 1,
          pageSize: 10,
          nickname: undefined
        }
      }
    },
    created() {
      this.getList()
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
      /** 搜索按钮操作 */
      handleQuery() {
        this.queryParams.pageNum = 1
        this.getList()
      },
      /** 重置按钮操作 */
      resetQuery() {
        this.resetForm('queryForm')
        this.handleQuery()
      }
    }
  }
</script>

<style>
  .photo {
    width: 80px;
    height: 80px;
    display: block;
    border-radius: 50%;
  }
</style>
