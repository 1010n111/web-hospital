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
      <el-table-column label="用户ID" align="center" prop="userId" width="300"/>
      <el-table-column label="昵称" align="center" prop="nickname"/>
      <el-table-column label="就诊人" align="center" prop="name"/>
      <el-table-column label="业务订单号" align="center" prop="orderId"/>
      <el-table-column label="业务类型" align="center" prop="payType"/>

      <el-table-column label="退款订单号" align="center" prop="payType"/>
      <el-table-column label="退款金额" align="center" prop="payType"/>
      <el-table-column label="退款时间" align="center" prop="payType"/>

      <el-table-column label="支付订单号" align="center" prop="outTradeNo"/>
      <el-table-column label="支付标题" align="center" prop="payTitle"/>
      <el-table-column label="支付金额" align="center" prop="payAmount"/>
      <el-table-column label="支付时间" align="center" prop="payTime"/>
      <el-table-column label="支付方式" align="center" prop="payModel"/>
      <el-table-column label="支付状态" align="center" prop="payState">
        <template slot-scope="scope">
          <el-tag v-if="scope.row.isDefault == 0" type="success">否</el-tag>
          <el-tag v-if="scope.row.isDefault ==1" type="danger">是</el-tag>
        </template>
      </el-table-column>
      <el-table-column label="支付完成时间" align="center" prop="timeEnd"/>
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
  import { list,refundList } from '@/api/order'

  export default {
    name: 'Refund',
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
        sourceMaps: {
          1: '公众号',
          2: '微信小程序',
          3: '支付宝小程序',
          4: 'Android',
          4: 'iOS'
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
